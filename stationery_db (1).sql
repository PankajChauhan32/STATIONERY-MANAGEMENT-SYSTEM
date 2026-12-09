-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2026 at 08:52 PM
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
-- Database: `stationery_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `academic_years`
--

CREATE TABLE `academic_years` (
  `id` int(11) NOT NULL,
  `year_name` varchar(20) NOT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `academic_years`
--

INSERT INTO `academic_years` (`id`, `year_name`, `is_current`, `status`, `created_at`) VALUES
(1, '2025-2026', 0, 'Active', '2026-09-25 17:22:16'),
(2, '2026-2027', 1, 'Active', '2026-09-25 17:22:16'),
(3, '2027-2028', 0, 'Active', '2026-09-25 17:22:16');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `description` varchar(255) NOT NULL,
  `status` enum('Active','Inactive') CHARACTER SET latin1 COLLATE latin1_swedish_nopad_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `category_name`, `description`, `status`, `created_at`) VALUES
(5, 'Writing Materials', 'Pens, pencils, markers and other items used for writing and highlighting.', 'Active', '2026-09-28 06:43:30'),
(6, 'Notebooks', 'Notebooks, registers, writing pads, drawing books and different types of paper.', 'Active', '2026-09-28 06:43:54'),
(7, 'School Essentials', 'Basic stationery items commonly used by students for everyday school work.', 'Active', '2026-09-28 06:44:15'),
(8, 'Geometry & Mathematical', 'Mathematical and geometry instruments used for calculations, measurements and drawings.', 'Active', '2026-09-28 06:44:44'),
(9, 'Art & Craft', 'Colouring, painting and craft materials used for creative and artistic activities.', 'Active', '2026-09-28 06:45:01'),
(11, 'Files & Folders', 'Files, folders and document holders used to store and organize papers and documents.', 'Active', '2026-09-28 06:47:22');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `product_name` varchar(150) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `reorder_level` int(11) NOT NULL DEFAULT 5,
  `image` varchar(255) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `product_name`, `category_id`, `price`, `reorder_level`, `image`, `status`, `created_at`) VALUES
(37, 'PEN', 5, 4.00, 15, 'images/products/product_6ad1e03fec2578.76527351.jpg', 'Active', '2026-09-28 07:09:45'),
(38, 'PENCIL', 5, 5.00, 15, 'images/products/product_6ad1e048b545d2.53499428.jpg', 'Active', '2026-09-28 07:10:12'),
(39, 'BOOK', 6, 30.00, 20, 'images/products/product_6ad1e053669a27.15878037.jpg', 'Active', '2026-09-28 07:10:57'),
(40, 'BUTTON FOLDER', 6, 10.00, 5, 'images/products/product_6ad1e05d8d6285.09005964.jpg', 'Active', '2026-09-28 07:12:01'),
(41, 'COMPASS', 8, 15.00, 5, 'images/products/product_6ad1e06d3610e2.43445575.jpg', 'Active', '2026-09-28 07:12:30'),
(42, 'ERASER', 7, 3.00, 5, 'images/products/product_6ad1e0bd405ae3.54143008.jpg', 'Active', '2026-09-28 07:13:02'),
(43, 'FEVICOL', 7, 10.00, 5, 'images/products/product_6ad1e0d0da0538.20622914.jpg', 'Active', '2026-09-28 07:13:52'),
(44, 'FILE', 11, 10.00, 10, 'images/products/product_6ad1e0eda77b40.00966637.jpg', 'Active', '2026-09-28 07:14:17'),
(45, '4 LINE BOOK', 6, 20.00, 12, 'images/products/product_6ad1e0f4dd8ea1.96024983.jpg', 'Active', '2026-09-28 07:14:48'),
(46, 'GLUE STICK', 9, 10.00, 8, 'images/products/product_6ad1e0fd3a3df3.93895035.jpg', 'Active', '2026-09-28 07:15:34'),
(47, 'MATHS TOOL SET', 8, 30.00, 5, 'images/products/product_6ad1e107e297f2.30262858.jpg', 'Active', '2026-09-28 07:16:04'),
(48, 'PENCIL COLOUR', 9, 30.00, 12, 'images/products/product_6ad1e10f87de01.58413150.jpg', 'Active', '2026-09-28 07:16:44'),
(49, '1 LINE BOOK', 6, 15.00, 10, 'images/products/product_6ad1e1196942e3.80671597.jpg', 'Active', '2026-09-28 07:18:34'),
(50, 'SCALE', 8, 10.00, 10, 'images/products/product_6ad1e11fd96fa7.14694551.jpg', 'Active', '2026-09-28 07:20:21'),
(51, 'SKETCH PEN', 9, 20.00, 20, 'images/products/product_6addcecebc9030.95866987.jpg', 'Active', '2026-09-28 07:21:32'),
(52, 'SHARPNER', 7, 4.00, 10, 'images/products/product_6addcea0473034.74876598.jpg', 'Active', '2026-09-28 07:22:13'),
(53, 'cmat book', 6, 550.00, 50, 'images/products/product_6b110bb5490191.08872628.webp', 'Active', '2026-12-03 06:27:01');

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` int(11) NOT NULL,
  `invoice_no` varchar(100) NOT NULL,
  `invoice_date` date NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `total_items` int(11) NOT NULL DEFAULT 0,
  `grand_total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchases`
--

INSERT INTO `purchases` (`id`, `invoice_no`, `invoice_date`, `supplier_id`, `total_items`, `grand_total`, `created_at`) VALUES
(6, 'PB-20260929092820', '2026-09-29', 5, 2, 8.00, '2026-09-29 07:28:55'),
(7, 'PB-20260930081849', '2026-09-30', 7, 250, 3950.00, '2026-09-30 06:20:04'),
(8, 'PB-003', '2026-10-25', 6, 170, 2560.00, '2026-10-25 09:39:17'),
(9, 'PB-004', '2026-12-01', 6, 52, 767.00, '2026-12-01 07:05:04'),
(10, 'PB-005', '2026-12-03', 5, 50, 27500.00, '2026-12-03 06:27:56'),
(11, 'PB-006', '2026-12-03', 8, 100, 1000.00, '2026-12-03 06:33:03');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_items`
--

CREATE TABLE `purchase_items` (
  `id` int(11) NOT NULL,
  `purchase_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `qty` int(11) NOT NULL,
  `price` decimal(12,2) NOT NULL,
  `total` decimal(12,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_items`
--

INSERT INTO `purchase_items` (`id`, `purchase_id`, `product_id`, `product_name`, `qty`, `price`, `total`, `created_at`) VALUES
(9, 6, 37, 'PEN', 2, 4.00, 8.00, '2026-09-29 07:28:55'),
(10, 7, 52, 'SHARPNER', 50, 4.00, 200.00, '2026-09-30 06:20:04'),
(11, 7, 51, 'SKETCH PEN', 50, 20.00, 1000.00, '2026-09-30 06:20:04'),
(12, 7, 50, 'SCALE', 50, 10.00, 500.00, '2026-09-30 06:20:04'),
(13, 7, 49, '1 LINE BOOK', 50, 15.00, 750.00, '2026-09-30 06:20:04'),
(14, 7, 48, 'PENCIL COLOUR', 50, 30.00, 1500.00, '2026-09-30 06:20:04'),
(15, 8, 37, 'PEN', 10, 4.00, 40.00, '2026-10-25 09:39:17'),
(16, 8, 39, 'BOOK', 10, 30.00, 300.00, '2026-10-25 09:39:17'),
(17, 8, 40, 'BUTTON FOLDER', 10, 10.00, 100.00, '2026-10-25 09:39:17'),
(18, 8, 41, 'COMPASS', 10, 15.00, 150.00, '2026-10-25 09:39:17'),
(19, 8, 42, 'ERASER', 10, 3.00, 30.00, '2026-10-25 09:39:17'),
(20, 8, 43, 'FEVICOL', 10, 10.00, 100.00, '2026-10-25 09:39:17'),
(21, 8, 44, 'FILE', 10, 10.00, 100.00, '2026-10-25 09:39:17'),
(22, 8, 45, '4 LINE BOOK', 10, 20.00, 200.00, '2026-10-25 09:39:17'),
(23, 8, 46, 'GLUE STICK', 10, 10.00, 100.00, '2026-10-25 09:39:17'),
(24, 8, 38, 'PENCIL', 10, 5.00, 50.00, '2026-10-25 09:39:17'),
(25, 8, 47, 'MATHS TOOL SET', 10, 30.00, 300.00, '2026-10-25 09:39:17'),
(26, 8, 48, 'PENCIL COLOUR', 20, 30.00, 600.00, '2026-10-25 09:39:17'),
(27, 8, 49, '1 LINE BOOK', 10, 15.00, 150.00, '2026-10-25 09:39:17'),
(28, 8, 50, 'SCALE', 10, 10.00, 100.00, '2026-10-25 09:39:17'),
(29, 8, 51, 'SKETCH PEN', 10, 20.00, 200.00, '2026-10-25 09:39:17'),
(30, 8, 52, 'SHARPNER', 10, 4.00, 40.00, '2026-10-25 09:39:17'),
(31, 9, 52, 'SHARPNER', 13, 4.00, 52.00, '2026-12-01 07:05:04'),
(32, 9, 51, 'SKETCH PEN', 24, 20.00, 480.00, '2026-12-01 07:05:04'),
(33, 9, 49, '1 LINE BOOK', 13, 15.00, 195.00, '2026-12-01 07:05:04'),
(34, 9, 50, 'SCALE', 1, 10.00, 10.00, '2026-12-01 07:05:04'),
(35, 9, 47, 'MATHS TOOL SET', 1, 30.00, 30.00, '2026-12-01 07:05:04'),
(36, 10, 53, 'cmat book', 50, 550.00, 27500.00, '2026-12-03 06:27:56'),
(37, 11, 40, 'BUTTON FOLDER', 100, 10.00, 1000.00, '2026-12-03 06:33:03');

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `invoice_no` int(11) NOT NULL,
  `account_no` varchar(50) NOT NULL,
  `invoice_date` datetime NOT NULL DEFAULT current_timestamp(),
  `total_amount` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`invoice_no`, `account_no`, `invoice_date`, `total_amount`) VALUES
(8, '8', '2026-09-28 23:29:28', 8.00),
(9, '1', '2026-09-29 22:39:51', 59.00),
(10, '2', '2026-10-02 23:07:43', 30.00),
(11, '2', '2026-10-02 23:08:19', 40.00),
(12, '1', '2026-12-02 22:25:05', 56.00),
(13, '14', '2026-12-02 22:29:38', 102.00);

-- --------------------------------------------------------

--
-- Table structure for table `sale_items`
--

CREATE TABLE `sale_items` (
  `id` int(11) NOT NULL,
  `invoice_no` int(11) NOT NULL,
  `product_name` varchar(150) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sale_items`
--

INSERT INTO `sale_items` (`id`, `invoice_no`, `product_name`, `quantity`, `price`, `total`) VALUES
(8, 8, 'PEN', 2, 4.00, 8.00),
(9, 9, 'PENCIL COLOUR', 1, 30.00, 30.00),
(10, 9, '1 LINE BOOK', 1, 15.00, 15.00),
(11, 9, 'SCALE', 1, 10.00, 10.00),
(12, 9, 'SHARPNER', 1, 4.00, 4.00),
(13, 10, '1 LINE BOOK', 2, 15.00, 30.00),
(14, 11, 'SKETCH PEN', 2, 20.00, 40.00),
(15, 12, 'PEN', 2, 4.00, 8.00),
(16, 12, 'BOOK', 1, 30.00, 30.00),
(17, 12, 'ERASER', 1, 3.00, 3.00),
(18, 12, '1 LINE BOOK', 1, 15.00, 15.00),
(19, 13, 'PEN', 3, 4.00, 12.00),
(20, 13, 'PENCIL', 2, 5.00, 10.00),
(21, 13, 'BOOK', 2, 30.00, 60.00),
(22, 13, 'FILE', 1, 10.00, 10.00),
(23, 13, 'FEVICOL', 1, 10.00, 10.00);

-- --------------------------------------------------------

--
-- Table structure for table `stock`
--

CREATE TABLE `stock` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `opening_stock` int(11) NOT NULL DEFAULT 0,
  `current_stock` int(11) NOT NULL DEFAULT 0,
  `cost_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `reorder_level` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock`
--

INSERT INTO `stock` (`id`, `product_id`, `opening_stock`, `current_stock`, `cost_price`, `reorder_level`, `created_at`, `updated_at`) VALUES
(1, 32, 0, 1, 4.00, 0, '2026-09-19 12:29:09', '2026-09-24 11:23:26'),
(2, 29, 0, 49, 5.00, 0, '2026-09-19 12:29:09', '2026-09-24 08:46:32'),
(3, 31, 0, 13, 20.00, 0, '2026-09-19 12:29:09', '2026-09-24 08:46:32'),
(4, 28, 0, 49, 10.00, 0, '2026-09-19 12:29:09', '2026-09-24 08:46:32'),
(5, 33, 0, 4, 5.00, 0, '2026-09-22 12:11:37', '2026-09-22 12:12:36'),
(6, 35, 0, 12, 12.00, 0, '2026-09-25 16:13:46', '2026-09-25 16:13:46'),
(7, 37, 0, 5, 4.00, 0, '2026-09-29 07:28:55', '2026-12-03 06:29:38'),
(8, 52, 0, 72, 4.00, 0, '2026-09-30 06:20:04', '2026-12-01 07:05:04'),
(9, 51, 0, 82, 20.00, 0, '2026-09-30 06:20:04', '2026-12-01 07:05:04'),
(10, 50, 0, 60, 10.00, 0, '2026-09-30 06:20:04', '2026-12-01 07:05:04'),
(11, 49, 0, 69, 15.00, 0, '2026-09-30 06:20:04', '2026-12-03 06:25:05'),
(12, 48, 0, 69, 30.00, 0, '2026-09-30 06:20:04', '2026-10-25 09:39:17'),
(13, 39, 0, 7, 30.00, 0, '2026-10-25 09:39:17', '2026-12-03 06:29:38'),
(14, 40, 0, 110, 10.00, 0, '2026-10-25 09:39:17', '2026-12-03 06:33:03'),
(15, 41, 0, 10, 15.00, 0, '2026-10-25 09:39:17', '2026-10-25 09:39:17'),
(16, 42, 0, 9, 3.00, 0, '2026-10-25 09:39:17', '2026-12-03 06:25:05'),
(17, 43, 0, 9, 10.00, 0, '2026-10-25 09:39:17', '2026-12-03 06:29:38'),
(18, 44, 0, 9, 10.00, 0, '2026-10-25 09:39:17', '2026-12-03 06:29:38'),
(19, 45, 0, 10, 20.00, 0, '2026-10-25 09:39:17', '2026-10-25 09:39:17'),
(20, 46, 0, 10, 10.00, 0, '2026-10-25 09:39:17', '2026-10-25 09:39:17'),
(21, 38, 0, 8, 5.00, 0, '2026-10-25 09:39:17', '2026-12-03 06:29:38'),
(22, 47, 0, 11, 30.00, 0, '2026-10-25 09:39:17', '2026-12-01 07:05:04'),
(23, 53, 0, 50, 550.00, 0, '2026-12-03 06:27:56', '2026-12-03 06:27:56');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `student_name` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  `class` varchar(20) NOT NULL,
  `division` varchar(10) NOT NULL,
  `account_no` int(11) NOT NULL,
  `entrance` varchar(20) DEFAULT NULL,
  `balance` decimal(10,2) DEFAULT NULL,
  `credit` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `student_name`, `address`, `mobile`, `class`, `division`, `account_no`, `entrance`, `balance`, `credit`) VALUES
(1, 'RONAK  CHAUAHN', 'AMRELI', '7016854307', '6', 'A', 1, '2026-2027', 1000.00, 115.00),
(2, 'PANKAJ CHAUHAN', 'MOTA UJALA', '9687226895', '7', 'A', 2, '2026-2027', 1000.00, 70.00),
(3, 'DARSHAN ZALA', 'DHASA', '5545454545', '8', 'A', 3, '2026-2027', 1000.00, 0.00),
(4, 'ASHISH JADAV', 'AMRELI', '9265486980', '9', 'A', 4, '2026-2027', 1000.00, 0.00),
(5, 'CHAVDA CHIRAH', 'BADALPUR', '4545545454', '10', 'A', 5, '2026-2027', 1000.00, 0.00),
(6, 'HARPAL VALA', 'NAGDHRA', '1212121212', '11', 'B', 6, '2026-2027', 1000.00, 0.00),
(7, 'RAJPAL VALA', 'DOLTI', '5565554545', '12', 'A', 7, '2026-2027', 1000.00, 0.00),
(13, 'ajaniarchit', 'amreli', '7016587878', '12', 'A', 14, '2026-2027', 1000.00, 102.00);

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` int(11) NOT NULL,
  `company_name` varchar(150) NOT NULL,
  `contact_person` varchar(100) NOT NULL,
  `mobile` varchar(20) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(150) NOT NULL,
  `address` text NOT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `company_name`, `contact_person`, `mobile`, `phone`, `email`, `address`, `status`, `created_at`) VALUES
(5, 'OLD AND NEW', 'ASHISHBHAI JADAV', '5555555555', '4444444444', 'ashishjadav55@gmail.com', 'AMRELI', 'Active', '2026-09-28 07:25:44'),
(6, 'EDUCATION EMPORIUM', 'CHIRAG CHAVDA', '1111111111', '2222222222', 'chiragchavda22@gmail.com', 'AMRELI', 'Active', '2026-09-28 07:26:56'),
(8, 'shreji book store', 'vipul dhamat', '9898655656', '5465465464', 'vipuldhamat@gmail.com', 'jeshing para', 'Active', '2026-12-03 06:32:38');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(11) NOT NULL,
  `school_name` varchar(255) DEFAULT '',
  `academic_year` varchar(50) DEFAULT '2026-2027',
  `logo` varchar(255) DEFAULT NULL,
  `report_logo` varchar(255) DEFAULT NULL,
  `print_logo` tinyint(1) NOT NULL DEFAULT 1,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `school_name`, `academic_year`, `logo`, `report_logo`, `print_logo`, `updated_at`) VALUES
(1, 'CHAUHAN\'S INSTITUTE OF SCIENCE & ACADAMIC RESIDENCE', '2026-2027', 'uploads/logo/logo_20261005_080316_7ddf6515.jpeg', 'uploads/report_logo/report_logo_20261005_080128_be2c607f.jpeg', 1, '2026-10-05 06:03:16');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `mobile` varchar(15) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `otp` varchar(6) DEFAULT NULL,
  `otp_expiry` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `mobile`, `email`, `password`, `created_at`, `otp`, `otp_expiry`) VALUES
(2, 'CHAUHAN RONAK', '7016854307', 'ronakchauhan@gmail.com', '7b282304b96823a9cc8313be123b9fc9', '2026-08-13 07:22:28', NULL, NULL),
(5, 'PANKAJ CHAUHAN', '9687226895', 'pankajchauhan7709@gmail.com', '3c3ab1c3772cabdb26be3c413ba52df4', '2026-07-18 03:11:23', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `academic_years`
--
ALTER TABLE `academic_years`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `year_name` (`year_name`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `purchase_items`
--
ALTER TABLE `purchase_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`invoice_no`);

--
-- Indexes for table `sale_items`
--
ALTER TABLE `sale_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stock`
--
ALTER TABLE `stock`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_id` (`product_id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_account_no` (`account_no`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `academic_years`
--
ALTER TABLE `academic_years`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `purchase_items`
--
ALTER TABLE `purchase_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `invoice_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `sale_items`
--
ALTER TABLE `sale_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `stock`
--
ALTER TABLE `stock`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
