const express = require("express");
const router = express.Router();
const crypto = require("crypto");
const db = require("../db");
const sendEmail = require("../utils/sendEmail");
const bcrypt = require("bcrypt");
const authMiddleware = require("../middleware/authMiddleware");
const adminOnly = require("../middleware/adminOnly");


// ------------------------------------------------------
//  ÚJ FELHASZNÁLÓ LÉTREHOZÁSA – AUTOMATIKUS ROLE KIOSZTÁS
// ------------------------------------------------------
router.post("/create-user", async (req, res) => {
  const employeeNumber = String(req.body.employeeNumber || "").trim();
  const email = String(req.body.email || "").trim();

  if (!employeeNumber || !email) {
    return res.status(400).json({
      success: false,
      message: "A törzsszám és az email-cím megadása kötelező."
    });
  }

  const okResponse = {
    success: true,
    message: "Ha a megadott törzsszám és email-cím egyezik a nyilvántartással, elküldtük a jelszóbeállítólinket."
  };

  try {
    const [emp] = await db.query(
      "SELECT employee_number, name, email, role FROM employees WHERE employee_number = ? AND email = ? AND status = 'Active'",
      [employeeNumber, email]
    );

    if (emp.length === 0) return res.json(okResponse);

    const e = emp[0];
    const role = e.role || "user";
    const resetToken = crypto.randomBytes(32).toString("hex");
    const resetExpires = new Date(Date.now() + 1000 * 60 * 60);

    await db.query(
      `INSERT INTO users (email, name, role, employee_number, reset_token, reset_expires)
      VALUES (?, ?, ?, ?, ?, ?)
      ON DUPLICATE KEY UPDATE
        name = VALUES(name), role = VALUES(role),
        reset_token = VALUES(reset_token), reset_expires = VALUES(reset_expires)`,
      [e.email, e.name, e.role || "user", e.employee_number, resetToken, resetExpires]
    );

    const resetLink = `${process.env.FRONTEND_URL}/reset-password/${resetToken}`;

    try {await sendEmail({
      to: email,
      subject: "Jelszó beállítása",
      html: `
        <h2>Szia ${e.name}!</h2>
        <p>Kattints az alábbi linkre a jelszó beállításához:</p>
        <a href="${resetLink}">${resetLink}</a>
        <p>A link 1 óráig érvényes.</p>
      `
    });
  } catch (mailErr) {
    console.error("Email küldés  hiba: ", mailErr);
    return res.status(500).json({
      success: false,
      message: "Levelet nem sikerült elküldeni."
    });
  }

  res.json(okResponse);

  } catch (err) {
    console.error(err);
    res.status(500).json({success: false, message: "Hiba történt a regisztrálásnál"});
  }
});


// ------------------------------------------------------
//  ADMIN / HR ÁLTAL INDÍTOTT JELSZÓ RESET LINK KÜLDÉSE
// ------------------------------------------------------
router.post(
  "/send-reset-link/:employee_number",
  authMiddleware,
  adminOnly,
  async (req, res) => {

    const employee_number = req.params.employee_number;

    try {
      const [rows] = await db.query(
        "SELECT * FROM users WHERE employee_number = ?",
        [employee_number]
      );

      if (rows.length === 0) {
        return res.json({ success: false, message: "Nincs ilyen felhasználó." });
      }

      const user = rows[0];

      const resetToken = crypto.randomBytes(32).toString("hex");
      const resetExpires = new Date(Date.now() + 1000 * 60 * 60);

      await db.query(
        "UPDATE users SET reset_token = ?, reset_expires = ? WHERE employee_number = ?",
        [resetToken, resetExpires, employee_number]
      );

      const resetLink = `${process.env.FRONTEND_URL}/reset-password/${resetToken}`;

      await sendEmail({
        to: user.email,
        subject: "Jelszó visszaállítása",
        html: `
          <h2>Szia ${user.name}!</h2>
          <p>Kattints az alábbi linkre a jelszó beállításához:</p>
          <a href="${resetLink}">${resetLink}</a>
          <p>A link 1 óráig érvényes.</p>
        `
      });

      await db.query(
        "INSERT INTO audit_log (user_id, action, target_employee_number) VALUES (?, ?, ?)",
        [req.user.id, "Jelszó reset link kiküldése", employee_number]
      );

      res.json({ success: true, message: "Jelszóbeállító link elküldve!" });

    } catch (err) {
      console.error(err);
      res.status(500).json({ success: false, message: "Szerver hiba" });
    }
  }
);


// ------------------------------------------------------
//  AUDIT LOG LEKÉRDEZÉSE – CSAK ADMIN
// ------------------------------------------------------
router.get("/audit-log", authMiddleware, adminOnly, async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT 
        a.id,
        a.action,
        a.target_employee_number,
        a.timestamp,
        u.name AS performed_by
      FROM audit_log a
      JOIN users u ON a.user_id = u.id
      ORDER BY a.timestamp DESC
    `);

    res.json(rows);
  } catch (err) {
    console.error("Audit log hiba:", err);
    res.status(500).json({ success: false, message: "Szerver hiba" });
  }
});


module.exports = router;
