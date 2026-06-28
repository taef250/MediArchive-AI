-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 12 يوليو 2025 الساعة 13:09
-- إصدار الخادم: 10.4.25-MariaDB
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dataa`
--

-- --------------------------------------------------------

--
-- بنية الجدول `cdss_results`
--

CREATE TABLE `cdss_results` (
  `id` int(11) NOT NULL,
  `record_id` int(11) NOT NULL,
  `prediction` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `confidence` float DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `cdss_results`
--

INSERT INTO `cdss_results` (`id`, `record_id`, `prediction`, `confidence`, `created_at`) VALUES
(1, 4, 'Very High Risk', 1, '2025-07-11 21:46:51'),
(2, 4, 'Very High Risk', 1, '2025-07-11 21:48:00'),
(3, 4, 'Very Low Risk', 0.00482336, '2025-07-11 22:07:06'),
(4, 4, 'Very Low Risk', 0.00482336, '2025-07-12 10:02:44'),
(5, 4, 'Very Low Risk', 0.00482336, '2025-07-12 10:17:48'),
(6, 4, 'Very Low Risk', 0.00482336, '2025-07-12 10:39:10');

-- --------------------------------------------------------

--
-- بنية الجدول `chatbot_logs`
--

CREATE TABLE `chatbot_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `question` text NOT NULL,
  `answer` text NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- إرجاع أو استيراد بيانات الجدول `chatbot_logs`
--

INSERT INTO `chatbot_logs` (`id`, `user_id`, `question`, `answer`, `created_at`) VALUES
(1, 6, 'مرحبا', 'مرحبا! كيف يمكنني مساعدتك اليوم؟', '2025-07-11 01:08:30'),
(2, 6, 'اعاني من مرض في المفاصل', 'أعتذر لسماع ذلك. مشاكل المفاصل قد تكون مؤلمة وتؤثر على جودة حياتك اليومية. من فضلك، هل يمكنك تقديم مزيد من التفاصيل حول الأعراض التي تعاني منها ومنذ متى بدأت المشكلة؟', '2025-07-11 01:08:41'),
(3, 6, 'مرحبا', 'شكراً لك على رسالتك. نظام المحادثة الآلية قيد التطوير. يرجى التواصل مع طبيبك المختص للحصول على استشارة طبية.', '2025-07-11 12:05:55'),
(4, 6, 'مرحبا', 'مرحبا! كيف يمكنني مساعدتك اليوم؟', '2025-07-11 12:16:40'),
(5, 6, 'كيف حالك', 'شكراً على سؤالك. أنا بخير، شكراً. كيف يمكنني مساعدتك اليوم؟', '2025-07-11 12:36:45'),
(6, 6, 'من انت', 'أنا مساعد طبي ذكي، هنا لمساعدتك في تقديم معلومات طبية عامة، الإجابة على أسئلتك الطبية، وتقديم نصائح صحية. كيف يمكنني مساعدتك اليوم؟', '2025-07-11 12:36:52'),
(7, 6, 'من انت', 'أنا مساعد طبي ذكي، هل يوجد شيء طبي يمكنني مساعدتك فيه اليوم؟', '2025-07-11 12:54:26'),
(8, 6, 'مرحبا', 'مرحبًا! كيف يمكنني مساعدتك اليوم؟ إذا كانت لديك أي أسئلة طبية أو تحتاج إلى نصيحة صحية، فلا تتردد في طرحها.', '2025-07-12 10:09:55'),
(9, 6, 'مرحبا', 'مرحبًا! كيف يمكنني مساعدتك اليوم؟ إذا كانت لديك أي أسئلة طبية أو تحتاج إلى نصيحة صحية، فأنا هنا لمساعدتك.', '2025-07-12 10:48:46'),
(10, 6, 'مرحبا', 'مرحبًا! كيف يمكنني مساعدتك اليوم؟ إذا كانت لديك أي استفسارات طبية أو تحتاج إلى معلومات صحية، فلا تتردد في طرحها.', '2025-07-12 11:09:31');

-- --------------------------------------------------------

--
-- بنية الجدول `medical_records`
--

CREATE TABLE `medical_records` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hypertension` tinyint(1) DEFAULT NULL,
  `heart_disease` tinyint(1) DEFAULT NULL,
  `smoking_history` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bmi` float DEFAULT NULL,
  `HbA1c_level` float DEFAULT NULL,
  `blood_glucose_level` float DEFAULT NULL,
  `diabetes_prediction` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doctor_diagnosis` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `chief_complaint` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `symptoms_duration` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `temperature` decimal(4,1) DEFAULT NULL,
  `heart_rate` int(11) DEFAULT NULL,
  `blood_pressure` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `respiratory_rate` int(11) DEFAULT NULL,
  `cholesterol` decimal(6,2) DEFAULT NULL,
  `triglycerides` decimal(6,2) DEFAULT NULL,
  `weight` decimal(5,2) DEFAULT NULL,
  `height` decimal(5,2) DEFAULT NULL,
  `waist_circumference` decimal(5,2) DEFAULT NULL,
  `family_history` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `treatment_plan` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `follow_up_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `medical_records`
--

INSERT INTO `medical_records` (`id`, `patient_id`, `notes`, `hypertension`, `heart_disease`, `smoking_history`, `bmi`, `HbA1c_level`, `blood_glucose_level`, `diabetes_prediction`, `doctor_diagnosis`, `created_at`, `chief_complaint`, `symptoms_duration`, `temperature`, `heart_rate`, `blood_pressure`, `respiratory_rate`, `cholesterol`, `triglycerides`, `weight`, `height`, `waist_circumference`, `family_history`, `treatment_plan`, `follow_up_date`) VALUES
(1, 4, 'Patient showing improvement with current medication regimen. Continue with Metformin and lifestyle modifications.', 1, 1, 'Former', 28.5, 6.8, 145, 'Positive', 'Type 2 Diabetes Mellitus with good glycemic control', '2025-07-11 10:50:21', 'da', 'Less than 1 day', '0.0', 0, '14090', 0, '123.00', '123.00', '70.00', '170.00', '123.00', 'asd', 'asd', '2025-07-11'),
(2, 4, 'adsadasdasd', 0, 0, 'Never', 28.5, 6.8, 18, 'Negative', 'fdsdf', '2025-07-11 11:27:32', 'شيس', 'Less than 1 day', '0.0', 0, '', 0, '0.01', '0.01', '0.10', '0.10', '0.10', 'شي', 'يشس', '2025-07-24'),
(3, 4, 'شسؤسشؤ', 0, 0, 'Never', 28.5, 6.8, 12, 'Negative', 'سش', '2025-07-11 21:41:12', 'ؤئء', '', NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, '', 'سؤ', NULL),
(4, 4, 'شسي', 1, 0, 'Former', 28.5, 6.8, 12, 'Negative', 'يبس', '2025-07-11 21:46:06', 'شي', '1-3 days', '35.0', 80, '120', 12, '200.00', '123.00', '43.00', '213.00', '123.00', 'شس', 'شسي', '2025-07-12');

-- --------------------------------------------------------

--
-- بنية الجدول `patients`
--

CREATE TABLE `patients` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `date_of_birth` date NOT NULL,
  `gender` enum('male','female','other') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `patients`
--

INSERT INTO `patients` (`id`, `user_id`, `doctor_id`, `date_of_birth`, `gender`, `created_at`) VALUES
(4, 6, 2, '0000-00-00', 'male', '2025-07-11 00:35:43');

-- --------------------------------------------------------

--
-- Stand-in structure for view `patient_ml_data`
-- (See below for the actual view)
--
CREATE TABLE `patient_ml_data` (
`patient_id` int(11)
,`gender` enum('male','female','other')
,`age` bigint(21)
,`hypertension` tinyint(1)
,`heart_disease` tinyint(1)
,`smoking_history` varchar(50)
,`bmi` float
,`HbA1c_level` float
,`blood_glucose_level` float
,`created_at` datetime
);

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','doctor','patient') COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_approved` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `specialty` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `is_active`, `is_approved`, `created_at`, `specialty`) VALUES
(2, 'mahmoud', 'mahmoodrahal997@gmail.com', 'scrypt:32768:8:1$veBS7T4mtjXuEsdz$5334f7c26de90f6302489e54b96fc0613f51a962ac5c202faaeb730b5108caa7dcb55b125d59f18b7bcab92512f4db27b229b0a7a7a142899a2c1fac872ac5c8', 'doctor', 1, 1, '2025-07-10 21:08:10', NULL),
(3, 'Administrator', 'admin@gmail.com', 'scrypt:32768:8:1$veBS7T4mtjXuEsdz$5334f7c26de90f6302489e54b96fc0613f51a962ac5c202faaeb730b5108caa7dcb55b125d59f18b7bcab92512f4db27b229b0a7a7a142899a2c1fac872ac5c8', 'admin', 1, 1, '2025-07-10 21:25:33', NULL),
(5, 'Ali Hassan', 'ali@example.com', 'scrypt:32768:8:1$veBS7T4mtjXuEsdz$5334f7c26de90f6302489e54b96fc0613f51a962ac5c202faaeb730b5108caa7dcb55b125d59f18b7bcab92512f4db27b229b0a7a7a142899a2c1fac872ac5c8', 'patient', 1, 1, '2025-07-10 23:41:04', NULL),
(6, 'alaa', 'alaa@gmail.com', 'scrypt:32768:8:1$ONEFXaJ87k6zod6x$240419d8be5eeb628a227304b229863eb8da4bb6ce9155ec9b0ea3414a8e9a8b3c7820da5ea4017dcdddf2d55d0aadace2bfdcf5e000aad0737546c68c3908a3', 'patient', 1, 1, '2025-07-10 20:44:52', NULL),
(7, 'ssadas', 'alaaaa@gmail.com', 'scrypt:32768:8:1$678IhZJ0CgTUigKZ$3fe016b888929e4dfbafc5396ac30b5fbe96fc19206be6649b62343e00f1a90c9248f28871fe83255e66058cf7c6f18572a38558c4f113041f82b59fbc6923bc', 'admin', 1, 1, '2025-07-11 00:00:16', NULL),
(8, 'maha', 'maha@gmail.com', 'scrypt:32768:8:1$f2ysJ3S63XOEDOqK$d4f490cdd0b9f61475342cd7b49a9fcc2f4e7c94ebb46b114183de207a80742b32820e7627d330dd97a3d0a60e72e30056a880103183c0b5b08d15f834cf1336', 'doctor', 1, 0, '2025-07-12 10:05:19', NULL);

-- --------------------------------------------------------

--
-- Structure for view `patient_ml_data`
--
DROP TABLE IF EXISTS `patient_ml_data`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `patient_ml_data`  AS SELECT `p`.`id` AS `patient_id`, `p`.`gender` AS `gender`, timestampdiff(YEAR,`p`.`date_of_birth`,curdate()) AS `age`, `mr`.`hypertension` AS `hypertension`, `mr`.`heart_disease` AS `heart_disease`, `mr`.`smoking_history` AS `smoking_history`, `mr`.`bmi` AS `bmi`, `mr`.`HbA1c_level` AS `HbA1c_level`, `mr`.`blood_glucose_level` AS `blood_glucose_level`, `mr`.`created_at` AS `created_at` FROM (`patients` `p` left join `medical_records` `mr` on(`p`.`id` = `mr`.`patient_id`)) WHERE `mr`.`id` = (select `mr2`.`id` from `medical_records` `mr2` where `mr2`.`patient_id` = `p`.`id` order by `mr2`.`created_at` desc limit 1)  ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cdss_results`
--
ALTER TABLE `cdss_results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `record_id` (`record_id`);

--
-- Indexes for table `chatbot_logs`
--
ALTER TABLE `chatbot_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `medical_records`
--
ALTER TABLE `medical_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `idx_patient_ml_data` (`patient_id`,`created_at`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `doctor_id` (`doctor_id`);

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
-- AUTO_INCREMENT for table `cdss_results`
--
ALTER TABLE `cdss_results`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `chatbot_logs`
--
ALTER TABLE `chatbot_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `medical_records`
--
ALTER TABLE `medical_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- قيود الجداول المحفوظة
--

--
-- القيود للجدول `cdss_results`
--
ALTER TABLE `cdss_results`
  ADD CONSTRAINT `cdss_results_ibfk_1` FOREIGN KEY (`record_id`) REFERENCES `medical_records` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `chatbot_logs`
--
ALTER TABLE `chatbot_logs`
  ADD CONSTRAINT `chatbot_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `medical_records`
--
ALTER TABLE `medical_records`
  ADD CONSTRAINT `medical_records_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `patients`
--
ALTER TABLE `patients`
  ADD CONSTRAINT `patients_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `patients_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
