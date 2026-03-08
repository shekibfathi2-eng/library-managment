-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 08, 2026 at 10:16 AM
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
-- Database: `library`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `FullName` varchar(100) DEFAULT NULL,
  `AdminEmail` varchar(120) DEFAULT NULL,
  `UserName` varchar(100) NOT NULL,
  `Password` varchar(100) NOT NULL,
  `updationDate` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `FullName`, `AdminEmail`, `UserName`, `Password`, `updationDate`) VALUES
(1, 'AhmadShekibFathi ', 'admin@gmail.com', 'Admin', 'f9d6a1fb9dd4860c7d9942ce77487332', '2026-03-04 08:10:14');

-- --------------------------------------------------------

--
-- Table structure for table `tblauthors`
--

CREATE TABLE `tblauthors` (
  `id` int(11) NOT NULL,
  `AuthorName` varchar(159) DEFAULT NULL,
  `creationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblauthors`
--

INSERT INTO `tblauthors` (`id`, `AuthorName`, `creationDate`, `UpdationDate`) VALUES
(19, 'RAIDEN TEKK', '2026-01-04 17:28:34', NULL),
(20, 'MARC GREGOIRE', '2026-01-04 17:29:15', NULL),
(21, 'BEN GARNEY', '2026-01-04 17:29:48', NULL),
(22, 'MILAN STEVANOVIC ', '2026-01-04 17:30:49', NULL),
(23, 'VARSHA . H PATIL', '2026-01-04 17:31:18', NULL),
(24, 'GEORGE T. HEINEMAN ', '2026-01-04 17:32:13', NULL),
(25, 'KENCE ANDERSON ', '2026-01-04 17:33:46', NULL),
(26, 'JASON CRASH ', '2026-01-04 17:34:14', NULL),
(27, 'GUY HARRISON', '2026-01-04 17:35:06', NULL),
(28, 'ALFRED ADLER ', '2026-01-04 17:35:37', NULL),
(29, 'DAN SCOTT', '2026-01-04 17:35:50', NULL),
(30, 'OMAR L. HARRIS ', '2026-01-04 17:36:07', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblbooks`
--

CREATE TABLE `tblbooks` (
  `id` int(11) NOT NULL,
  `BookName` varchar(255) DEFAULT NULL,
  `CatId` int(11) DEFAULT NULL,
  `AuthorId` int(11) DEFAULT NULL,
  `ISBNNumber` varchar(25) DEFAULT NULL,
  `BookPrice` decimal(10,2) DEFAULT NULL,
  `bookImage` varchar(250) NOT NULL,
  `isIssued` int(1) DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `bookQty` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblbooks`
--

INSERT INTO `tblbooks` (`id`, `BookName`, `CatId`, `AuthorId`, `ISBNNumber`, `BookPrice`, `bookImage`, `isIssued`, `RegDate`, `UpdationDate`, `bookQty`) VALUES
(14, 'Cybersecurity For Beginners Made Ease ', 5, 19, 'BK-001', 120.00, 'd0e0e3e3c7ee1580346a6748b97a2033jpeg', NULL, '2026-01-04 17:52:40', NULL, 13),
(15, 'Professional  C++', 9, 20, 'BK-002', 80.00, '8374deec769fb735c001befa4912605ajpeg', NULL, '2026-01-04 17:54:20', NULL, 11),
(16, 'C++ High Performance ', 9, 21, 'BK-003', 49.00, 'df833879ff903fb136cb5371b8df674bjpeg', 0, '2026-01-04 17:55:53', '2026-03-04 08:11:28', 6),
(17, 'C and C++ Compiling ', 9, 22, 'BK-004', 200.00, 'fc2d9f603c74ae343f6bd13e9cd6942djpeg', 0, '2026-01-04 17:57:45', '2026-01-04 18:19:56', 23),
(18, 'Data Structures Using C++', 9, 23, 'BK-005', 250.00, '8d4dfab490aee5f3c37c76c2cd17f0ecjpeg', NULL, '2026-01-04 17:59:18', NULL, 31),
(19, 'Learning Algorithms ', 5, 24, 'BK-006', 180.00, 'ce7cad410f475d4b5e0c8af35bfcbcd2jpeg', NULL, '2026-01-04 18:01:29', NULL, 18),
(20, 'Designing Autonomous AI', 6, 25, 'BK-007', 220.00, '90b2e7aefabd8e395f6f76f41b9ecc4cjpeg', NULL, '2026-01-04 18:03:30', NULL, 31),
(21, 'Python ', 9, 26, 'BK-008', 130.00, 'de494c5ded1931d7c9cb7419f643aa3ejpeg', NULL, '2026-01-04 18:05:22', NULL, 8),
(22, 'My SQL Stored procedure ', 9, 27, 'BK-009', 300.00, '5b56884107bc08508d4e6e875c0bdb23jpeg', NULL, '2026-01-04 18:07:01', NULL, 9),
(23, 'The Science Of Mind ', 6, 28, 'BK-010', 58.00, 'c174ac3b952aa98879d09da46549c9f5jpeg', NULL, '2026-01-04 18:09:19', NULL, 14),
(24, 'Faith IN The Age OF AI', 5, 29, 'BK-011', 213.00, 'c9078775237e9b14da995a6d443c3d8cjpeg', NULL, '2026-01-04 18:11:06', NULL, 8),
(25, 'The Servant Leader\'s Manifesto', 7, 30, 'BK-012', 81.00, '0761f58e2857f7ef4d24b7fe20c3aca3jpeg', NULL, '2026-01-04 18:12:45', NULL, 15);

-- --------------------------------------------------------

--
-- Table structure for table `tblcategory`
--

CREATE TABLE `tblcategory` (
  `id` int(11) NOT NULL,
  `CategoryName` varchar(150) DEFAULT NULL,
  `Status` int(1) DEFAULT NULL,
  `CreationDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT '0000-00-00 00:00:00' ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblcategory`
--

INSERT INTO `tblcategory` (`id`, `CategoryName`, `Status`, `CreationDate`, `UpdationDate`) VALUES
(4, 'Romantic', 1, '2025-01-01 07:23:03', '2025-01-07 06:19:11'),
(5, 'Technology', 1, '2025-01-01 07:23:03', '2025-01-07 06:19:21'),
(6, 'Science', 1, '2025-01-01 07:23:03', '2025-01-07 06:19:21'),
(7, 'Management', 1, '2025-01-01 07:23:03', '2025-01-07 06:19:21'),
(8, 'General', 1, '2025-01-01 07:23:03', '2025-01-07 06:19:21'),
(9, 'Programming', 1, '2025-01-01 07:23:03', '2025-01-07 06:19:21');

-- --------------------------------------------------------

--
-- Table structure for table `tblissuedbookdetails`
--

CREATE TABLE `tblissuedbookdetails` (
  `id` int(11) NOT NULL,
  `BookId` int(11) DEFAULT NULL,
  `StudentID` varchar(150) DEFAULT NULL,
  `IssuesDate` timestamp NULL DEFAULT current_timestamp(),
  `ReturnDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `RetrunStatus` int(1) DEFAULT NULL,
  `fine` int(11) DEFAULT NULL,
  `remark` mediumtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblissuedbookdetails`
--

INSERT INTO `tblissuedbookdetails` (`id`, `BookId`, `StudentID`, `IssuesDate`, `ReturnDate`, `RetrunStatus`, `fine`, `remark`) VALUES
(9, 17, 'SID002', '2026-01-04 18:18:26', '2026-01-04 18:19:56', 1, 0, 'he took the book \r\n'),
(10, 14, 'SID003', '2026-01-04 18:24:40', NULL, NULL, NULL, 'HE TOOK THE BOOK FOR TOW WEEK '),
(11, 16, 'SID001', '2026-02-11 10:34:04', '2026-03-04 08:11:28', 1, 0, 'TEAK THE BOOK');

-- --------------------------------------------------------

--
-- Table structure for table `tblstudents`
--

CREATE TABLE `tblstudents` (
  `id` int(11) NOT NULL,
  `StudentId` varchar(100) DEFAULT NULL,
  `FullName` varchar(120) DEFAULT NULL,
  `EmailId` varchar(120) DEFAULT NULL,
  `MobileNumber` char(11) DEFAULT NULL,
  `Password` varchar(120) DEFAULT NULL,
  `Status` int(1) DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblstudents`
--

INSERT INTO `tblstudents` (`id`, `StudentId`, `FullName`, `EmailId`, `MobileNumber`, `Password`, `Status`, `RegDate`, `UpdationDate`) VALUES
(14, 'SID001', 'AhmadShekib', 'shekib@gmail.com', '0776208133', 'f9d6a1fb9dd4860c7d9942ce77487332', 1, '2026-01-04 15:17:45', NULL),
(15, 'SID002', 'Ahmad Zaki Rahimi', 'zakirahimi@gmail.com', '0773832389', 'f9d6a1fb9dd4860c7d9942ce77487332', 1, '2026-01-04 15:18:58', NULL),
(16, 'SID003', 'Ahmad Rasikh ', 'ahmadrasikh@gmail.com', '0744823223', 'f9d6a1fb9dd4860c7d9942ce77487332', 1, '2026-01-04 15:20:37', NULL),
(17, 'SID004', 'Ahmad Roshan', 'roshan@gmail.com', '0782827282', 'f9d6a1fb9dd4860c7d9942ce77487332', 1, '2026-01-04 15:22:23', NULL),
(18, 'SID005', 'Ahmad Shafi', 'ahmadshafi@gmail.com', '0734834384', 'f9d6a1fb9dd4860c7d9942ce77487332', 1, '2026-01-04 15:23:36', NULL),
(19, 'SID006', 'Ahmad Shoaib', 'shoaib@gmail.com', '0738834724', 'f9d6a1fb9dd4860c7d9942ce77487332', 1, '2026-01-04 15:24:26', NULL),
(20, 'SID007', 'Ahmadzai', 'ahmadzai@gmail.com', '0792832378', 'f9d6a1fb9dd4860c7d9942ce77487332', 1, '2026-01-04 15:25:07', NULL),
(21, 'SID008', 'Samir Fathi', 'samir@gmail.com', '0729887048', 'f9d6a1fb9dd4860c7d9942ce77487332', 1, '2026-01-04 15:26:02', NULL),
(22, 'SID009', 'Sahil Ahmadi', 'sahil@gmail.com', '0799473487', 'f9d6a1fb9dd4860c7d9942ce77487332', 1, '2026-01-04 15:28:55', NULL),
(23, 'SID010', 'Jamshed ', 'jamshed@gmail.com', '0783833238', 'cd73502828457d15655bbd7a63fb0bc8', 1, '2026-01-04 15:34:35', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblauthors`
--
ALTER TABLE `tblauthors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblbooks`
--
ALTER TABLE `tblbooks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblcategory`
--
ALTER TABLE `tblcategory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblissuedbookdetails`
--
ALTER TABLE `tblissuedbookdetails`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblstudents`
--
ALTER TABLE `tblstudents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `StudentId` (`StudentId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblauthors`
--
ALTER TABLE `tblauthors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `tblbooks`
--
ALTER TABLE `tblbooks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `tblcategory`
--
ALTER TABLE `tblcategory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tblissuedbookdetails`
--
ALTER TABLE `tblissuedbookdetails`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `tblstudents`
--
ALTER TABLE `tblstudents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
