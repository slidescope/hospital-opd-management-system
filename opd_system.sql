-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Jan 02, 2026 at 01:44 PM
-- Server version: 8.0.39
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `freedb_opd_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int NOT NULL,
  `patient_id` int DEFAULT NULL,
  `doctor_id` int DEFAULT NULL,
  `appointment_date` date DEFAULT NULL,
  `appointment_time` time DEFAULT NULL,
  `status` enum('Pending','Confirmed','Completed') COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `patient_id`, `doctor_id`, `appointment_date`, `appointment_time`, `status`, `created_at`) VALUES
(1, 1, 2, '2025-12-20', '10:45:00', 'Confirmed', '2025-12-19 13:12:43'),
(2, 1, 3, '2025-12-23', '20:02:00', 'Pending', '2025-12-23 11:30:05'),
(3, 2, 5, '2025-12-25', '18:27:00', 'Pending', '2025-12-25 08:58:00'),
(4, 3, 3, '2025-12-26', '14:00:00', 'Pending', '2025-12-26 07:59:46'),
(44, 1, 7, '2025-12-23', '10:00:00', 'Confirmed', '2025-12-29 10:37:52'),
(45, 2, 7, '2025-12-23', '10:30:00', 'Confirmed', '2025-12-29 10:37:52'),
(46, 3, 7, '2025-12-24', '11:00:00', 'Confirmed', '2025-12-29 10:37:52'),
(47, 4, 7, '2025-12-24', '11:30:00', 'Confirmed', '2025-12-29 10:37:52'),
(48, 5, 8, '2025-12-23', '12:00:00', 'Confirmed', '2025-12-29 10:37:52'),
(49, 6, 8, '2025-12-23', '12:30:00', 'Confirmed', '2025-12-29 10:37:52'),
(50, 7, 8, '2025-12-24', '10:00:00', 'Confirmed', '2025-12-29 10:37:52'),
(51, 8, 8, '2025-12-24', '10:30:00', 'Confirmed', '2025-12-29 10:37:52'),
(52, 9, 9, '2025-12-23', '11:00:00', 'Confirmed', '2025-12-29 10:37:52'),
(53, 10, 9, '2025-12-23', '11:30:00', 'Confirmed', '2025-12-29 10:37:52'),
(54, 11, 9, '2025-12-24', '12:00:00', 'Confirmed', '2025-12-29 10:37:52'),
(55, 12, 9, '2025-12-25', '10:00:00', 'Confirmed', '2025-12-29 10:37:52'),
(56, 13, 10, '2025-12-23', '10:00:00', 'Confirmed', '2025-12-29 10:37:52'),
(57, 1, 10, '2025-12-24', '10:30:00', 'Confirmed', '2025-12-29 10:37:52'),
(58, 2, 10, '2025-12-25', '11:00:00', 'Confirmed', '2025-12-29 10:37:52'),
(59, 3, 10, '2025-12-25', '11:30:00', 'Confirmed', '2025-12-29 10:37:52'),
(60, 4, 11, '2025-12-23', '12:00:00', 'Confirmed', '2025-12-29 10:37:52'),
(61, 5, 11, '2025-12-24', '12:30:00', 'Confirmed', '2025-12-29 10:37:52'),
(62, 6, 11, '2025-12-25', '10:00:00', 'Confirmed', '2025-12-29 10:37:52'),
(63, 7, 11, '2025-12-25', '10:30:00', 'Confirmed', '2025-12-29 10:37:52');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `specialization` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fee` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`id`, `user_id`, `specialization`, `fee`) VALUES
(2, 3, 'Nephrology', 600.00),
(3, 5, 'Diabetes', 800.00),
(4, 7, 'Gynecologist', 500.00),
(5, 9, 'psycologist', 5000.00),
(6, 10, 'md meds', 500.00),
(7, 12, 'General Physician', 500.00),
(8, 13, 'Cardiologist', 1200.00),
(9, 14, 'Orthopedic', 900.00),
(10, 15, 'Dermatologist', 700.00),
(11, 16, 'Neurologist', 1500.00);

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `age` int DEFAULT NULL,
  `gender` enum('Male','Female','Other') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone` varchar(15) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`id`, `name`, `age`, `gender`, `phone`, `address`, `created_at`) VALUES
(1, 'Rajat Singh', 23, 'Male', '123', 'Sakavi Ragan', '2025-12-19 13:06:18'),
(2, 'U Mathur', 48, 'Female', '145', 'Sakavi Ragan, Kanpur', '2025-12-19 13:07:48'),
(3, 'xyz', 23, 'Male', '12345', 'abc', '2025-12-26 07:58:54'),
(4, 'Ramesh Kumar', 45, 'Male', '9876', 'Sector 12, Noida', '2025-12-29 10:31:23'),
(5, 'Sunita Devi', 38, 'Female', '98762', 'Indirapuram, Ghaziabad', '2025-12-29 10:31:23'),
(6, 'Amit Verma', 29, 'Male', '987654', 'Vaishali, Ghaziabad', '2025-12-29 10:31:23'),
(7, 'Pooja Sharma', 34, 'Female', '9876543', 'Raj Nagar, Ghaziabad', '2025-12-29 10:31:23'),
(8, 'Sanjay Singh', 52, 'Male', '987654', 'Crossing Republik', '2025-12-29 10:31:23'),
(9, 'Neha Gupta', 26, 'Female', '987654', 'Kaushambi, Ghaziabad', '2025-12-29 10:31:23'),
(10, 'Rahul Mishra', 41, 'Male', '98768', 'Greater Noida West', '2025-12-29 10:31:23'),
(11, 'Anita Yadav', 47, 'Female', '98765', 'Noida Extension', '2025-12-29 10:31:23'),
(12, 'Vikram Patel', 36, 'Male', '9876543', 'Sector 62, Noida', '2025-12-29 10:31:23'),
(13, 'Kavita Joshi', 31, 'Female', '987654', 'Sector 15, Noida', '2025-12-29 10:31:23');

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `id` int NOT NULL,
  `appointment_id` int DEFAULT NULL,
  `doctor_id` int DEFAULT NULL,
  `patient_id` int DEFAULT NULL,
  `symptoms` text COLLATE utf8mb4_general_ci,
  `diagnosis` text COLLATE utf8mb4_general_ci,
  `medicines` text COLLATE utf8mb4_general_ci,
  `advice` text COLLATE utf8mb4_general_ci,
  `follow_up_date` date DEFAULT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prescriptions`
--

INSERT INTO `prescriptions` (`id`, `appointment_id`, `doctor_id`, `patient_id`, `symptoms`, `diagnosis`, `medicines`, `advice`, `follow_up_date`, `file_path`, `created_at`) VALUES
(1, 2, 3, 1, 'Cough and Cold', 'Some Diagnosis', 'Cough Syrup', 'Take rest', '2025-12-23', '1766489538_pres.pdf', '2025-12-23 11:32:18'),
(2, 3, 5, 2, 'Cold, Cough', 'Take Rest, Have Food', 'Med 1, Med 2', 'take good care ', '2025-12-25', NULL, '2025-12-25 08:59:16'),
(3, 44, 7, 1, 'Fever, body ache, weakness', 'Viral Infection', 'Paracetamol 650mg – twice daily; Vitamin C – once daily', 'Take rest and drink plenty of fluids', '2025-12-30', NULL, '2025-12-29 10:41:43'),
(4, 45, 7, 2, 'Fever, body ache, weakness', 'Viral Infection', 'Paracetamol 650mg – twice daily; Vitamin C – once daily', 'Take rest and drink plenty of fluids', '2025-12-30', NULL, '2025-12-29 10:41:43'),
(5, 46, 7, 3, 'Fever, body ache, weakness', 'Viral Infection', 'Paracetamol 650mg – twice daily; Vitamin C – once daily', 'Take rest and drink plenty of fluids', '2025-12-31', NULL, '2025-12-29 10:41:43'),
(6, 47, 7, 4, 'Fever, body ache, weakness', 'Viral Infection', 'Paracetamol 650mg – twice daily; Vitamin C – once daily', 'Take rest and drink plenty of fluids', '2025-12-31', NULL, '2025-12-29 10:41:43'),
(10, 48, 8, 5, 'Chest discomfort, shortness of breath', 'Hypertension', 'Amlodipine 5mg – once daily; BP monitoring', 'Avoid salt, regular exercise', '2026-01-07', NULL, '2025-12-29 10:41:43'),
(11, 49, 8, 6, 'Chest discomfort, shortness of breath', 'Hypertension', 'Amlodipine 5mg – once daily; BP monitoring', 'Avoid salt, regular exercise', '2026-01-07', NULL, '2025-12-29 10:41:43'),
(12, 50, 8, 7, 'Chest discomfort, shortness of breath', 'Hypertension', 'Amlodipine 5mg – once daily; BP monitoring', 'Avoid salt, regular exercise', '2026-01-08', NULL, '2025-12-29 10:41:43'),
(13, 51, 8, 8, 'Chest discomfort, shortness of breath', 'Hypertension', 'Amlodipine 5mg – once daily; BP monitoring', 'Avoid salt, regular exercise', '2026-01-08', NULL, '2025-12-29 10:41:43'),
(17, 52, 9, 9, 'Knee pain, stiffness', 'Osteoarthritis', 'Calcium supplement; Pain relief gel', 'Avoid stairs, light physiotherapy', '2026-01-02', NULL, '2025-12-29 10:41:43'),
(18, 53, 9, 10, 'Knee pain, stiffness', 'Osteoarthritis', 'Calcium supplement; Pain relief gel', 'Avoid stairs, light physiotherapy', '2026-01-02', NULL, '2025-12-29 10:41:43'),
(19, 54, 9, 11, 'Knee pain, stiffness', 'Osteoarthritis', 'Calcium supplement; Pain relief gel', 'Avoid stairs, light physiotherapy', '2026-01-03', NULL, '2025-12-29 10:41:43'),
(20, 55, 9, 12, 'Knee pain, stiffness', 'Osteoarthritis', 'Calcium supplement; Pain relief gel', 'Avoid stairs, light physiotherapy', '2026-01-04', NULL, '2025-12-29 10:41:43'),
(24, 56, 10, 13, 'Skin itching, rashes', 'Allergic Dermatitis', 'Antihistamine; Topical ointment', 'Avoid allergens, keep skin dry', '2025-12-28', NULL, '2025-12-29 10:41:43'),
(25, 57, 10, 1, 'Skin itching, rashes', 'Allergic Dermatitis', 'Antihistamine; Topical ointment', 'Avoid allergens, keep skin dry', '2025-12-29', NULL, '2025-12-29 10:41:43'),
(26, 58, 10, 2, 'Skin itching, rashes', 'Allergic Dermatitis', 'Antihistamine; Topical ointment', 'Avoid allergens, keep skin dry', '2025-12-30', NULL, '2025-12-29 10:41:43'),
(27, 59, 10, 3, 'Skin itching, rashes', 'Allergic Dermatitis', 'Antihistamine; Topical ointment', 'Avoid allergens, keep skin dry', '2025-12-30', NULL, '2025-12-29 10:41:43'),
(31, 60, 11, 4, 'Headache, stress, poor sleep', 'Anxiety Disorder', 'Anti-anxiety medication; Multivitamin', 'Meditation, proper sleep routine', '2026-01-06', NULL, '2025-12-29 10:41:43'),
(32, 61, 11, 5, 'Headache, stress, poor sleep', 'Anxiety Disorder', 'Anti-anxiety medication; Multivitamin', 'Meditation, proper sleep routine', '2026-01-07', NULL, '2025-12-29 10:41:43'),
(33, 62, 11, 6, 'Headache, stress, poor sleep', 'Anxiety Disorder', 'Anti-anxiety medication; Multivitamin', 'Meditation, proper sleep routine', '2026-01-08', NULL, '2025-12-29 10:41:43'),
(34, 63, 11, 7, 'Headache, stress, poor sleep', 'Anxiety Disorder', 'Anti-anxiety medication; Multivitamin', 'Meditation, proper sleep routine', '2026-01-08', NULL, '2025-12-29 10:41:43');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role` enum('admin','doctor','receptionist') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` tinyint DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `status`, `created_at`) VALUES
(1, 'Admin', 'opdadmin@slidescope.com', '$2y$10$q1H5c.Xhz2RQQ65FhCWEXuv699FHselCYaHvAWC4QWQCnhRX9Qd9S', 'admin', 1, '2025-12-17 13:15:50'),
(3, 'Dr S Saxena', 's@test.com', '$2y$10$Jxmk6G.wVjv844cxpXXEpeR2m.HACDfslUNi2xE7YqMsZ5kO1ZDFG', 'doctor', 1, '2025-12-19 12:49:38'),
(4, 'S R Thakur', 'st@test.com', '$2y$10$8UZ5HapLQLcmfg9fAFeyteEgOOLpmBsurmmykX.tvWbwas9INZAAm', 'receptionist', 1, '2025-12-19 12:53:03'),
(5, 'Test Doc', 'testdoc@test.com', '$2y$10$s3yilgJVSZNzxGXmOs5qceIil7OcDcWN.yktEyxiM7zuceWa7RUpe', 'doctor', 1, '2025-12-23 11:26:03'),
(6, 'Test Rec', 'testrec@test.com', '$2y$10$LJ9xJ..83RqeKLjXK2Fb6.kA1x20YsDl4acUcFo9nNeLaGY2DAma.', 'receptionist', 1, '2025-12-23 11:29:30'),
(7, 'Dr Amita', 'amita@doctor.com', '$2y$10$/GbvZ/fUNUPkyGf0//UrUeqvlZH4DYAmHDv/JqmGIcOKhO6xdYH.y', 'doctor', 1, '2025-12-23 12:08:20'),
(9, 'chandan', 'chandanvaish@gmail.com', '$2y$10$75J9dP.ElIi/x8Fub1KpbO3Vd3uVD/yLUMk3Frv9sdM2VnjmIXfEi', 'doctor', 1, '2025-12-25 08:56:28'),
(10, 'Sandeep', 'sandeep@gmail.com', '$2y$10$mO00pVIuLgxXv0lRi2j8AudcyNWLeTRKnVRbsJfPX5v/whCnjkUtO', 'doctor', 1, '2025-12-26 07:55:20'),
(11, 'Babu', 'babu@test.com', '$2y$10$eLlVOMHVz0ZbHX1KCYlyVOXvriH9I4UANeHTVARpYZ8yI.e1whZI.', 'receptionist', 1, '2025-12-26 12:06:46'),
(12, 'Dr. Amit Sharma', 'amit.sharma@slidescope.com', '$2y$10$s3yilgJVSZNzxGXmOs5qceIil7OcDcWN.yktEyxiM7zuceWa7RUpe', 'doctor', 1, '2025-12-29 10:27:58'),
(13, 'Dr. Neha Verma', 'neha.verma@slidescope.com', '$2y$10$s3yilgJVSZNzxGXmOs5qceIil7OcDcWN.yktEyxiM7zuceWa7RUpe', 'doctor', 1, '2025-12-29 10:27:58'),
(14, 'Dr. Rahul Mehta', 'rahul.mehta@slidescope.com', '$2y$10$s3yilgJVSZNzxGXmOs5qceIil7OcDcWN.yktEyxiM7zuceWa7RUpe', 'doctor', 1, '2025-12-29 10:27:58'),
(15, 'Dr. Pooja Singh', 'pooja.singh@slidescope.com', '$2y$10$s3yilgJVSZNzxGXmOs5qceIil7OcDcWN.yktEyxiM7zuceWa7RUpe', 'doctor', 1, '2025-12-29 10:27:58'),
(16, 'Dr. Arjun Kapoor', 'arjun.kapoor@slidescope.com', '$2y$10$s3yilgJVSZNzxGXmOs5qceIil7OcDcWN.yktEyxiM7zuceWa7RUpe', 'doctor', 1, '2025-12-29 10:27:58');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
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
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`),
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`);

--
-- Constraints for table `doctors`
--
ALTER TABLE `doctors`
  ADD CONSTRAINT `doctors_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
