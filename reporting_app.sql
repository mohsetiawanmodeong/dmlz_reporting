-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 01, 2026 at 03:59 AM
-- Server version: 8.4.3
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `reporting_app`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `crew` tinyint(1) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `crew`, `email`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Ryan', 1, 'ryanpdw10@gmail.com', '$2y$10$tPs7GLhuFxNpehHdFIGiaOFg5p3bQ4SjwIdUsFOxv1bjBiRWa5uBG', NULL, '2025-11-23 13:26:39', '2025-12-16 01:39:49');

-- --------------------------------------------------------

--
-- Table structure for table `daily_manpower`
--

CREATE TABLE `daily_manpower` (
  `id` int NOT NULL,
  `date` date NOT NULL,
  `datetime` datetime NOT NULL,
  `id_employee` int NOT NULL,
  `status` tinyint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `daily_report_haulage`
--

CREATE TABLE `daily_report_haulage` (
  `id` int NOT NULL,
  `date` date NOT NULL,
  `id_machine` int NOT NULL,
  `smu` float NOT NULL,
  `job_description` text NOT NULL,
  `id_location` int NOT NULL,
  `job_status` tinyint NOT NULL,
  `start` datetime NOT NULL,
  `finish` datetime NOT NULL,
  `duration` int GENERATED ALWAYS AS (timestampdiff(SECOND,`start`,`finish`)) STORED,
  `crew` varchar(25) NOT NULL,
  `technician1` int DEFAULT '0',
  `technician2` int DEFAULT '0',
  `technician3` int DEFAULT '0',
  `technician4` int DEFAULT '0',
  `technician5` int DEFAULT '0',
  `technician6` int DEFAULT '0',
  `technician7` int DEFAULT '0',
  `id_created` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_up` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `daily_report_offboard`
--

CREATE TABLE `daily_report_offboard` (
  `id` int NOT NULL,
  `date` date NOT NULL,
  `job_description` text NOT NULL,
  `id_location` int NOT NULL,
  `job_status` tinyint NOT NULL,
  `start` datetime NOT NULL,
  `finish` datetime NOT NULL,
  `duration` int GENERATED ALWAYS AS (timestampdiff(SECOND,`start`,`finish`)) STORED,
  `crew` varchar(25) NOT NULL,
  `technician1` int DEFAULT '0',
  `technician2` int DEFAULT '0',
  `technician3` int DEFAULT '0',
  `technician4` int DEFAULT '0',
  `technician5` int DEFAULT '0',
  `technician6` int DEFAULT '0',
  `technician7` int DEFAULT '0',
  `id_created` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_up` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `daily_report_onboard`
--

CREATE TABLE `daily_report_onboard` (
  `id` int NOT NULL,
  `date` date NOT NULL,
  `id_machine` int NOT NULL,
  `smu` float NOT NULL,
  `job_description` text NOT NULL,
  `id_location` int NOT NULL,
  `job_status` tinyint NOT NULL,
  `start` datetime NOT NULL,
  `finish` datetime NOT NULL,
  `duration` int GENERATED ALWAYS AS (timestampdiff(SECOND,`start`,`finish`)) STORED,
  `crew` varchar(25) NOT NULL,
  `technician1` int DEFAULT '0',
  `technician2` int DEFAULT '0',
  `technician3` int DEFAULT '0',
  `technician4` int DEFAULT '0',
  `technician5` int DEFAULT '0',
  `technician6` int DEFAULT '0',
  `technician7` int DEFAULT '0',
  `id_created` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_up` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Trakindo Technology', 'Technology', '2025-11-23 13:23:43', '2025-11-24 10:47:30'),
(2, 'PTFI', 'PTFI', '2025-11-23 13:23:43', '2025-11-23 13:40:06');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int NOT NULL,
  `department_id` int NOT NULL,
  `id_ptfi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `crew` tinyint NOT NULL,
  `position` tinyint NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `address` text,
  `remember_token` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `department_id`, `id_ptfi`, `crew`, `position`, `name`, `email`, `phone`, `password`, `photo`, `address`, `remember_token`, `created_at`, `updated_at`) VALUES
(7, 1, '80028829', 1, 1, 'Iriansyah Ahmad M', '10000740', '082228060255', '$2y$10$IsBn5yxCVsWlWIsv5dS3iOMyoU530dUDl9rbAqNGpLTfIp9n0g1RK', NULL, 'Barrack AA 220', NULL, '2025-11-23 15:27:02', '2025-12-18 05:42:36'),
(9, 1, '80031499', 1, 1, 'Aan Rifaldi', '80031499', '', '$2y$10$MDqeLDrZdWGCLfEPeIYh2.3MKgLuUzYR4I8OO7bVZNURATmxTV/2W', NULL, 'AA', NULL, '2025-11-23 15:48:13', '2025-12-18 02:44:39'),
(10, 1, '80032529', 1, 1, 'Aditya Anggara', 'Aditya Anggara', '', '$2y$10$OQSjtueDCZeoxrVQjswrIud0q7zMjk9rdgfKCW24S5EKiVdWe.KWK', NULL, '', NULL, '2025-11-23 15:48:38', '2025-11-23 15:51:21'),
(11, 1, '80023427', 3, 1, 'Agung Riyandi', '80023427', '', '$2y$10$7xWcfGkhcc67eO3EHypZI.zCYYeCwyDX2j8BM8K6hdk4KWqyARqoG', NULL, '', NULL, '2025-11-23 15:48:57', '2025-11-25 11:12:31'),
(12, 1, '906861', 2, 1, 'Ahmad Alex', '906861', '', '$2y$10$mawUZ0GwqVB9LB1qj/f4E.qK0zsLIAfUWvZlrsj9b6/qHQrWpR0aW', NULL, '', NULL, '2025-11-23 15:49:13', '2025-12-23 15:17:42'),
(13, 1, '80017558', 2, 1, 'Ajie Dwi Septian', 'Ajie Dwi Septian', '', '$2y$10$ZmmS1AGYPfBCttWHT/VQBeeD9DtMCA7ISsGjdYrMRBj1KtYUyrShC', NULL, '', NULL, '2025-11-23 15:49:27', '2025-11-23 15:52:53'),
(14, 1, '890099', 3, 1, 'Alex Herdy Septia Purnama', 'Alex Herdy Septia Purnama', '', '$2y$10$0iaKbkJ1L5lQUwOT8SfSuOUfqczDsVjHkZWF2O6B1MoDL4d7yviYm', NULL, '', NULL, '2025-11-23 15:49:49', '2025-11-23 15:52:59'),
(15, 1, '80005455', 3, 2, 'Andrik Prabowo', 'Andrik Prabowo', '', '$2y$10$CwGYILC7z7sYYnRs.m8S5OB9vAEUgORKWtfu.5FVlzONsvXjUyrW2', NULL, '', NULL, '2025-11-23 15:50:07', '2025-11-23 15:53:10'),
(16, 1, '853105', 3, 2, 'Anshar', '853105', '', '$2y$10$u/rRP6v73MFpf54YyWbFIeYzUb1YOvL.fpwE.hkJG9AJ2LE1LTSFe', NULL, '', NULL, '2025-11-23 15:50:22', '2025-12-29 02:01:37'),
(17, 1, '80028676', 3, 1, 'Ari Wiguna', 'Ari Wiguna', '', '$2y$10$LfjZIT1QK3aRprLi7ZXwS.kGu/YxEIpdpbZ26hWWMpa9UBKd0GJhO', NULL, '', NULL, '2025-11-23 15:50:43', '2025-11-23 15:54:02'),
(18, 1, '80024626', 3, 1, 'Aris Sailan Kareth', 'Aris Sailan Kareth', '', '$2y$10$T2sdHPJ4S61iMD3e9MSJAuhUecqXwM802HIdCdLQIHPmJuUjhpqWC', NULL, '', NULL, '2025-11-23 15:51:07', '2025-11-23 15:51:07'),
(19, 1, '80025020', 1, 1, 'Asyopder Enos Lewi Wader', 'Asyopder Enos Lewi Wader', '', '$2y$10$kJaYuP/U.bQhBm8RjjdECeg.O//jX81vb6bE31iSzcx5VirdO/VaG', NULL, '', NULL, '2025-11-23 15:54:59', '2025-11-23 15:54:59'),
(20, 1, '80031714', 3, 1, 'Bryan Nurry Wildany', 'Bryan Nurry Wildany', '', '$2y$10$R.DedJrPSZ5dZaUjW9j1ee0KCNx1XsWUuUQCi8IC4xxgOsV.Hkej2', NULL, '', NULL, '2025-11-23 15:55:22', '2025-11-23 15:55:22'),
(21, 1, '852761', 3, 2, 'Budi Hari Kurniawan', 'Budi Hari Kurniawan', '', '$2y$10$pUzJiVi./BtGPa8EBAdwROJ.Cc18L3gTtEe6klpugII7S7E98fgFe', NULL, '', NULL, '2025-11-23 15:57:46', '2025-11-23 15:57:46'),
(22, 1, '80025756', 2, 1, 'Daniel Febriano Takimay', 'Daniel Febriano Takimay', '', '$2y$10$9PQ5PZvHdKCKlaiSCeoSiuChNLIPMw4wycIl2NE1EdzhhLVZ6wHTm', NULL, '', NULL, '2025-11-23 15:58:07', '2025-11-23 15:58:07'),
(23, 1, '909709', 2, 2, 'Didik Wianto', 'Didik Wianto', '', '$2y$10$A1JFpTbUM0C.KZu0SCSzsOAPtOAs/.mNYf9s9dmTRQakEmlMO9zFW', NULL, '', NULL, '2025-11-23 15:58:22', '2025-11-23 15:58:22'),
(24, 1, '909471', 2, 1, 'Dika Handoko Putro', 'Dika Handoko Putro', '', '$2y$10$TBRxnzoqov0WbVY1.H8pwOGlw6eKvhTBDYr2v3DNRDqwfRKmsEfDO', NULL, '', NULL, '2025-11-23 15:58:55', '2025-11-23 15:58:55'),
(25, 1, '908507', 2, 2, 'Dika Kurniawan', 'Dika Kurniawan', '', '$2y$10$7Hy4ZdAXvj3OJJaLXS6MCOoj1.CjWLdUzpmeNC2VMrK367S/1cstC', NULL, '', NULL, '2025-11-23 15:59:09', '2025-11-23 15:59:09'),
(26, 1, '883284', 1, 2, 'Fahmi Jaya Purnama', 'Fahmi Jaya Purnama', '', '$2y$10$io1da23HjEfw1M6LlAhDj.JOB49gLjdb1U3GK6eqddvg8nDtWJ0SS', NULL, '', NULL, '2025-11-23 15:59:24', '2025-11-23 15:59:24'),
(27, 1, '80024625', 2, 1, 'Gasper Simon Nuburi', 'Gasper Simon Nuburi', '', '$2y$10$7i8jIUF1Gjdm7Qd1AfTdCO43n5SWqEIkdm4CWWp0R5nlLZ6vO7zf6', NULL, '', NULL, '2025-11-23 15:59:44', '2025-11-23 15:59:44'),
(29, 1, '80025035', 2, 1, 'Heindreson Sitaniapessy', 'Heindreson Sitaniapessy', '', '$2y$10$E.YL7Mq34v59srgcnyE7/OzI/jKtHSEHDnqQlIf4eVjLZ1gS2c.jy', NULL, '', NULL, '2025-11-23 16:00:39', '2025-11-23 16:00:39'),
(30, 1, '909530', 1, 2, 'Henry Yudhistira Mardjuki', 'Henry Yudhistira Mardjuki', '', '$2y$10$SmzOXXidoD2J0IIkuHEbseUDKP0AzxlY3QME8rUY6t0IrdUW4Xc72', NULL, '', NULL, '2025-11-23 16:00:55', '2025-11-23 16:00:55'),
(31, 1, '899507', 2, 1, 'Herianto Bin Antonius', 'Herianto Bin Antonius', '', '$2y$10$R4LKWsS/fQ6kju3/SLndde95jGwQmxoTB9BcNb1XK54uQqP/deouu', NULL, '', NULL, '2025-11-23 16:01:11', '2025-11-23 16:01:11'),
(32, 1, '80028827', 2, 1, 'Ibrahim Indra Handoko Saefudin', 'Ibrahim Indra Handoko Saefudin', '', '$2y$10$VxSBVOgqtV4gDeg1G.ixKusKDyp4iRoJxdvQQxFwIvKyOh30IiOI2', NULL, '', NULL, '2025-11-23 16:01:38', '2025-11-23 16:01:38'),
(33, 1, '80032893', 1, 1, 'Ikhwan Asnan Hakim', 'Ikhwan Asnan Hakim', '', '$2y$10$m0LkMIJ8RuuEUDV34JIwLe2QoameVMzE2jHnXl2M0LRbMeOttAQ66', NULL, '', NULL, '2025-11-23 16:01:52', '2025-11-23 16:01:52'),
(34, 1, '80007606', 3, 1, 'Isra\'ir', 'Isra&#039;ir', '', '$2y$10$U1Mt24.PGAcguSRgo.dpMeFkGIhu5ahhI93v.r02CbchkKaQPREJ.', NULL, '', NULL, '2025-11-23 16:02:10', '2025-12-29 07:23:29'),
(35, 1, '901048', 1, 1, 'Junaidi Putra', '19031', '', '$2y$10$rCYSMRIiUIEr0YeyazdQPu./8vjPnzJpBHoos37A8Q4FGQ1.Qgr/2', NULL, '', NULL, '2025-11-23 16:02:26', '2025-12-18 05:51:21'),
(36, 1, '80006786', 3, 2, 'Kasidin', 'Kasidin', '', '$2y$10$hOW1w1uPFwfxwFRo2nQig.S32xlPnB21XEy3tUI0QTmYGWPV/F/Na', NULL, '', NULL, '2025-11-23 16:02:51', '2025-11-23 16:02:51'),
(37, 1, '80024624', 2, 1, 'Kris Tabuni', 'Kris Tabuni', '', '$2y$10$w3xx6SFj.cJ00s4FqAhHSeax3BzbhDxmZ.WpbGgzsDuGskamFfWV6', NULL, '', NULL, '2025-11-23 16:03:13', '2025-11-23 16:03:13'),
(38, 1, '80007978', 2, 1, 'M Rifal Aditiya', 'M Rifal Aditiya', '', '$2y$10$TmNGuTwIAEdtZvjq1XAbtOe2KRnTCpJfMVrs926Ua.QmzJYGc1QeW', NULL, '', NULL, '2025-11-23 16:03:31', '2025-11-23 16:03:31'),
(39, 1, '80025762', 3, 1, 'M. Indra', 'M. Indra', '', '$2y$10$ohDR3L7zRK03TdwP13yhHe6OJvcjbyxkEN7s/hXFYMuq3pEIMvNiq', NULL, '', NULL, '2025-11-23 16:03:48', '2025-11-23 16:03:48'),
(40, 1, '877721', 1, 4, 'Mandang', 'Mandang', '', '$2y$10$l8Y5JrZ6PWhdcJX5Kn7/PuAKtAELzn0vdxTOvBmb2RqrQhdNuR9U.', NULL, '', NULL, '2025-11-23 16:04:08', '2025-11-23 16:04:08'),
(41, 1, '80028637', 3, 1, 'Marwan', 'Marwan', '', '$2y$10$gqNqUFj/chkOIYMivB3hAe8yPi1EHq0/nRU1PQqTNJDwNdOeyfFMS', NULL, '', NULL, '2025-11-23 16:04:24', '2025-11-23 16:04:24'),
(42, 1, '80025759', 2, 1, 'Menase Gasper Morin', 'Menase Gasper Morin', '', '$2y$10$myAzlcKbnV4HBhhtsko14.NjsUyLfTNT2VnkEVCVKPeMHk0Mwy4UK', NULL, '', NULL, '2025-11-23 16:04:38', '2025-11-23 16:04:38'),
(43, 1, '80007971', 3, 1, 'Mikhael Diponegoro', 'Mikhael Diponegoro', '', '$2y$10$jwSuvcfUzH5BJo3c64aKi.lcKxNBqL381lYhR.1VJMnxOdcT3HwNa', NULL, '', NULL, '2025-11-23 16:04:53', '2025-11-23 16:04:53'),
(44, 1, '80031579', 2, 1, 'Muh. Fajar Maulana', 'Muh. Fajar Maulana', '', '$2y$10$msRnf6tQKczUj576qK9DbeYDRjejB42bBC9Pm7BmsB1hX/tiX6X96', NULL, '', NULL, '2025-11-23 16:05:10', '2025-11-23 16:05:10'),
(45, 1, '80007975', 1, 1, 'Muhamad Rudi Munandar', 'Muhamad Rudi Munandar', '', '$2y$10$wzg.iJMU4PEY6uYQLUbk0eWvlHOYgEn1mjHjWrRhlkaA8V6peINyi', NULL, '', NULL, '2025-11-23 16:05:23', '2025-11-23 16:05:23'),
(47, 1, '80032534', 1, 1, 'Muhammad Haryono S', 'Muhammad Haryono S', '', '$2y$10$BXOFpc/aPOmF9nxUC05/.OSMadfAqZ95FCOKSKO7s1RyBe150A1Ae', NULL, '', NULL, '2025-11-23 16:07:11', '2025-11-23 16:07:11'),
(48, 1, '80017543', 1, 1, 'Muhammad Sirojuddien', 'Muhammad Sirojuddien', '', '$2y$10$H.EY1L96SE0T9YHvZlKzrOa7nwtQ3kxh/6lyk6K453jOAg1hvwmJC', NULL, '', NULL, '2025-11-23 16:07:26', '2025-11-23 16:07:26'),
(49, 1, '80025033', 1, 1, 'Nijarmiko Saebani', 'Nijarmiko Saebani', '', '$2y$10$6k0Tjho36RcD55tETZVSq.gGqW5TYP7gsqn5PjIgPY2x2I26xCrja', NULL, '', NULL, '2025-11-23 16:07:42', '2025-11-23 16:07:42'),
(50, 1, '907532', 1, 3, 'Nur Khoiri', 'Nur Khoiri', '', '$2y$10$E.iCxaESBhKrXeoKQtwKt.pzZLBuYkOaQk1MJYuq8yld4Z079UaKW', NULL, '', NULL, '2025-11-23 16:07:57', '2025-11-23 16:07:57'),
(51, 1, '80014380', 1, 1, 'Oktavianus Simopiaref', 'Oktavianus Simopiaref', '', '$2y$10$d4aGCviZg4gp10xgn.7ZEObQvmFXR59fyHZ0hle9Rf6/OSDLDdUDK', NULL, '', NULL, '2025-11-23 16:08:10', '2025-11-23 16:08:10'),
(53, 1, '876077', 3, 4, 'Priyanto', 'Priyanto', '', '$2y$10$77lDfHt.dyuKiUUaqFmaQ.VBMA996er7mRvFCLkVn0hn/8ZVVIHGS', NULL, '', NULL, '2025-11-23 16:08:57', '2025-11-23 16:08:57'),
(54, 1, '80018028', 1, 1, 'Ragil Radian', 'Ragil Radian', '', '$2y$10$2sFRCN3shO2vEbKLYPcmwOs3Cze11BPK7zT9g1H6vvSGj//AUxZFi', NULL, '', NULL, '2025-11-23 16:09:12', '2025-11-23 16:09:12'),
(55, 1, '80032531', 3, 1, 'Resky Sulfian Syafar', '80032531', '', '$2y$10$CePgKN2Cic7dIYOaoocPe.PkTC9e44Y8NsU47i6z9j/i8r342J.7K', NULL, '', NULL, '2025-11-23 16:09:33', '2025-11-23 16:09:33'),
(56, 1, '80012169', 2, 1, 'Reynaldo Sandy Montolalu', '80012169', '', '$2y$10$EGep8sR.bo6TvExI1rVAFONJ54ZzDjUHBws3MvksFBPLHHQz.I4ta', NULL, '', NULL, '2025-11-23 16:09:50', '2025-11-23 16:09:50'),
(57, 1, '80032530', 2, 1, 'Reza Amaldi Ibrahim', '80032530', '', '$2y$10$8xjZSA8E6jLM6fuTAppoSeFhnL7dMDRoV6Buavxx4fxW9sT7tjwpO', NULL, '', NULL, '2025-11-23 16:10:04', '2025-11-23 16:10:04'),
(58, 1, '80025764', 1, 1, 'Rikardo Sinaga', '80025764', '', '$2y$10$X3DFhoIkL3LWZjc2W7tyI.xss1u4KZeAuXUGhD27CpgpNvYYXTA2S', NULL, '', NULL, '2025-11-23 16:10:21', '2025-11-23 16:10:21'),
(59, 1, '80025760', 1, 1, 'Rully Adrian Kandami', '80025760', '', '$2y$10$3mmm2UKGMpdZzr7y/aBGUOBO.yJLkERzhMm4/CBU.lsUGbBSudkYC', NULL, '', NULL, '2025-11-23 16:10:36', '2025-11-23 16:10:36'),
(60, 1, '80007961', 1, 1, 'S Ahmad Jumali', '80007961', '', '$2y$10$Rs2qabn1MRNnbCf5CGSE9.q/xeZjgiyT.3KGu47nLwPnm36Ib6gTO', NULL, '', NULL, '2025-11-23 16:10:58', '2025-11-23 16:10:58'),
(61, 1, '80017546', 3, 1, 'Satya Triantoro', '80017546', '', '$2y$10$6R2k/2FBPlSDPbfanQbSheKtmWRKyGL8CmFbSkZpfl756EQftTtrS', NULL, '', NULL, '2025-11-23 16:11:13', '2025-11-23 16:11:13'),
(62, 1, '80006804', 3, 1, 'Tofik Hidayat', '80006804', '', '$2y$10$7xtPb16HMAuw1L2XwDKKJej2mmJny7Zrx1WjwZ/01jgVsCvh2iOZK', NULL, '', NULL, '2025-11-23 16:11:29', '2025-11-23 16:11:29'),
(63, 1, '80024612', 1, 1, 'Ulvi Rohmad Sudarianto', '80024612', '', '$2y$10$NSl6.WPFSMwNJX7otmXTa.THfwrSoPzsutNMDeuStWahL7P/hLSBy', NULL, '', NULL, '2025-11-23 16:11:45', '2025-11-23 16:11:45'),
(64, 1, '80023777', 3, 1, 'Widi Zakaria', '80023777', '', '$2y$10$rgje9soHr9OsGTiqKI/RUejL2osx7Ej9rx6WMauv.TVPyl/U0.YBa', NULL, '', NULL, '2025-11-23 16:12:01', '2025-11-23 16:12:01'),
(65, 1, '906129', 2, 3, 'Yuyus Darussalam', '906129', '', '$2y$10$HAqzNrfoU6l2qA/ejhkUKeY5JLgNr2QrE5vx/nKCLkUocs2nL9L5a', NULL, '', NULL, '2025-11-23 16:12:50', '2025-11-23 16:12:50'),
(66, 1, 'Rohmad', 3, 1, 'Rohmad', 'Rohmad', '', '$2y$10$2sum3nfD62OUyjbYdRalKeoZg7izR8uhLtSXYja/9bICJ/.FSxpl6', NULL, '', NULL, '2025-11-23 16:13:06', '2025-11-23 16:13:06'),
(67, 1, '80032535', 3, 1, 'Tomy Aprilianus', '80032535', '', '$2y$10$dp4.89Gvh0q19EXXQmX0AOrHRnYnRKlZAYWdwIRlzDP9PA0vm7eAK', NULL, '', NULL, '2025-11-23 16:13:21', '2025-11-23 16:13:21'),
(68, 2, 'Arman', 3, 1, 'Arman', 'Arman', '', '$2y$10$eaB9vGNDSrLOnBs7pzBVhuhuXX/C8.8xDZtQMidDXqZ3jrTYUqYkm', NULL, '', NULL, '2025-11-23 16:13:32', '2025-11-23 16:13:32'),
(69, 1, 'Nugroho', 2, 1, 'Nugroho', 'Nugroho', '', '$2y$10$9cslXgsMq7WOKg/VFmul..ImYa/iM.AcfbMs99nbUBTAFt7ca0Ql.', NULL, '', NULL, '2025-11-23 16:13:47', '2025-11-23 16:13:47'),
(70, 1, '800032879', 1, 1, 'Muh Ichsan', '800032879', '', '$2y$10$4/7M1hMpUSYVCnEPb6qJheuiUSGxvJS/tiCOPdVNdOBftzoqLb7C6', NULL, '', NULL, '2025-11-23 16:14:30', '2025-11-23 16:14:30'),
(71, 1, '80031719', 1, 1, 'Hanas yudi Kurniawan', '80031719', '', '$2y$10$Enrh2IiY8sJ59CoRWsPFMe2lIgujiDT1.w0fwHBMlQID7s6lbRE1G', NULL, '', NULL, '2025-11-23 16:14:45', '2025-11-23 16:14:45'),
(72, 1, 'Rizky widodo', 2, 2, 'Rizky widodo', 'Rizky widodo', '', '$2y$10$X.AgBrF6rf6xx9j7nFvlHOBiTejivPw6Pv0n1xEFQ3awcIxHJcMzu', NULL, '', NULL, '2025-11-23 16:15:14', '2025-11-23 16:15:14');

-- --------------------------------------------------------

--
-- Table structure for table `equipment_status`
--

CREATE TABLE `equipment_status` (
  `id` int NOT NULL,
  `date` date NOT NULL,
  `equipment_no` varchar(64) NOT NULL,
  `hmu` varchar(20) NOT NULL,
  `condition` varchar(125) NOT NULL,
  `location` varchar(125) NOT NULL,
  `shift` varchar(125) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `equipment_status`
--

INSERT INTO `equipment_status` (`id`, `date`, `equipment_no`, `hmu`, `condition`, `location`, `shift`, `created_at`, `updated_at`) VALUES
(1, '2025-12-31', 'TL 730-591', '3557.8', 'Good', 'Undercut PB 4', 'N/S Crew 2', '2026-01-01 01:29:06', '2026-01-01 02:47:41'),
(2, '2025-12-31', 'Kubota 770-091\r\n', '2544.1', 'Good', 'RTA', 'N/S Crew 2', '2026-01-01 02:26:20', '2026-01-01 02:26:20'),
(3, '2025-12-31', 'TL 730-232', '5240', 'Good', 'RTA', 'N/S Crew 2', '2026-01-01 02:40:54', '2026-01-01 02:47:32'),
(4, '2025-12-31', 'Minecat 730-483', '5651', 'Good', 'RTA', 'N/S Crew 2', '2026-01-01 02:41:12', '2026-01-01 02:47:37');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` int NOT NULL,
  `start` datetime NOT NULL,
  `finish` datetime NOT NULL,
  `duration` int GENERATED ALWAYS AS (timestampdiff(SECOND,`start`,`finish`)) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `start`, `finish`) VALUES
(1, '2025-11-24 08:00:00', '2025-11-24 10:30:00');

-- --------------------------------------------------------

--
-- Table structure for table `handover`
--

CREATE TABLE `handover` (
  `id` int NOT NULL,
  `type` tinyint(1) NOT NULL,
  `no_panel` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `task_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `schedule_plan` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `location` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `urgently` tinyint(1) NOT NULL,
  `id_created` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `handover`
--

INSERT INTO `handover` (`id`, `type`, `no_panel`, `task_description`, `schedule_plan`, `location`, `urgently`, `id_created`, `created_at`, `updated_at`) VALUES
(1, 1, 'All Unit', '-Daily check Onboard Fleet &amp; Command System on Machine', 'Plan', 'DMLZ RTA', 1, 7, '2026-01-01 00:03:47', '2026-01-01 00:17:49'),
(2, 1, 'All Unit', '-Check for Harnesses\r\n-Test Function PLE Communication', 'Plan', 'DMLZ RTA', 1, 7, '2026-01-01 00:04:50', '2026-01-01 00:04:50'),
(3, 1, 'ALL Unit', 'Check for Harness Camera View cabin is ON', 'Plan', 'DMLZ RTA', 1, 7, '2026-01-01 00:05:38', '2026-01-01 00:05:38'),
(5, 1, 'All Unit', '-Check for front &amp; rear brake pressure measurement on console', 'Plan', 'DMLZ RTA', 1, 7, '2026-01-01 00:27:18', '2026-01-01 00:27:18'),
(6, 1, 'All Unit', '-Test ACP function every daily check', 'Plan', 'DMLZ RTA', 1, 7, '2026-01-01 00:27:56', '2026-01-01 00:27:56'),
(7, 1, '710914', '-Please Re-deploy MN ( Tracking Only )', 'Plan', 'LFF', 1, 7, '2026-01-01 00:28:17', '2026-01-01 00:28:59'),
(8, 1, '710662', '-Please cross check ONB command kit availability for installation\r\n-LHD already at Tera Shop', 'Plan', 'DMLZ RTA', 1, 7, '2026-01-01 00:28:53', '2026-01-01 00:28:53'),
(9, 1, '71-8103', 'o	Please Install Mobil Note Tracking Only', 'Plan', 'DMLZ', 1, 7, '2026-01-01 00:29:25', '2026-01-01 00:29:25'),
(10, 1, '710669', 'Command PM 6000 Hrs\r\nInstall RC Box and accessories\r\nCommissioning', 'Plan', 'DMLZ RTA', 1, 7, '2026-01-01 00:29:51', '2026-01-01 00:29:51'),
(11, 2, 'Panel # 33', '-CAP DB 12-13 Offline\r\n-Bridge offline', '-', 'DMLZ', 1, 7, '2026-01-01 00:34:53', '2026-01-01 00:38:34'),
(12, 2, 'Exhaust 2', 'Lowering 2 Line composite cable for Axon Grizzly panel 34. from Exhaust to HUBLP33-34', 'Waiting Permit from production', 'DMLZ', 1, 7, '2026-01-01 00:37:51', '2026-01-01 00:37:51'),
(16, 3, 'All Unit', 'Daily check MINETEC component (MN, VPC, PDPU) &amp; PLE, WAP, TPMS2Module', 'Plan', 'THS Pit Service', 1, 7, '2026-01-01 00:44:29', '2026-01-01 00:44:29'),
(17, 3, '720914', 'Please check and ReDeploy Mobile node (map location tidak sesuai).', 'Plan', 'THS Pit Service', 1, 7, '2026-01-01 00:45:39', '2026-01-01 00:45:39'),
(18, 3, 'All Unit', 'Please ensure that the trip on all units is not lost after 00:00 in the morning on the VPC screen. (information from the operator)', 'Plan', 'THS Pit Service', 1, 7, '2026-01-01 00:48:19', '2026-01-01 00:48:19'),
(19, 3, '723091, 723098, 723145,', 'Install Mobile Node Tracking', 'Plan', 'THS Pit Service', 1, 7, '2026-01-01 00:48:40', '2026-01-01 00:48:40');

-- --------------------------------------------------------

--
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `id` int NOT NULL,
  `location` varchar(25) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `locations`
--

INSERT INTO `locations` (`id`, `location`, `created_at`, `updated_at`) VALUES
(1, 'location', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(2, 'BG', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(3, 'BG 2540', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(4, 'BG 2510', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(5, 'DMLZ P#04N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(6, 'DMLZ P#04S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(7, 'DMLZ P#05N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(8, 'DMLZ P#05S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(9, 'DMLZ P#06N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(10, 'DMLZ P#06S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(11, 'DMLZ P#07N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(12, 'DMLZ P#07S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(13, 'DMLZ P#08N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(14, 'DMLZ P#08S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(15, 'DMLZ P#09N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(16, 'DMLZ P#09S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(17, 'DMLZ P#10N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(18, 'DMLZ P#10S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(19, 'DMLZ P#11N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(20, 'DMLZ P#11S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(21, 'DMLZ P#12N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(22, 'DMLZ P#12S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(23, 'DMLZ P#13N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(24, 'DMLZ P#13S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(25, 'DMLZ P#14N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(26, 'DMLZ P#14S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(27, 'DMLZ P#15N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(28, 'DMLZ P#15S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(29, 'DMLZ P#16N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(30, 'DMLZ P#16S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(31, 'DMLZ P#17N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(32, 'DMLZ P#17S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(33, 'DMLZ P#18N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(34, 'DMLZ P#18S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(35, 'DMLZ P#19N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(36, 'DMLZ P#19S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(37, 'DMLZ P#20N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(38, 'DMLZ P#20S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(39, 'DMLZ P#21N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(40, 'DMLZ P#21S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(41, 'DMLZ P#22N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(42, 'DMLZ P#22S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(43, 'DMLZ P#23N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(44, 'DMLZ P#23S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(45, 'DMLZ P#24N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(46, 'DMLZ P#24S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(47, 'DMLZ P#25N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(48, 'DMLZ P#25S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(49, 'DMLZ P#26N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(50, 'DMLZ P#26S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(51, 'DMLZ P#27N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(52, 'DMLZ P#27S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(53, 'DMLZ P#28N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(54, 'DMLZ P#28S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(55, 'DMLZ P#29N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(56, 'DMLZ P#29S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(57, 'DMLZ P#30N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(58, 'DMLZ P#30S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(59, 'DMLZ P#31N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(60, 'DMLZ P#31S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(61, 'DMLZ P#32N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(62, 'DMLZ P#32S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(63, 'DMLZ P#33N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(64, 'DMLZ P#33S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(65, 'DMLZ P#34N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(66, 'DMLZ P#34S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(67, 'DMLZ P#35N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(68, 'DMLZ P#35S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(69, 'DMLZ P#36N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(70, 'DMLZ P#36S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(71, 'DMLZ P#37N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(72, 'DMLZ P#37S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(73, 'DMLZ P#38N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(74, 'DMLZ P#38S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(75, 'DMLZ P#39N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(76, 'DMLZ P#39S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(77, 'DMLZ P#40N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(78, 'DMLZ P#40S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(79, 'DMLZ P#41N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(80, 'DMLZ P#41S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(81, 'DMLZ P#42N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(82, 'DMLZ P#42S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(83, 'DMLZ P#43N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(84, 'DMLZ P#43S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(85, 'DMLZ P#44N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(86, 'DMLZ P#44S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(87, 'DMLZ P#45N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(88, 'DMLZ P#45S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(89, 'DMLZ P#46N', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(90, 'DMLZ P#46S', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(91, 'DMLZ RTA 1', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(92, 'DMLZ RTA 2', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(93, 'LFF Shop', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(94, 'PB4 P#55', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(95, 'PB4 P#56', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(96, 'PB4 P#57', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(97, 'PB4 P#58', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(98, 'PB4 P#59', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(99, 'PB4 P#60', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(100, 'PB4 P#61', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(101, 'PB4 P#62', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(102, 'PB4 P#63', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(103, 'PB4 P#64', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(104, 'Tera Shop', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(105, 'UFF Shop', '2025-11-24 10:49:43', '2025-11-24 10:49:43'),
(129, 'DMLZ P#23', '2025-12-31 23:51:28', '2025-12-31 23:51:28');

-- --------------------------------------------------------

--
-- Table structure for table `machines`
--

CREATE TABLE `machines` (
  `id` int NOT NULL,
  `type` tinyint(1) NOT NULL,
  `sn` varchar(15) NOT NULL,
  `model` varchar(10) NOT NULL,
  `number` varchar(10) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `machines`
--

INSERT INTO `machines` (`id`, `type`, `sn`, `model`, `number`, `created_at`, `updated_at`) VALUES
(1, 0, '9EW77010', 'R1600H', '710625', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(2, 0, '9EW77011', 'R1600H', '710626', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(3, 0, '9EW78004', 'R1600H', '710627', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(4, 0, '9EW78005', 'R1600H', '710628', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(5, 0, '9EW77008', 'R1600H', '710629', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(6, 0, '9EW77009', 'R1600H', '710630', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(7, 0, '9EW00921', 'R1600H', '710631', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(8, 0, '9PP77003 ', 'R1600H', '710632', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(9, 0, '9PP77002', 'R1600H', '710633', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(10, 0, '9YZ77003', 'R1600H', '710634', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(11, 0, '9YZ77002', 'R1600H', '710635', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(12, 0, '9YZ77001', 'R1600H', '710636', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(13, 0, '9YZ77005', 'R1600H', '710637', '2025-11-24 10:50:41', '2025-12-11 15:34:57'),
(14, 0, '9YZ77006', 'R1600H', '710638', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(15, 0, '9YZ77004', 'R1600H', '710639', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(16, 0, '9YZ77011', 'R1600H', '710640', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(17, 0, '9YZ00807', 'R1600H', '710641', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(18, 0, '9YZ00808', 'R1600H', '710642', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(19, 0, '9YZ77007', 'R1600H', '710643', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(20, 0, '9YZ77008', 'R1600H', '710644', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(21, 0, '9YZ00821', 'R1600H', '710645', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(22, 0, '9YZ77009', 'R1600H', '710646', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(23, 0, '9YZ77010', 'R1600H', '710647', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(24, 0, '9YZ77012', 'R1600H', '710648', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(25, 2, '9SD77001', 'R1600H', '710649', '2025-11-24 10:50:41', '2025-12-11 15:33:03'),
(26, 0, '9SD77002', 'R1600H', '710650', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(27, 0, '9SD77003', 'R1600H', '710651', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(28, 0, '9SD00275', 'R1600H', '710652', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(29, 0, '9SD00279', 'R1600H', '710653', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(30, 0, '9SD77005', 'R1600H', '710654', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(31, 0, '9SD77004', 'R1600H', '710655', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(32, 0, '9SD77010', 'R1600H', '710656', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(33, 0, '9SD00436', 'R1600H', '710657', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(34, 0, '9SD77013', 'R1600H', '710658', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(35, 0, '9SD77008', 'R1600H', '710659', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(36, 0, '9SD00447', 'R1600H', '710660', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(37, 0, '9SD77006', 'R1600H', '710661', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(38, 0, '9SD77007', 'R1600H', '710662', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(39, 0, '9SD77011', 'R1600H', '710663', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(40, 0, '9SD77009', 'R1600H', '710664', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(41, 0, '9SD00528', 'R1600H', '710665', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(42, 0, '9SD77015', 'R1600H', '710666', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(43, 0, '9SD77012', 'R1600H', '710667', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(44, 0, '9SD00556', 'R1600H', '710668', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(45, 1, '9SD00557', 'R1600H', '710669', '2025-11-24 10:50:41', '2025-12-11 15:33:21'),
(46, 0, '9SD77014', 'R1600H', '710670', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(47, 0, '9SD00560', 'R1600H', '710671', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(48, 0, '9SD00562', 'R1600H', '710672', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(49, 0, '9SD00563', 'R1600H', '710673', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(50, 0, '9SD00564', 'R1600H', '710674', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(51, 0, '9SD00568', 'R1600H', '710675', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(52, 0, '9SD00576', 'R1600H', '710676', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(53, 0, '9SD00579', 'R1600H', '710677', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(54, 0, '9SD00577', 'R1600H', '710678', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(55, 2, '9SD00580', 'R1600H', 'R1600H', '2025-11-24 10:50:41', '2025-12-19 08:02:45'),
(56, 0, '9SD00578', 'R1600H', '710680', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(57, 1, '9SD00582', 'R1600H', '710681', '2025-11-24 10:50:41', '2025-12-11 15:33:40'),
(58, 0, '9SD00584', 'R1600H', '710682', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(59, 0, '9SD00581', 'R1600H', '710683', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(60, 0, '9SD00585', 'R1600H', '710684', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(61, 0, '9SD00586', 'R1600H', '710685', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(62, 0, '9SD00587', 'R1600H', '710686', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(63, 0, '9SD00583', 'R1600H', '710687', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(64, 0, '9SD00588', 'R1600H', '710688', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(65, 0, '9SD00807', 'R1600H', '710691', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(66, 0, '9SD00808', 'R1600H', '710692', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(67, 0, '9SD00797', 'R1600H', '710693', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(68, 0, '9SD00802', 'R1600H', '710694', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(69, 0, '9SD00796', 'R1600H', '710695', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(70, 0, '9SD00817', 'R1600H', '710696', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(71, 0, '9SD00842', 'R1600H', '710697', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(72, 0, '9SD00843', 'R1600H', '710698', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(73, 0, '9SD00853', 'R1600H', '710699', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(74, 0, '9SD00854', 'R1600H', '7106100', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(75, 0, '9SD00852', 'R1600H', '7106101', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(76, 0, '9SD00855', 'R1600H', '7106102', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(77, 0, '9SD00857', 'R1600H', '7106103', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(78, 0, '9SD00862', 'R1600H', '7106104', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(79, 0, '9SD00861', 'R1600H', '7106105', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(80, 0, 'SBR77018', 'R1700G', '710847', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(81, 0, 'SBR77005', 'R1700G', '710848', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(82, 0, 'SBR77015', 'R1700G', '710849', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(83, 0, 'SBR77006', 'R1700G', '710850', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(84, 0, 'SBR77007', 'R1700G', '710851', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(85, 0, 'SBR77008', 'R1700G', '710852', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(86, 0, 'SBR77009', 'R1700G', '710853', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(87, 0, 'SBR77020', 'R1700G', '710854', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(88, 0, 'SBR77010', 'R1700G', '710855', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(89, 0, 'SBR77013', 'R1700G', '710856', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(90, 0, 'SBR77011', 'R1700G', '710857', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(91, 0, 'SBR77014', 'R1700G', '710858', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(92, 0, 'SBR77017', 'R1700G', '710859', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(93, 0, 'SBR77031', 'R1700G', '710860', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(94, 0, 'SBR77023', 'R1700G', '710861', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(95, 0, 'SBR77021', 'R1700G', '710862', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(96, 0, 'SBR77024', 'R1700G', '710863', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(97, 0, 'SBR77022', 'R1700G', '710864', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(98, 0, 'SBR77028', 'R1700G', '710865', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(99, 0, 'SBR77026', 'R1700G', '710866', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(100, 0, 'SBR77025', 'R1700G', '710867', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(101, 0, 'SBR77039', 'R1700G', '710868', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(102, 0, 'SBR77029', 'R1700G', '710869', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(103, 0, 'SBR77030', 'R1700G', '710870', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(104, 0, 'SBR77032', 'R1700G', '710871', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(105, 0, 'SBR77036', 'R1700G', '710872', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(106, 0, 'SBR00977', 'R1700G', '710873', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(107, 0, 'SBR77037', 'R1700G', '710874', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(108, 0, 'SBR00981', 'R1700G', '710875', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(109, 0, 'SBR77027', 'R1700G', '710876', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(110, 0, 'SBR77038', 'R1700G', '710877', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(111, 0, 'SBR00999', 'R1700G', '710878', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(112, 0, 'SBR77033', 'R1700G', '710879', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(113, 0, 'SBR01049', 'R1700G', '710880', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(114, 0, 'SBR01050', 'R1700G', '710881', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(115, 0, 'SBR77035', 'R1700G', '710882', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(116, 0, 'SBR77034', 'R1700G', '710883', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(117, 0, 'XBR77001', 'R1700G', '710884', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(118, 0, 'KT477001', 'R1700K', '710885', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(119, 0, 'KT400176', 'R1700K', '710886', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(120, 0, 'KT400185', 'R1700K', '710887', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(121, 0, 'KT400186', 'R1700K', '710888', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(122, 0, 'KT400187', 'R1700K', '710889', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(123, 0, 'KT400188', 'R1700K', '710890', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(124, 0, 'KT400190', 'R1700K', '710891', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(125, 0, 'KT400212', 'R1700K', '710892', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(126, 0, 'KT400218', 'R1700K', '710893', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(127, 0, 'KT400216', 'R1700K', '710894', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(128, 0, 'KT400215', 'R1700K', '710895', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(129, 0, 'KT400220', 'R1700K', '710896', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(130, 0, 'KT400217', 'R1700K', '710897', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(131, 0, 'KT400222', 'R1700K', '710898', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(132, 0, 'KT400221', 'R1700K', '710899', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(133, 0, 'KT400219', 'R1700K', '7108100', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(134, 0, 'KT400225', 'R1700K', '7108101', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(135, 0, 'KT400226', 'R1700K', '7108102', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(136, 0, 'KT400224', 'R1700K', '7108103', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(137, 0, 'KT400223', 'R1700K', '7108104', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(138, 0, 'KT400275', 'R1700K', '7108105', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(139, 0, 'KT400277', 'R1700K', '7108106', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(140, 0, 'KT400280', 'R1700K', '7108107', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(141, 0, 'KT400284', 'R1700K', '7108108', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(142, 0, 'KT400285', 'R1700K', '7108109', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(143, 0, 'KT400287', 'R1700K', '7108110', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(144, 0, 'KT400289', 'R1700K', '7108111', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(145, 0, 'KT400293', 'R1700K', '7108112', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(146, 0, 'KT400294', 'R1700K', '7108113', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(147, 0, 'KT400295', 'R1700K', '7108114', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(148, 0, 'KT400296', 'R1700K', '7108115', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(149, 0, 'KT400303', 'R1700K', '7108116', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(150, 0, 'KT400304', 'R1700K', '7108117', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(151, 0, 'KT400305', 'R1700K', '7108118', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(152, 0, 'KT400312', 'R1700K', '7108119', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(153, 0, 'KT400313', 'R1700K', '7108120', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(154, 0, 'KT400314', 'R1700K', '7108121', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(155, 0, 'KT400316', 'R1700K', '7108122', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(156, 0, 'KT400325', 'R1700K', '7108123', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(157, 0, 'KT400326', 'R1700K', '7108124', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(158, 0, 'KT400327', 'R1700K', '7108125', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(159, 0, 'KT400328', 'R1700K', '7108126', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(160, 0, 'KT400341', 'R1700K', '7108127', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(161, 0, 'KT400342', 'R1700K', '7108128', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(162, 0, 'KT400343', 'R1700K', '7108129', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(163, 0, 'KT400409', 'R1700K', '7108130', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(164, 0, 'KT400410', 'R1700K', '7108131', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(165, 0, 'KT400411', 'R1700K', '7108132', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(166, 0, 'KT400414', 'R1700K', '7108133', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(167, 0, 'KT400415', 'R1700K', '7108134', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(168, 0, 'KT400416', 'R1700K', '7108135', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(169, 0, 'KT400417', 'R1700K', '7108136', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(170, 0, 'KT400421', 'R1700K', '7108137', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(171, 0, 'KT400422', 'R1700K', '7108138', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(172, 0, 'KT400423', 'R1700K', '7108139', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(173, 0, 'KT400424', 'R1700K', '7108140', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(174, 0, 'KT400426', 'R1700K', '7108141', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(175, 0, 'KT400427', 'R1700K', '7108142', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(176, 0, 'KT400428', 'R1700K', '7108143', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(177, 0, 'KT400429', 'R1700K', '7108144', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(178, 0, 'KT400430', 'R1700K', '7108145', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(179, 0, 'KT400431', 'R1700K', '7108146', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(180, 0, 'ZLK00150', 'R2900EUV', '710924', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(181, 0, 'ZLK00151', 'R2900EUV', '710925', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(182, 0, 'ZLK00152', 'R2900EUV', '710926', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(183, 0, 'ZLK00153', 'R2900EUV', '710927', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(184, 0, 'GLK77001', 'R2900G', '710901', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(185, 0, 'GLK77002', 'R2900G', '710902', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(186, 0, 'GLK77003', 'R2900G', '710903', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(187, 0, 'JLK77016', 'R2900G', '710904', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(188, 0, 'JLK77022', 'R2900G', '710905', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(189, 0, 'JLK77017', 'R2900G', '710906', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(190, 0, 'JLK77007', 'R2900G', '710907', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(191, 0, 'JLK77006', 'R2900G', '710908', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(192, 0, 'JLK77008', 'R2900G', '710909', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(193, 0, 'JLK77009', 'R2900G', '710910', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(194, 0, 'JLK77013', 'R2900G', '710911', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(195, 0, 'JLK77003', 'R2900G', '710912', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(196, 0, 'JLK77011', 'R2900G', '710913', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(197, 0, 'JLK77010', 'R2900G', '710914', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(198, 0, 'JLK77018', 'R2900G', '710915', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(199, 0, 'JLK77019', 'R2900G', '710916', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(200, 0, 'JLK77021', 'R2900G', '710917', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(201, 0, 'JLK77015', 'R2900G', '710918', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(202, 0, 'JLK77020', 'R2900G', '710919', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(203, 0, 'JLK77027', 'R2900G', '710920', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(204, 0, 'NLK00194', 'R2900G', '710921', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(205, 0, 'NLK00197', 'R2900G', '710922', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(206, 0, 'NLK00264', 'R2900G', '710923', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(207, 0, 'ZLK00159', 'R2900H', '710928', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(208, 0, 'ZLK00160', 'R2900H', '710929', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(209, 0, 'ZLK00161', 'R2900H', '710931', '2025-11-24 10:50:41', '2025-12-11 15:34:41'),
(210, 0, 'PLK00233', 'R2900XE', '710932', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(211, 0, 'PLK00294', 'R2900XE', '710934', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(212, 0, 'PLK00298', 'R2900XE', '710935', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(213, 0, 'PLK00', 'R2900XE', '710944', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(214, 0, 'PLK00', 'R2900XE', '710945', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(215, 0, 'ANW77005', 'AD60F', '725063', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(216, 0, 'ANW77006', 'AD60F', '725066', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(217, 0, 'ANW77008', 'AD60F', '725067', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(218, 0, 'ANW77013', 'AD60F', '725068', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(219, 0, 'ANW77003', 'AD60F', '725069', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(220, 0, 'ANW77009', 'AD60F', '725070', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(221, 0, 'ANW77011', 'AD60F', '725071', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(222, 0, 'ANW77012', 'AD60F', '725072', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(223, 0, 'ANW77014', 'AD60F', '725073', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(224, 0, 'DNW77018', 'AD60F', '725076', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(225, 0, 'DNW77008', 'AD60F', '725078', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(226, 0, 'DNW77004', 'AD60F', '725079', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(227, 0, 'DNW77002', 'AD60F', '725083', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(228, 0, 'DNW77005', 'AD60F', '725084', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(229, 0, 'DNW77010', 'AD60F', '725087', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(230, 0, 'DNW77011', 'AD60F', '725088', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(231, 0, 'DNW77006', 'AD60F', '725089', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(232, 0, 'DNW77013', 'AD60F', '725090', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(233, 0, 'DNW77009', 'AD60F', '725092', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(234, 0, 'DNW77001', 'AD60F', '725094', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(235, 0, 'DNW77003', 'AD60F', '725095', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(236, 0, 'DNW77012', 'AD60F', '725101', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(237, 0, 'DNW77007', 'AD60F', '725102', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(238, 0, 'JNW77001', 'AD60F', '725106', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(239, 0, 'JNW77003', 'AD60F', '725107', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(240, 0, 'JNW77002', 'AD60F', '725108', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(241, 0, 'JNW77006', 'AD60F', '725109', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(242, 0, 'JNW77008', 'AD60F', '725112', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(243, 0, 'JNW77007', 'AD60F', '725114', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(244, 0, 'JNW77005', 'AD60F', '725117', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(245, 0, 'JNW77010', 'AD60F', '725118', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(246, 0, 'JNW77004', 'AD60F', '725119', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(247, 0, 'JNW77011', 'AD60F', '725120', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(248, 0, 'JNW77009', 'AD60F', '725121', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(249, 0, 'DNW77019', 'AD60F', '725122', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(250, 0, 'DNW77023', 'AD60F', '725123', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(251, 0, 'DNW77020', 'AD60F', '725124', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(252, 0, 'DNW77032', 'AD60F', '725125', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(253, 0, 'DNW77025', 'AD60F', '725126', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(254, 0, 'DNW77029', 'AD60F', '725127', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(255, 0, 'DNW77028', 'AD60F', '725128', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(256, 0, 'DNW77033', 'AD60F', '725132', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(257, 0, 'DNW77030', 'AD60F', '725133', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(258, 0, 'DNW77024', 'AD60F', '725134', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(259, 0, 'DNW77031', 'AD60F', '725135', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(260, 0, 'DNW77027', 'AD60F', '725136', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(261, 0, 'DNW77014', 'AD60F', '725137', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(262, 0, 'DNW77015', 'AD60F', '725138', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(263, 0, 'DNW77021', 'AD60F', '725139', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(264, 0, 'DNW77022', 'AD60F', '725140', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(265, 0, 'DNW77017', 'AD60F', '725142', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(266, 0, 'DNW77016', 'AD60F', '725144', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(267, 0, 'DNW77026', 'AD60F', '725148', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(268, 0, '', 'R2900XE', '710937', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(269, 0, '', 'R2900XE', '710939', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(270, 0, '', 'R2900XE', '710944', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(271, 0, '', 'R2900XE', '710940', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(272, 0, '', 'R2900XE', '710943', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(273, 0, '', 'R2900G', '710923', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(274, 0, '', 'R2900XE', '710937', '2025-11-24 10:50:41', '2025-11-24 10:50:41'),
(284, 1, 'aaa', 'aaa', 'aaa', '2025-12-17 06:04:52', '2025-12-17 06:04:52'),
(286, 1, '9YZ77010', 'R1600H', '710647', '2025-12-19 06:08:09', '2025-12-19 06:08:09');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `daily_manpower`
--
ALTER TABLE `daily_manpower`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_daily` (`id_employee`),
  ADD KEY `id_employee` (`id_employee`),
  ADD KEY `date` (`date`);

--
-- Indexes for table `daily_report_haulage`
--
ALTER TABLE `daily_report_haulage`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_machine` (`id_machine`),
  ADD KEY `technician1` (`technician1`,`technician2`,`technician3`,`technician4`,`technician5`,`technician6`,`technician7`),
  ADD KEY `id_location` (`id_location`),
  ADD KEY `id_created` (`id_created`),
  ADD KEY `technician2` (`technician2`);

--
-- Indexes for table `daily_report_offboard`
--
ALTER TABLE `daily_report_offboard`
  ADD PRIMARY KEY (`id`),
  ADD KEY `technician1` (`technician1`,`technician2`,`technician3`,`technician4`,`technician5`,`technician6`,`technician7`),
  ADD KEY `id_location` (`id_location`),
  ADD KEY `id_created` (`id_created`),
  ADD KEY `technician2` (`technician2`);

--
-- Indexes for table `daily_report_onboard`
--
ALTER TABLE `daily_report_onboard`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_machine` (`id_machine`),
  ADD KEY `technician1` (`technician1`,`technician2`,`technician3`,`technician4`,`technician5`,`technician6`,`technician7`),
  ADD KEY `id_location` (`id_location`),
  ADD KEY `id_created` (`id_created`),
  ADD KEY `technician2` (`technician2`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `equipment_status`
--
ALTER TABLE `equipment_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `handover`
--
ALTER TABLE `handover`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `machines`
--
ALTER TABLE `machines`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `daily_manpower`
--
ALTER TABLE `daily_manpower`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `daily_report_haulage`
--
ALTER TABLE `daily_report_haulage`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `daily_report_offboard`
--
ALTER TABLE `daily_report_offboard`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `daily_report_onboard`
--
ALTER TABLE `daily_report_onboard`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=84;

--
-- AUTO_INCREMENT for table `equipment_status`
--
ALTER TABLE `equipment_status`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `handover`
--
ALTER TABLE `handover`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=130;

--
-- AUTO_INCREMENT for table `machines`
--
ALTER TABLE `machines`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=293;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `daily_report_onboard`
--
ALTER TABLE `daily_report_onboard`
  ADD CONSTRAINT `daily_report_onboard_ibfk_1` FOREIGN KEY (`id_location`) REFERENCES `locations` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `daily_report_onboard_ibfk_2` FOREIGN KEY (`id_created`) REFERENCES `employees` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `daily_report_onboard_ibfk_3` FOREIGN KEY (`id_machine`) REFERENCES `machines` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `daily_report_onboard_ibfk_4` FOREIGN KEY (`technician1`) REFERENCES `employees` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
