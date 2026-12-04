-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: localhost:3306
-- Létrehozás ideje: 2026. Nov 08. 09:54
-- Kiszolgáló verziója: 8.0.45
-- PHP verzió: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `hr_performance`
--

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `audit_log`
--

CREATE TABLE `audit_log` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `action` varchar(255) NOT NULL,
  `target_employee_number` varchar(50) DEFAULT NULL,
  `timestamp` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `employees`
--

CREATE TABLE `employees` (
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `salary` int DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `hire` varchar(50) DEFAULT NULL,
  `employee_number` varchar(50) NOT NULL,
  `role` varchar(50) DEFAULT NULL,
  `leader_id` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `goals`
--

CREATE TABLE `goals` (
  `id` int UNSIGNED NOT NULL,
  `leader_id` varchar(50) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` text,
  `is_team_goal` tinyint(1) DEFAULT '0',
  `created_at` date DEFAULT NULL,
  `closed_at` date DEFAULT NULL,
  `final_score` int DEFAULT NULL,
  `final_comment` text,
  `priority` varchar(20) DEFAULT 'medium',
  `deadline` date DEFAULT NULL,
  `progress_frequency` varchar(50) DEFAULT NULL,
  `progress_days` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `goal_assignments`
--

CREATE TABLE `goal_assignments` (
  `id` int UNSIGNED NOT NULL,
  `goal_id` int UNSIGNED NOT NULL,
  `employee_number` varchar(50) NOT NULL,
  `visible_to_employee` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `goal_updates`
--

CREATE TABLE `goal_updates` (
  `id` int UNSIGNED NOT NULL,
  `goal_id` int UNSIGNED NOT NULL,
  `employee_number` varchar(50) NOT NULL,
  `progress` int DEFAULT NULL,
  `comment` text,
  `created_at` date DEFAULT NULL,
  `created_real` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `token` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `skill_criteria`
--

CREATE TABLE `skill_criteria` (
  `id` int NOT NULL,
  `label` varchar(150) NOT NULL,
  `description` text,
  `sort_order` int DEFAULT '0',
  `active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `skill_evaluations`
--

CREATE TABLE `skill_evaluations` (
  `id` int NOT NULL,
  `period_id` int NOT NULL,
  `employee_number` varchar(50) NOT NULL,
  `leader_id` varchar(50) NOT NULL,
  `status` enum('pending','submitted') DEFAULT 'pending',
  `submitted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `skill_evaluation_criteria`
--

CREATE TABLE `skill_evaluation_criteria` (
  `id` int NOT NULL,
  `evaluation_id` int NOT NULL,
  `snapshot_criteria_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `skill_evaluation_scores`
--

CREATE TABLE `skill_evaluation_scores` (
  `id` int NOT NULL,
  `evaluation_id` int NOT NULL,
  `general_criteria_id` int DEFAULT NULL,
  `group_criteria_id` int DEFAULT NULL,
  `score` int NOT NULL,
  `comment` text,
  `snapshot_criteria_id` int DEFAULT NULL
);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `skill_groups`
--

CREATE TABLE `skill_groups` (
  `id` int NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text,
  `created_by` int DEFAULT NULL,
  `active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `skill_group_criteria`
--

CREATE TABLE `skill_group_criteria` (
  `id` int NOT NULL,
  `group_id` int NOT NULL,
  `label` varchar(150) NOT NULL,
  `description` text,
  `active` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `skill_group_members`
--

CREATE TABLE `skill_group_members` (
  `id` int NOT NULL,
  `group_id` int NOT NULL,
  `employee_number` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `skill_periods`
--

CREATE TABLE `skill_periods` (
  `id` int NOT NULL,
  `label` varchar(100) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` enum('open','closed') DEFAULT 'open',
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `skill_period_criteria_snapshot`
--

CREATE TABLE `skill_period_criteria_snapshot` (
  `id` int NOT NULL,
  `period_id` int NOT NULL,
  `source_type` enum('general','group') NOT NULL,
  `source_criteria_id` int NOT NULL,
  `label` varchar(150) NOT NULL,
  `description` text,
  `group_id` int DEFAULT NULL,
  `group_name` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `users`
--

CREATE TABLE `users` (
  `id` int UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('admin','hr','leader','user') NOT NULL,
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_expires` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `employee_number` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`);

--
-- A tábla indexei `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employee_number`),
  ADD KEY `idx_leader` (`leader_id`);

--
-- A tábla indexei `goals`
--
ALTER TABLE `goals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_goal_leader` (`leader_id`);

--
-- A tábla indexei `goal_assignments`
--
ALTER TABLE `goal_assignments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_goal_emp` (`goal_id`,`employee_number`),
  ADD KEY `employee_number` (`employee_number`);

--
-- A tábla indexei `goal_updates`
--
ALTER TABLE `goal_updates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `goal_id` (`goal_id`),
  ADD KEY `employee_number` (`employee_number`);

--
-- A tábla indexei `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`);

--
-- A tábla indexei `skill_criteria`
--
ALTER TABLE `skill_criteria`
  ADD PRIMARY KEY (`id`);

--
-- A tábla indexei `skill_evaluations`
--
ALTER TABLE `skill_evaluations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_period_employee` (`period_id`,`employee_number`),
  ADD KEY `employee_number` (`employee_number`);

--
-- A tábla indexei `skill_evaluation_criteria`
--
ALTER TABLE `skill_evaluation_criteria`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_eval_snapshot` (`evaluation_id`,`snapshot_criteria_id`),
  ADD KEY `snapshot_criteria_id` (`snapshot_criteria_id`);

--
-- A tábla indexei `skill_evaluation_scores`
--
ALTER TABLE `skill_evaluation_scores`
  ADD PRIMARY KEY (`id`),
  ADD KEY `evaluation_id` (`evaluation_id`),
  ADD KEY `general_criteria_id` (`general_criteria_id`),
  ADD KEY `group_criteria_id` (`group_criteria_id`),
  ADD KEY `snapshot_criteria_id` (`snapshot_criteria_id`);

--
-- A tábla indexei `skill_groups`
--
ALTER TABLE `skill_groups`
  ADD PRIMARY KEY (`id`);

--
-- A tábla indexei `skill_group_criteria`
--
ALTER TABLE `skill_group_criteria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `group_id` (`group_id`);

--
-- A tábla indexei `skill_group_members`
--
ALTER TABLE `skill_group_members`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_group_employee` (`group_id`,`employee_number`),
  ADD KEY `employee_number` (`employee_number`);

--
-- A tábla indexei `skill_periods`
--
ALTER TABLE `skill_periods`
  ADD PRIMARY KEY (`id`);

--
-- A tábla indexei `skill_period_criteria_snapshot`
--
ALTER TABLE `skill_period_criteria_snapshot`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_period` (`period_id`);

--
-- A tábla indexei `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `uq_user_emp` (`employee_number`),
  ADD KEY `fk_users_employee` (`employee_number`);

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT a táblához `goals`
--
ALTER TABLE `goals`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT a táblához `goal_assignments`
--
ALTER TABLE `goal_assignments`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=113;

--
-- AUTO_INCREMENT a táblához `goal_updates`
--
ALTER TABLE `goal_updates`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT a táblához `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT a táblához `skill_criteria`
--
ALTER TABLE `skill_criteria`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT a táblához `skill_evaluations`
--
ALTER TABLE `skill_evaluations`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT a táblához `skill_evaluation_criteria`
--
ALTER TABLE `skill_evaluation_criteria`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=133;

--
-- AUTO_INCREMENT a táblához `skill_evaluation_scores`
--
ALTER TABLE `skill_evaluation_scores`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT a táblához `skill_groups`
--
ALTER TABLE `skill_groups`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT a táblához `skill_group_criteria`
--
ALTER TABLE `skill_group_criteria`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT a táblához `skill_group_members`
--
ALTER TABLE `skill_group_members`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT a táblához `skill_periods`
--
ALTER TABLE `skill_periods`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT a táblához `skill_period_criteria_snapshot`
--
ALTER TABLE `skill_period_criteria_snapshot`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT a táblához `users`
--
ALTER TABLE `users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `fk_emp_leader` FOREIGN KEY (`leader_id`) REFERENCES `employees` (`employee_number`);

--
-- Megkötések a táblához `goals`
--
ALTER TABLE `goals`
  ADD CONSTRAINT `fk_goal_leader` FOREIGN KEY (`leader_id`) REFERENCES `employees` (`employee_number`);

--
-- Megkötések a táblához `goal_assignments`
--
ALTER TABLE `goal_assignments`
  ADD CONSTRAINT `goal_assignments_ibfk_1` FOREIGN KEY (`goal_id`) REFERENCES `goals` (`id`),
  ADD CONSTRAINT `goal_assignments_ibfk_2` FOREIGN KEY (`employee_number`) REFERENCES `employees` (`employee_number`);

--
-- Megkötések a táblához `goal_updates`
--
ALTER TABLE `goal_updates`
  ADD CONSTRAINT `goal_updates_ibfk_1` FOREIGN KEY (`goal_id`) REFERENCES `goals` (`id`),
  ADD CONSTRAINT `goal_updates_ibfk_2` FOREIGN KEY (`employee_number`) REFERENCES `employees` (`employee_number`);

--
-- Megkötések a táblához `skill_evaluations`
--
ALTER TABLE `skill_evaluations`
  ADD CONSTRAINT `skill_evaluations_ibfk_1` FOREIGN KEY (`period_id`) REFERENCES `skill_periods` (`id`),
  ADD CONSTRAINT `skill_evaluations_ibfk_2` FOREIGN KEY (`employee_number`) REFERENCES `employees` (`employee_number`);

--
-- Megkötések a táblához `skill_evaluation_criteria`
--
ALTER TABLE `skill_evaluation_criteria`
  ADD CONSTRAINT `skill_evaluation_criteria_ibfk_1` FOREIGN KEY (`evaluation_id`) REFERENCES `skill_evaluations` (`id`),
  ADD CONSTRAINT `skill_evaluation_criteria_ibfk_2` FOREIGN KEY (`snapshot_criteria_id`) REFERENCES `skill_period_criteria_snapshot` (`id`);

--
-- Megkötések a táblához `skill_evaluation_scores`
--
ALTER TABLE `skill_evaluation_scores`
  ADD CONSTRAINT `skill_evaluation_scores_ibfk_1` FOREIGN KEY (`evaluation_id`) REFERENCES `skill_evaluations` (`id`),
  ADD CONSTRAINT `skill_evaluation_scores_ibfk_2` FOREIGN KEY (`general_criteria_id`) REFERENCES `skill_criteria` (`id`),
  ADD CONSTRAINT `skill_evaluation_scores_ibfk_3` FOREIGN KEY (`group_criteria_id`) REFERENCES `skill_group_criteria` (`id`),
  ADD CONSTRAINT `skill_evaluation_scores_ibfk_4` FOREIGN KEY (`snapshot_criteria_id`) REFERENCES `skill_period_criteria_snapshot` (`id`);

--
-- Megkötések a táblához `skill_group_criteria`
--
ALTER TABLE `skill_group_criteria`
  ADD CONSTRAINT `skill_group_criteria_ibfk_1` FOREIGN KEY (`group_id`) REFERENCES `skill_groups` (`id`);

--
-- Megkötések a táblához `skill_group_members`
--
ALTER TABLE `skill_group_members`
  ADD CONSTRAINT `skill_group_members_ibfk_1` FOREIGN KEY (`group_id`) REFERENCES `skill_groups` (`id`),
  ADD CONSTRAINT `skill_group_members_ibfk_2` FOREIGN KEY (`employee_number`) REFERENCES `employees` (`employee_number`);

--
-- Megkötések a táblához `skill_period_criteria_snapshot`
--
ALTER TABLE `skill_period_criteria_snapshot`
  ADD CONSTRAINT `skill_period_criteria_snapshot_ibfk_1` FOREIGN KEY (`period_id`) REFERENCES `skill_periods` (`id`);

--
-- Megkötések a táblához `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_employee` FOREIGN KEY (`employee_number`) REFERENCES `employees` (`employee_number`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;