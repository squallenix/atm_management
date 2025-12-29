-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 16, 2025 at 10:16 AM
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
-- Database: `atm_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `type` enum('Deposit','Withdraw','Recharge') NOT NULL,
  `amount` double DEFAULT NULL,
  `ts` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `type`, `amount`, `ts`) VALUES
(1, 1, 'Deposit', 1230, '2025-06-16 11:10:07'),
(2, 1, 'Deposit', 10000, '2025-06-16 11:17:08'),
(3, 1, 'Withdraw', 2000, '2025-06-16 11:17:17'),
(4, 1, 'Withdraw', 2000, '2025-06-16 11:17:18'),
(5, 1, 'Withdraw', 2000, '2025-06-16 11:17:18'),
(6, 1, 'Withdraw', 2000, '2025-06-16 11:17:19'),
(7, 1, 'Recharge', 11111111, '2025-06-16 11:17:25'),
(8, 1, 'Deposit', 10000, '2025-06-16 11:59:30'),
(9, 1, 'Deposit', 50000, '2025-06-16 12:19:26'),
(10, 1, 'Withdraw', 60000, '2025-06-16 12:26:03'),
(11, 1, 'Deposit', 1000, '2025-06-16 13:46:49'),
(12, 1, 'Withdraw', 1000, '2025-06-16 13:46:54'),
(13, 1, 'Deposit', 10000, '2025-06-16 13:56:27'),
(14, 1, 'Withdraw', 2000, '2025-06-16 13:56:37'),
(15, 1, 'Recharge', 100, '2025-06-16 13:58:10'),
(16, 2, 'Deposit', 50000, '2025-06-16 14:02:41'),
(17, 2, 'Withdraw', 1000, '2025-06-16 14:02:47'),
(18, 2, 'Recharge', 200, '2025-06-16 14:02:55');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `cardnumber` varchar(32) DEFAULT NULL,
  `pin` varchar(10) DEFAULT NULL,
  `balance` double DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `cardnumber`, `pin`, `balance`) VALUES
(1, '1234567', '1234', 7900),
(2, '1231234', '2323', 48800);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cardnumber` (`cardnumber`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
