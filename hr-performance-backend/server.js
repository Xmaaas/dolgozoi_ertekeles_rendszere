require("dotenv").config();
const bcrypt = require("bcrypt");
const db = require('./db');
const cors = require('cors');
const express = require('express');
const app = express();
const employeeRoutes = require('./employeeRoutes');
const authRoutes = require("./routes/auth");
const userRoutes = require("./routes/users");
const goalsRoutes = require("./routes/goals");
const skillsRoutes = require("./routes/skills");
const dashboardRoutes = require("./routes/dashboard");

app.use(cors());
app.use(express.json());
app.use("/api/employees", employeeRoutes);
app.use("/api", authRoutes);
app.use("/api", userRoutes);
app.use("/api", goalsRoutes);
app.use("/api", skillsRoutes);
app.use("/api", dashboardRoutes);

app.get('/', (req, res) => {
  res.send('Backend működik');
});

async function upsertSeedUser(conn, seedConfig) {
  const {
    name,
    email,
    department,
    salary,
    status,
    hireDate,
    employeeNumber,
    employeeRole,
    userRole,
    password,
    leaderId = null,
  } = seedConfig;

  await conn.query(
    `INSERT INTO employees (name, email, department, salary, status, hire, employee_number, role, leader_id)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
    ON DUPLICATE KEY UPDATE
      name = VALUES(name),
      email = VALUES(email),
      department = VALUES(department),
      status = VALUES(status),
      role = VALUES(role),
      leader_id = COALESCE(VALUES(leader_id), leader_id)`,
      [
        name,
        email,
        department,
        salary,
        status,
        hireDate,
        employeeNumber,
        employeeRole,
        leaderId,
      ]
  );

  const [existingUsers] = await conn.query(
    "SELECT employee_number FROM users WHERE email = ? OR employee_number = ? LIMIT 1",
    [email, employeeNumber]
  );

  if (existingUsers.length === 0) {
    const hashedPassword = await bcrypt.hash(password, 10);
    await conn.query(
      `INSERT INTO users
        (name, email, password, role, employee_number)
      VALUES (?, ?, ?, ?, ?)`,
      [name, email, hashedPassword, userRole, employeeNumber]
    );
  }
}

async function seedDefaultUsers(retries = 60, delayMs = 2000) {
  const today = new Date().toISOString().slice(0, 10);

  const seedAccounts = [
    {
      name: "Rendszer Admin",
      email: "admin@hr.test",
      department: "IT",
      salary: 0,
      status: "Active",
      hireDate: today,
      employeeNumber: "0000",
      employeeRole: "admin",
      userRole: "admin",
      password: "Admin123",
      leaderId: null,
    },
    {
      name: "HR munkatárs",
      email: "hr@hr.test",
      department: "HR",
      salary: 1000,
      status: "Active",
      hireDate: today,
      employeeNumber: "1001",
      employeeRole: "hr",
      userRole: "hr",
      password: "HrUser123",
      leaderId: null,
    },
    {
      name: "Csoportvezető Leader",
      email: "leader@hr.test",
      department: "IT",
      salary: 1000,
      status: "Active",
      hireDate: today,
      employeeNumber: "2001",
      employeeRole: "leader",
      userRole: "leader",
      password: "Leader123",
      leaderId: null,
    },
    {
      name: "Dolgozó",
      email: "user@hr.test",
      department: "IT",
      salary: 1000,
      status: "Active",
      hireDate: today,
      employeeNumber: "3001",
      employeeRole: "user",
      userRole: "user",
      password: "User123",
      leaderId: "2001",
    },
  ];

  for (let attempt = 1; attempt <= retries; attempt++) {
    let conn;
    try {
      conn = await db.getConnection();
      await conn.beginTransaction();

      for (const account of seedAccounts) {
        await upsertSeedUser(conn, account);
      }

      await conn.commit();
      conn.release();
      console.log(
        "Minta felhasználók létrehozva"
      );
      return;
    } catch (err) {
      if (conn) {
        try {
          await conn.rollback();
        } catch (_) {}
        conn.release();
      }

      console.error(
        `Minta felhasználók létrehozása során hiba lépett fel (${attempt}/${retries}):`,
        err.message
      );
      if (attempt === retries) {
        console.error(
          "Elfogytak a próbálkozási lehetőségek:",
          err
        );
        return;
      }
      await new Promise((resolve) => setTimeout(resolve, delayMs));
    }
  }
}

app.listen(3001, async () => {
  console.log("Szerver fut a 3001-es porton");
  await seedDefaultUsers(60, 2000);
});