-- Schema-only setup for the football_academy database.
-- This script creates missing tables and does not insert or delete application data.

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;




-- Table structure for `injury`
CREATE TABLE IF NOT EXISTS `injury` (
  `injury_id` int(11) NOT NULL AUTO_INCREMENT,
  `injury_disc` varchar(50) NOT NULL,
  `injury_date` date NOT NULL,
  `injury_severity` varchar(50) DEFAULT NULL,
  `recovery_date` date NOT NULL,
  `player_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`injury_id`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `injury_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table structure for `matches`
CREATE TABLE IF NOT EXISTS `matches` (
  `match_id` int(11) NOT NULL AUTO_INCREMENT,
  `match_date` datetime NOT NULL,
  `stadium` varchar(50) NOT NULL,
  `host_team_score` int(11) DEFAULT 0,
  `guest_team_score` int(11) DEFAULT 0,
  `host_team_name` varchar(50) DEFAULT NULL,
  `tournament_id` int(11) DEFAULT NULL,
  `guest_team_name` varchar(50) NOT NULL,
  PRIMARY KEY (`match_id`),
  KEY `tournament_id` (`tournament_id`),
  KEY `team_name` (`host_team_name`) USING BTREE,
  KEY `ref` (`guest_team_name`),
  CONSTRAINT `matches_ibfk_1` FOREIGN KEY (`host_team_name`) REFERENCES `team` (`team_name`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `matches_ibfk_2` FOREIGN KEY (`tournament_id`) REFERENCES `tournament` (`tournament_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `ref` FOREIGN KEY (`guest_team_name`) REFERENCES `team` (`team_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table structure for `match_event`
CREATE TABLE IF NOT EXISTS `match_event` (
  `event_id` int(11) NOT NULL AUTO_INCREMENT,
  `match_id` int(11) DEFAULT NULL,
  `player_id` int(11) DEFAULT NULL,
  `event_type` varchar(50) DEFAULT NULL,
  `event_time` time DEFAULT NULL,
  PRIMARY KEY (`event_id`),
  KEY `match_id` (`match_id`),
  KEY `player_id` (`player_id`),
  CONSTRAINT `match_event_ibfk_1` FOREIGN KEY (`match_id`) REFERENCES `matches` (`match_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `match_event_ibfk_2` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_dsd` CHECK (`event_type` in ('assist','goal'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table structure for `player`
CREATE TABLE IF NOT EXISTS `player` (
  `player_id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `position` varchar(3) NOT NULL,
  `date_of_birth` datetime NOT NULL,
  `nationality` varchar(50) NOT NULL,
  `height` double NOT NULL,
  `weight` double NOT NULL,
  `shirt_number` int(11) NOT NULL,
  `email` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`player_id`),
  UNIQUE KEY `email` (`email`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table structure for `player_team_membership`
CREATE TABLE IF NOT EXISTS `player_team_membership` (
  `membership_ID` int(11) NOT NULL AUTO_INCREMENT,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `contract_type` varchar(50) NOT NULL,
  `role` varchar(50) NOT NULL,
  `player_id` int(11) DEFAULT NULL,
  `team_name` varchar(50) DEFAULT NULL,
  `is_captain` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`membership_ID`),
  KEY `fk_player_cascade` (`player_id`),
  KEY `fk_team_cascade` (`team_name`),
  CONSTRAINT `fk_player_cascade` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_team_cascade` FOREIGN KEY (`team_name`) REFERENCES `team` (`team_name`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table structure for `registers`
CREATE TABLE IF NOT EXISTS `registers` (
  `team_name` varchar(50) NOT NULL,
  `tournament_id` int(11) NOT NULL,
  `point` double DEFAULT NULL,
  PRIMARY KEY (`team_name`,`tournament_id`),
  KEY `tournament_id` (`tournament_id`),
  CONSTRAINT `registers_ibfk_1` FOREIGN KEY (`team_name`) REFERENCES `team` (`team_name`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `registers_ibfk_2` FOREIGN KEY (`tournament_id`) REFERENCES `tournament` (`tournament_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table structure for `team`
CREATE TABLE IF NOT EXISTS `team` (
  `team_name` varchar(50) NOT NULL,
  `founded_year` year(4) NOT NULL DEFAULT 0000,
  `city` varchar(50) NOT NULL,
  `current_rank` int(11) DEFAULT NULL,
  PRIMARY KEY (`team_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table structure for `team_join_request`
CREATE TABLE IF NOT EXISTS `team_join_request` (
  `request_id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` int(11) NOT NULL,
  `team_name` varchar(50) NOT NULL,
  `request_date` datetime NOT NULL,
  `status` varchar(20) DEFAULT 'pending',
  PRIMARY KEY (`request_id`),
  KEY `player_id` (`player_id`),
  KEY `team_name` (`team_name`),
  CONSTRAINT `team_join_request_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `team_join_request_ibfk_2` FOREIGN KEY (`team_name`) REFERENCES `team` (`team_name`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table structure for `tournament`
CREATE TABLE IF NOT EXISTS `tournament` (
  `tournament_id` int(11) NOT NULL AUTO_INCREMENT,
  `tournament_name` varchar(50) NOT NULL,
  `city` varchar(50) DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `first_prize` varchar(50) NOT NULL,
  `second_prize` varchar(50) NOT NULL,
  PRIMARY KEY (`tournament_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table structure for `tournament_registration_request`
CREATE TABLE IF NOT EXISTS `tournament_registration_request` (
  `request_id` int(11) NOT NULL AUTO_INCREMENT,
  `tournament_id` int(11) NOT NULL,
  `team_name` varchar(100) NOT NULL,
  `captain_id` int(11) NOT NULL,
  `request_date` datetime NOT NULL DEFAULT current_timestamp(),
  `status` enum('pending','accepted','rejected') DEFAULT 'pending',
  `points` int(11) DEFAULT 0,
  PRIMARY KEY (`request_id`),
  UNIQUE KEY `unique_pending_request` (`tournament_id`,`team_name`,`status`),
  KEY `captain_id` (`captain_id`),
  KEY `idx_tournament_status` (`tournament_id`,`status`),
  KEY `idx_team_status` (`team_name`,`status`),
  CONSTRAINT `tournament_registration_request_ibfk_1` FOREIGN KEY (`tournament_id`) REFERENCES `tournament` (`tournament_id`) ON DELETE CASCADE,
  CONSTRAINT `tournament_registration_request_ibfk_2` FOREIGN KEY (`team_name`) REFERENCES `team` (`team_name`) ON DELETE CASCADE,
  CONSTRAINT `tournament_registration_request_ibfk_3` FOREIGN KEY (`captain_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create or update the view without binding it to a specific database user.

CREATE OR REPLACE ALGORITHM=UNDEFINED SQL SECURITY INVOKER VIEW `team_player_stats` AS SELECT 
    t.team_name, 
    COUNT(DISTINCT ptm.player_id) as player_count
FROM team t
LEFT JOIN player_team_membership ptm 
    ON t.team_name = ptm.team_name 
    AND ptm.end_date > NOW()
GROUP BY t.team_name 
;

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
