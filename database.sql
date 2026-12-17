-- House Rent, Income, Expense & Receipt Management System
-- Database Schema (MySQL)

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+06:00";

CREATE TABLE IF NOT EXISTS `admins` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `building_name` varchar(150) NOT NULL DEFAULT 'My House',
  `address` text,
  `phone` varchar(20) DEFAULT NULL,
  `currency` varchar(10) DEFAULT '৳',
  `receipt_prefix` varchar(20) DEFAULT 'MR',
  `signature_image` varchar(255) DEFAULT NULL,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `units` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `unit_code` varchar(20) NOT NULL,
  `floor` varchar(20) DEFAULT NULL,
  `monthly_rent` decimal(12,2) NOT NULL DEFAULT 0.00,
  `service_charge` decimal(12,2) NOT NULL DEFAULT 0.00,
  `electricity_charge` decimal(12,2) NOT NULL DEFAULT 0.00,
  `gas_charge` decimal(12,2) NOT NULL DEFAULT 0.00,
  `other_charge` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` enum('vacant','occupied','inactive') NOT NULL DEFAULT 'vacant',
  `notes` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unit_code` (`unit_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tenants` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `unit_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `mobile` varchar(20) NOT NULL,
  `nid` varchar(50) DEFAULT NULL,
  `reference` varchar(150) DEFAULT NULL,
  `join_date` date NOT NULL,
  `advance_deposit` decimal(12,2) NOT NULL DEFAULT 0.00,
  `status` enum('active','left') NOT NULL DEFAULT 'active',
  `notes` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `unit_id` (`unit_id`),
  CONSTRAINT `tenants_ibfk_1` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `rent_payments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `unit_id` int(11) NOT NULL,
  `tenant_id` int(11) DEFAULT NULL,
  `month` tinyint(2) NOT NULL,
  `year` smallint(4) NOT NULL,
  `rent_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `service_charge` decimal(12,2) NOT NULL DEFAULT 0.00,
  `electricity` decimal(12,2) NOT NULL DEFAULT 0.00,
  `gas` decimal(12,2) NOT NULL DEFAULT 0.00,
  `other_charge` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_due` decimal(12,2) NOT NULL DEFAULT 0.00,
  `paid_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `due_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `payment_method` enum('cash','bkash','nagad','bank','other') DEFAULT 'cash',
  `payment_date` date NOT NULL,
  `receipt_no` varchar(50) NOT NULL,
  `notes` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `receipt_no` (`receipt_no`),
  KEY `unit_id` (`unit_id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `month_year` (`month`,`year`),
  CONSTRAINT `rent_payments_ibfk_1` FOREIGN KEY (`unit_id`) REFERENCES `units` (`id`) ON DELETE CASCADE,
  CONSTRAINT `rent_payments_ibfk_2` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `other_incomes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category` varchar(100) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `income_date` date NOT NULL,
  `notes` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `income_date` (`income_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `expenses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category` varchar(100) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `expense_date` date NOT NULL,
  `notes` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `expense_date` (`expense_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `type` enum('income','expense') NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name_type` (`name`,`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Default settings
INSERT INTO `settings` (`building_name`, `address`, `phone`, `currency`, `receipt_prefix`) 
VALUES ('My Residential Building', 'Dhaka, Bangladesh', '', '৳', 'MR');

-- Default income categories
INSERT INTO `categories` (`name`, `type`) VALUES
('ছাদ ভাড়া', 'income'),
('পার্কিং', 'income'),
('পুরনো মালামাল বিক্রি', 'income'),
('জরিমানা', 'income'),
('বিবিধ আয়', 'income'),
('অন্যান্য', 'income');

-- Default expense categories
INSERT INTO `categories` (`name`, `type`) VALUES
('কেয়ারটেকার বেতন', 'expense'),
('মেরামত ও রক্ষণাবেক্ষণ', 'expense'),
('বিদ্যুৎ বিল', 'expense'),
('পানি বিল', 'expense'),
('পরিচ্ছন্নতা', 'expense'),
('রঙ', 'expense'),
('প্লাম্বিং', 'expense'),
('অন্যান্য', 'expense');

-- Sample units (optional - can be removed)
INSERT INTO `units` (`unit_code`, `floor`, `monthly_rent`, `service_charge`, `status`) VALUES
('A1', '1st Floor', 15000.00, 500.00, 'vacant'),
('A2', '1st Floor', 15000.00, 500.00, 'vacant'),
('B1', '2nd Floor', 16000.00, 500.00, 'vacant'),
('B2', '2nd Floor', 16000.00, 500.00, 'vacant'),
('C1', '3rd Floor', 17000.00, 500.00, 'vacant'),
('C2', '3rd Floor', 17000.00, 500.00, 'vacant');
