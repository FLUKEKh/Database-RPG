-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 02, 2025 at 02:53 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `odinrpg`
--

-- --------------------------------------------------------

--
-- Table structure for table `characterequip`
--

CREATE TABLE `characterequip` (
  `char_id` int(11) NOT NULL,
  `slot_type_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `characterequip`
--

INSERT INTO `characterequip` (`char_id`, `slot_type_id`, `item_id`) VALUES
(1, 1, 1),
(1, 2, 2),
(1, 3, 3),
(1, 4, 4),
(1, 5, 5),
(2, 1, 6),
(2, 2, 7),
(2, 3, 8),
(2, 4, 9),
(2, 5, 10);

-- --------------------------------------------------------

--
-- Table structure for table `characters`
--

CREATE TABLE `characters` (
  `char_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `level` int(11) NOT NULL CHECK (`level` >= 1),
  `exp` int(11) NOT NULL CHECK (`exp` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `characters`
--

INSERT INTO `characters` (`char_id`, `player_id`, `class_id`, `name`, `level`, `exp`) VALUES
(1, 1, 1, 'HeroOne', 1, 0),
(2, 1, 3, 'RogueOne', 2, 120),
(3, 2, 2, 'SorceressOne', 1, 0),
(4, 2, 2, 'SorceressTwo', 3, 350),
(5, 3, 3, 'RogueTwo', 2, 150),
(6, 4, 1, 'TankOne', 3, 400),
(7, 4, 1, 'TankTwo', 4, 650),
(8, 5, 4, 'PriestOne', 1, 0),
(9, 5, 4, 'PriestTwo', 2, 130),
(10, 5, 3, 'PriestRogue', 2, 140);

-- --------------------------------------------------------

--
-- Table structure for table `class`
--

CREATE TABLE `class` (
  `class_id` int(11) NOT NULL,
  `class_name` varchar(50) NOT NULL,
  `base_STR` int(11) NOT NULL,
  `base_AGI` int(11) NOT NULL,
  `base_VIT` int(11) NOT NULL,
  `base_INT` int(11) NOT NULL,
  `base_DEX` int(11) NOT NULL,
  `base_LUK` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `class`
--

INSERT INTO `class` (`class_id`, `class_name`, `base_STR`, `base_AGI`, `base_VIT`, `base_INT`, `base_DEX`, `base_LUK`) VALUES
(1, 'Warrior', 12, 6, 15, 3, 5, 2),
(2, 'Sorceress', 4, 6, 5, 14, 4, 3),
(3, 'Rogue', 6, 12, 6, 4, 10, 5),
(4, 'Priest', 5, 5, 8, 12, 5, 3);

-- --------------------------------------------------------

--
-- Table structure for table `classpermission`
--

CREATE TABLE `classpermission` (
  `class_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `allowed` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `classpermission`
--

INSERT INTO `classpermission` (`class_id`, `item_id`, `allowed`) VALUES
(1, 1, 1),
(1, 2, 0),
(1, 3, 0),
(1, 4, 0),
(1, 5, 0),
(1, 6, 1),
(1, 7, 0),
(1, 8, 0),
(1, 9, 0),
(1, 10, 0),
(2, 1, 0),
(2, 2, 0),
(2, 3, 0),
(2, 4, 0),
(2, 5, 1),
(2, 6, 0),
(2, 7, 1),
(2, 8, 1),
(2, 9, 1),
(2, 10, 1),
(3, 1, 0),
(3, 2, 0),
(3, 3, 1),
(3, 4, 1),
(3, 5, 1),
(3, 6, 1),
(3, 7, 0),
(3, 8, 0),
(3, 9, 1),
(3, 10, 1),
(4, 1, 0),
(4, 2, 0),
(4, 3, 0),
(4, 4, 1),
(4, 5, 1),
(4, 6, 0),
(4, 7, 1),
(4, 8, 1),
(4, 9, 1),
(4, 10, 0);

-- --------------------------------------------------------

--
-- Table structure for table `guild`
--

CREATE TABLE `guild` (
  `guild_id` int(11) NOT NULL,
  `guild_name` varchar(100) NOT NULL,
  `leader_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `guild`
--

INSERT INTO `guild` (`guild_id`, `guild_name`, `leader_id`) VALUES
(1, 'Knights of Valor', 1),
(2, 'Sorceress Guild', 2),
(3, 'Shadow Thieves', 3);

-- --------------------------------------------------------

--
-- Table structure for table `item`
--

CREATE TABLE `item` (
  `item_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `item_type` varchar(50) NOT NULL,
  `slot_type_id` int(11) NOT NULL,
  `req_level` int(11) NOT NULL CHECK (`req_level` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `item`
--

INSERT INTO `item` (`item_id`, `name`, `item_type`, `slot_type_id`, `req_level`) VALUES
(1, 'Sword of Light', 'Weapon', 1, 1),
(2, 'Iron Helmet', 'Armor', 2, 1),
(3, 'Leather Armor', 'Armor', 3, 1),
(4, 'Steel Boots', 'Armor', 4, 2),
(5, 'Ring of Luck', 'Accessory', 5, 1),
(6, 'Axe of Fury', 'Weapon', 1, 3),
(7, 'Sorceress Hat', 'Armor', 2, 1),
(8, 'Cloak of Shadows', 'Armor', 3, 2),
(9, 'Swift Boots', 'Boots', 4, 2),
(10, 'Ring of Power', 'Accessory', 5, 3);

-- --------------------------------------------------------

--
-- Table structure for table `leveltable`
--

CREATE TABLE `leveltable` (
  `level` int(11) NOT NULL,
  `min_exp` int(11) NOT NULL CHECK (`min_exp` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leveltable`
--

INSERT INTO `leveltable` (`level`, `min_exp`) VALUES
(1, 0),
(2, 100),
(3, 300),
(4, 600),
(5, 1000);

-- --------------------------------------------------------

--
-- Table structure for table `player`
--

CREATE TABLE `player` (
  `player_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `player`
--

INSERT INTO `player` (`player_id`, `username`, `email`, `password`) VALUES
(1, 'Hero123', 'hero123@example.com', 'pass123'),
(2, 'Sorceress456', 'sorceress456@example.com', 'pass456'),
(3, 'Rogue789', 'rogue789@example.com', 'pass789'),
(4, 'Tank101', 'tank101@example.com', 'pass101'),
(5, 'Priest202', 'priest202@example.com', 'pass202');

-- --------------------------------------------------------

--
-- Table structure for table `skill`
--

CREATE TABLE `skill` (
  `skill_id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `skill_name` varchar(100) NOT NULL,
  `req_level` int(11) NOT NULL CHECK (`req_level` >= 0),
  `power` int(11) NOT NULL CHECK (`power` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `skill`
--

INSERT INTO `skill` (`skill_id`, `class_id`, `skill_name`, `req_level`, `power`) VALUES
(1, 1, 'Slash', 1, 50),
(2, 1, 'Shield Block', 2, 30),
(3, 2, 'Fireball', 1, 60),
(4, 2, 'Ice Lance', 2, 70),
(5, 2, 'Lightning Bolt', 3, 90),
(6, 3, 'Backstab', 1, 40),
(7, 3, 'Stealth', 2, 0),
(8, 3, 'Poison Blade', 3, 50),
(9, 1, 'War Cry', 3, 20),
(10, 2, 'Mana Shield', 4, 0);

-- --------------------------------------------------------

--
-- Table structure for table `slottype`
--

CREATE TABLE `slottype` (
  `slot_type_id` int(11) NOT NULL,
  `slot_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `slottype`
--

INSERT INTO `slottype` (`slot_type_id`, `slot_name`) VALUES
(3, 'Armor'),
(4, 'Boots'),
(2, 'Helmet'),
(5, 'Ring'),
(1, 'Weapon');

-- --------------------------------------------------------

--
-- Table structure for table `stats`
--

CREATE TABLE `stats` (
  `stat_id` int(11) NOT NULL,
  `stat_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stats`
--

INSERT INTO `stats` (`stat_id`, `stat_name`) VALUES
(2, 'AGI'),
(5, 'DEX'),
(4, 'INT'),
(6, 'LUK'),
(1, 'STR'),
(3, 'VIT');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `characterequip`
--
ALTER TABLE `characterequip`
  ADD PRIMARY KEY (`char_id`,`slot_type_id`),
  ADD KEY `slot_type_id` (`slot_type_id`),
  ADD KEY `idx_item_id` (`item_id`);

--
-- Indexes for table `characters`
--
ALTER TABLE `characters`
  ADD PRIMARY KEY (`char_id`),
  ADD UNIQUE KEY `unique_name_per_player` (`player_id`,`name`),
  ADD KEY `idx_player_id` (`player_id`),
  ADD KEY `idx_class_id` (`class_id`),
  ADD KEY `idx_level` (`level`);

--
-- Indexes for table `class`
--
ALTER TABLE `class`
  ADD PRIMARY KEY (`class_id`),
  ADD KEY `idx_class_name` (`class_name`);

--
-- Indexes for table `classpermission`
--
ALTER TABLE `classpermission`
  ADD PRIMARY KEY (`class_id`,`item_id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `guild`
--
ALTER TABLE `guild`
  ADD PRIMARY KEY (`guild_id`),
  ADD KEY `idx_guild_name` (`guild_name`),
  ADD KEY `idx_leader_id` (`leader_id`);

--
-- Indexes for table `item`
--
ALTER TABLE `item`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `idx_name` (`name`),
  ADD KEY `idx_item_type` (`item_type`),
  ADD KEY `idx_slot_type_id` (`slot_type_id`),
  ADD KEY `idx_req_level` (`req_level`);

--
-- Indexes for table `leveltable`
--
ALTER TABLE `leveltable`
  ADD PRIMARY KEY (`level`),
  ADD KEY `idx_min_exp` (`min_exp`);

--
-- Indexes for table `player`
--
ALTER TABLE `player`
  ADD PRIMARY KEY (`player_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_email` (`email`);

--
-- Indexes for table `skill`
--
ALTER TABLE `skill`
  ADD PRIMARY KEY (`skill_id`),
  ADD KEY `idx_class_id` (`class_id`),
  ADD KEY `idx_skill_name` (`skill_name`),
  ADD KEY `idx_req_level` (`req_level`);

--
-- Indexes for table `slottype`
--
ALTER TABLE `slottype`
  ADD PRIMARY KEY (`slot_type_id`),
  ADD UNIQUE KEY `slot_name` (`slot_name`),
  ADD KEY `idx_slot_name` (`slot_name`);

--
-- Indexes for table `stats`
--
ALTER TABLE `stats`
  ADD PRIMARY KEY (`stat_id`),
  ADD UNIQUE KEY `stat_name` (`stat_name`),
  ADD KEY `idx_stat_name` (`stat_name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `characters`
--
ALTER TABLE `characters`
  MODIFY `char_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `class`
--
ALTER TABLE `class`
  MODIFY `class_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `guild`
--
ALTER TABLE `guild`
  MODIFY `guild_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `item`
--
ALTER TABLE `item`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `player`
--
ALTER TABLE `player`
  MODIFY `player_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `skill`
--
ALTER TABLE `skill`
  MODIFY `skill_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `slottype`
--
ALTER TABLE `slottype`
  MODIFY `slot_type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `stats`
--
ALTER TABLE `stats`
  MODIFY `stat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `characterequip`
--
ALTER TABLE `characterequip`
  ADD CONSTRAINT `characterequip_ibfk_1` FOREIGN KEY (`char_id`) REFERENCES `characters` (`char_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `characterequip_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `item` (`item_id`),
  ADD CONSTRAINT `characterequip_ibfk_3` FOREIGN KEY (`slot_type_id`) REFERENCES `slottype` (`slot_type_id`);

--
-- Constraints for table `characters`
--
ALTER TABLE `characters`
  ADD CONSTRAINT `characters_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `characters_ibfk_2` FOREIGN KEY (`class_id`) REFERENCES `class` (`class_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `characters_ibfk_3` FOREIGN KEY (`level`) REFERENCES `leveltable` (`level`);

--
-- Constraints for table `classpermission`
--
ALTER TABLE `classpermission`
  ADD CONSTRAINT `classpermission_ibfk_1` FOREIGN KEY (`class_id`) REFERENCES `class` (`class_id`),
  ADD CONSTRAINT `classpermission_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `item` (`item_id`);

--
-- Constraints for table `guild`
--
ALTER TABLE `guild`
  ADD CONSTRAINT `guild_ibfk_1` FOREIGN KEY (`leader_id`) REFERENCES `player` (`player_id`);

--
-- Constraints for table `item`
--
ALTER TABLE `item`
  ADD CONSTRAINT `item_ibfk_1` FOREIGN KEY (`slot_type_id`) REFERENCES `slottype` (`slot_type_id`);

--
-- Constraints for table `skill`
--
ALTER TABLE `skill`
  ADD CONSTRAINT `skill_ibfk_1` FOREIGN KEY (`class_id`) REFERENCES `class` (`class_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
