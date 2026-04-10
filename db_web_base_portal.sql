-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 09, 2026 at 09:09 PM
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
-- Database: `db_web_base_portal`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_admin`
--

CREATE TABLE `tb_admin` (
  `admin_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_admin`
--

INSERT INTO `tb_admin` (`admin_id`, `name`, `email`, `password`) VALUES
(1, 'Main Admin', 'admin@gmail.com', '123456');

-- --------------------------------------------------------

--
-- Table structure for table `tb_guest`
--

CREATE TABLE `tb_guest` (
  `guest_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `address` text DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_resort`
--

CREATE TABLE `tb_resort` (
  `resort_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `price_range` varchar(50) DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_resort`
--

INSERT INTO `tb_resort` (`resort_id`, `name`, `description`, `price_range`, `admin_id`) VALUES
(5, 'SDFSAF', 'ASDFAS', '$233-500', 1),
(8, 'sfgdsr', 'xzcvv', 'sdfsaf', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tb_resort_message`
--

CREATE TABLE `tb_resort_message` (
  `message_id` int(11) NOT NULL,
  `guest_id` int(11) DEFAULT NULL,
  `resort_id` int(11) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `date_sent` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_resort_photos`
--

CREATE TABLE `tb_resort_photos` (
  `photo_id` int(11) NOT NULL,
  `resort_id` int(11) DEFAULT NULL,
  `photo` longblob DEFAULT NULL,
  `photo_name` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_restaurant`
--

CREATE TABLE `tb_restaurant` (
  `restaurant_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `cuisine_type` varchar(100) DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_restaurant`
--

INSERT INTO `tb_restaurant` (`restaurant_id`, `name`, `description`, `cuisine_type`, `admin_id`) VALUES
(2, 'ASDAD', 'ASDASDD', 'ASDFSFF', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tb_restaurant_message`
--

CREATE TABLE `tb_restaurant_message` (
  `message_id` int(11) NOT NULL,
  `guest_id` int(11) DEFAULT NULL,
  `restaurant_id` int(11) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `date_sent` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tb_restaurant_photos`
--

CREATE TABLE `tb_restaurant_photos` (
  `photo_id` int(11) NOT NULL,
  `restaurant_id` int(11) DEFAULT NULL,
  `photo` longblob DEFAULT NULL,
  `photo_name` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_admin`
--
ALTER TABLE `tb_admin`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `tb_guest`
--
ALTER TABLE `tb_guest`
  ADD PRIMARY KEY (`guest_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `tb_resort`
--
ALTER TABLE `tb_resort`
  ADD PRIMARY KEY (`resort_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `tb_resort_message`
--
ALTER TABLE `tb_resort_message`
  ADD PRIMARY KEY (`message_id`),
  ADD KEY `guest_id` (`guest_id`),
  ADD KEY `resort_id` (`resort_id`);

--
-- Indexes for table `tb_resort_photos`
--
ALTER TABLE `tb_resort_photos`
  ADD PRIMARY KEY (`photo_id`),
  ADD KEY `resort_id` (`resort_id`);

--
-- Indexes for table `tb_restaurant`
--
ALTER TABLE `tb_restaurant`
  ADD PRIMARY KEY (`restaurant_id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `tb_restaurant_message`
--
ALTER TABLE `tb_restaurant_message`
  ADD PRIMARY KEY (`message_id`),
  ADD KEY `guest_id` (`guest_id`),
  ADD KEY `restaurant_id` (`restaurant_id`);

--
-- Indexes for table `tb_restaurant_photos`
--
ALTER TABLE `tb_restaurant_photos`
  ADD PRIMARY KEY (`photo_id`),
  ADD KEY `restaurant_id` (`restaurant_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_admin`
--
ALTER TABLE `tb_admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tb_guest`
--
ALTER TABLE `tb_guest`
  MODIFY `guest_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tb_resort`
--
ALTER TABLE `tb_resort`
  MODIFY `resort_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tb_resort_message`
--
ALTER TABLE `tb_resort_message`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tb_resort_photos`
--
ALTER TABLE `tb_resort_photos`
  MODIFY `photo_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tb_restaurant`
--
ALTER TABLE `tb_restaurant`
  MODIFY `restaurant_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tb_restaurant_message`
--
ALTER TABLE `tb_restaurant_message`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tb_restaurant_photos`
--
ALTER TABLE `tb_restaurant_photos`
  MODIFY `photo_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tb_resort`
--
ALTER TABLE `tb_resort`
  ADD CONSTRAINT `tb_resort_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `tb_admin` (`admin_id`) ON DELETE CASCADE;

--
-- Constraints for table `tb_resort_message`
--
ALTER TABLE `tb_resort_message`
  ADD CONSTRAINT `tb_resort_message_ibfk_1` FOREIGN KEY (`guest_id`) REFERENCES `tb_guest` (`guest_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tb_resort_message_ibfk_2` FOREIGN KEY (`resort_id`) REFERENCES `tb_resort` (`resort_id`) ON DELETE CASCADE;

--
-- Constraints for table `tb_resort_photos`
--
ALTER TABLE `tb_resort_photos`
  ADD CONSTRAINT `tb_resort_photos_ibfk_1` FOREIGN KEY (`resort_id`) REFERENCES `tb_resort` (`resort_id`) ON DELETE CASCADE;

--
-- Constraints for table `tb_restaurant`
--
ALTER TABLE `tb_restaurant`
  ADD CONSTRAINT `tb_restaurant_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `tb_admin` (`admin_id`) ON DELETE CASCADE;

--
-- Constraints for table `tb_restaurant_message`
--
ALTER TABLE `tb_restaurant_message`
  ADD CONSTRAINT `tb_restaurant_message_ibfk_1` FOREIGN KEY (`guest_id`) REFERENCES `tb_guest` (`guest_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tb_restaurant_message_ibfk_2` FOREIGN KEY (`restaurant_id`) REFERENCES `tb_restaurant` (`restaurant_id`) ON DELETE CASCADE;

--
-- Constraints for table `tb_restaurant_photos`
--
ALTER TABLE `tb_restaurant_photos`
  ADD CONSTRAINT `tb_restaurant_photos_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `tb_restaurant` (`restaurant_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
