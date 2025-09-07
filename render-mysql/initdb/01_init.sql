-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.40 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.10.0.7000
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for av
CREATE DATABASE IF NOT EXISTS `freedb_avdatabase` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `freedb_avdatabase`;

-- Dumping structure for table av.user
CREATE TABLE IF NOT EXISTS `user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `last_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `email` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `phone` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `sex` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `role` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `profile_pic` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `email_verified` tinyint(1) DEFAULT '0',
  `phone_verified` tinyint(1) DEFAULT '0',
  `verification_token` varchar(255) DEFAULT NULL,
  `token_expiry` timestamp NULL DEFAULT NULL,
  `location` varchar(100) DEFAULT NULL,
  `store_url` varchar(100) DEFAULT NULL,
  `subscription_status` enum('active','inactive') DEFAULT 'inactive',
  `subscription_expiry` datetime DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `store_url` (`store_url`)
)ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;

-- Dumping structure for table av.categories
CREATE TABLE IF NOT EXISTS `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `parent_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `parent_id` (`parent_id`),
  CONSTRAINT `categories_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping structure for table av.ads
CREATE TABLE IF NOT EXISTS `ads` (
  `ad_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `category_id` int NOT NULL,
  `media_url` varchar(255) DEFAULT NULL,
  `media_type` enum('image','video') DEFAULT NULL,
  `is_featured` tinyint(1) DEFAULT '0',
  `featured_expiry` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ad_id`),
  KEY `user_id` (`user_id`),
  KEY `ads_ibfk_2` (`category_id`),
  CONSTRAINT `ads_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `ads_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- Dumping data for table av.user: ~4 rows (approximately)
INSERT INTO `user` (`user_id`, `first_name`, `last_name`, `email`, `password`, `phone`, `sex`, `role`, `profile_pic`, `created_at`, `email_verified`, `phone_verified`, `verification_token`, `token_expiry`, `location`, `store_url`, `subscription_status`, `subscription_expiry`) VALUES
	(1, NULL, NULL, 'test_user_1@mail.com', '$2a$12$h3ecDAfV5wtJDF8FpP2iguUttfHjcD3cvl25cdwubIOs5XoQn3gvq', NULL, NULL, 'vendor', NULL, '2025-04-14 14:15:03', 1, 0, NULL, NULL, NULL, NULL, 'inactive', NULL),
	(21, NULL, NULL, 'test_user_2@mail.com', '$2a$12$oy/I0OhianM3OBIW.kLqEO/bnBmHLQqBns4nx6Khwb/Jh96gC1k8W', NULL, NULL, 'vendor', NULL, NULL, 0, 0, 'dmbup56jnoca6q5jnfn6pf3t38', '2025-04-04 21:12:24', NULL, NULL, 'inactive', NULL),
	(23, 'Harmony', 'Eluwa', 'nellysoma2005@yahoo.com', '$2a$12$5qsvtHWPa2i7vG5RJAEnU.bCVb1zct/flh/eSAG8xWFOhme9bM3dm', '08068752023', NULL, 'vendor', 'testPassport.jpg', '2025-06-17 09:17:09', 0, 0, 'ausvt88necbq1qilf32ktt1end', '2025-04-15 14:52:23', 'Lugbe', NULL, 'inactive', NULL),
	(27, 'Chimezie', 'Chimezie', 'test_user_3@mail.com', '$2a$12$pdvNIZ8Atq4PxsRYVLuSM.BovGYQbCHaHGAbXIjekS46aC.rvtREu', '08068752021', NULL, 'vendor', 'testPassport.jpg', '2025-07-12 14:06:53', 0, 0, 'pe93qm8dvgee2374mkm1du0ik3', '2025-07-13 11:50:56', 'Asokoro', 'test-user-3', 'inactive', NULL);
-- Dumping data for table av.categories: ~108 rows (approximately)
INSERT INTO `categories` (`id`, `name`, `parent_id`, `created_at`) VALUES
	(1, 'Real Estate', NULL, '2025-03-05 17:54:11'),
	(2, 'Vehicles', NULL, '2025-03-05 17:54:11'),
	(3, 'Jobs', NULL, '2025-03-05 17:54:11'),
	(4, 'Electronics', NULL, '2025-03-05 17:54:11'),
	(5, 'Home and Furniture', NULL, '2025-03-05 17:54:11'),
	(6, 'Fashion and Beauty', NULL, '2025-03-05 17:54:11'),
	(7, 'Health and Fitness', NULL, '2025-03-05 17:54:11'),
	(8, 'Business and Industrial', NULL, '2025-03-05 17:54:11'),
	(9, 'Pets and Animals', NULL, '2025-03-05 17:54:11'),
	(10, 'Services', NULL, '2025-03-05 17:54:11'),
	(11, 'Education and Learning', NULL, '2025-03-05 17:54:11'),
	(12, 'Agriculture and Farming', NULL, '2025-03-05 17:54:11'),
	(13, 'Sports and Outdoor', NULL, '2025-03-05 17:54:11'),
	(14, 'Kids and Baby', NULL, '2025-03-05 17:54:11'),
	(15, 'Events', NULL, '2025-03-05 17:54:11'),
	(16, 'Romance', NULL, '2025-03-05 17:54:11'),
	(17, 'Travel and Tours', NULL, '2025-03-05 17:54:11'),
	(18, 'Logistics', NULL, '2025-03-05 17:54:11'),
	(19, 'Apartments for Rent', 1, '2025-03-05 17:54:11'),
	(20, 'House for Sale', 1, '2025-03-05 17:54:11'),
	(21, 'Shortlet', 1, '2025-03-05 17:54:11'),
	(22, 'Cars', 2, '2025-03-05 17:54:11'),
	(23, 'Motorcycles', 2, '2025-03-05 17:54:11'),
	(24, 'Trucks', 2, '2025-03-05 17:54:11'),
	(25, 'Trailers', 2, '2025-03-05 17:54:11'),
	(26, 'Buses ', 2, '2025-03-05 17:54:11'),
	(27, 'Vans', 2, '2025-03-05 17:54:11'),
	(28, 'Boats ', 2, '2025-03-05 17:54:11'),
	(29, 'Watercraft', 2, '2025-03-05 17:54:11'),
	(30, 'Auto Parts and Accessories', 2, '2025-03-05 17:54:11'),
	(31, 'Full-Time', 3, '2025-03-05 17:54:11'),
	(32, 'Part-Time', 3, '2025-03-05 17:54:11'),
	(33, 'Freelance', 3, '2025-03-05 17:54:11'),
	(34, 'Remote', 3, '2025-03-05 17:54:11'),
	(35, 'Internships', 3, '2025-03-05 17:54:11'),
	(36, 'Mobile Phones', 4, '2025-03-05 17:54:11'),
	(37, 'Laptops and Computers', 4, '2025-03-05 17:54:11'),
	(38, 'Tablets', 3, '2025-03-05 17:54:11'),
	(39, 'TV and Audio Equipment', 4, '2025-03-05 17:54:11'),
	(40, 'Cameras and Accessories', 4, '2025-03-05 17:54:11'),
	(41, 'Video Game Consoles', 4, '2025-03-05 17:54:11'),
	(42, 'Furniture', 5, '2025-03-05 17:54:11'),
	(43, 'Home Appliances', 5, '2025-03-05 17:54:11'),
	(44, 'Kitchen and Dining', 5, '2025-03-05 17:54:11'),
	(45, 'Decor and Lighting', 5, '2025-03-05 17:54:11'),
	(46, 'Bedding and Mattresses', 5, '2025-03-05 17:54:11'),
	(47, 'Men Fashion', 6, '2025-03-05 17:54:11'),
	(48, 'Women Fashion', 6, '2025-03-05 17:54:11'),
	(49, 'Shoes and Footwear', 6, '2025-03-05 17:54:11'),
	(50, 'Bedding and Mattresses', 6, '2025-03-05 17:54:11'),
	(51, 'Watches and Jewelry', 6, '2025-03-05 17:54:11'),
	(52, 'Accessories', 6, '2025-03-05 17:54:11'),
	(53, 'Skincare and Cosmetics', 6, '2025-03-05 17:54:11'),
	(54, 'Gym Equipment', 7, '2025-03-05 17:54:11'),
	(55, 'Supplements and Vitamins', 7, '2025-03-05 17:54:11'),
	(56, 'Medical Supplies', 7, '2025-03-05 17:54:11'),
	(57, 'Personal Care', 7, '2025-03-05 17:54:11'),
	(58, 'Office Equipment', 8, '2025-03-05 17:54:11'),
	(59, 'Industrial Machinery', 8, '2025-03-05 17:54:11'),
	(60, 'Retail and POS Equipment', 8, '2025-03-05 17:54:11'),
	(61, 'Business Services', 8, '2025-03-05 17:54:11'),
	(62, 'Dogs', 9, '2025-03-05 17:54:11'),
	(63, 'Cats', 9, '2025-03-05 17:54:11'),
	(64, 'Birds', 9, '2025-03-05 17:54:11'),
	(65, 'Fish and Aquariums', 9, '2025-03-05 17:54:11'),
	(66, 'Pet Food and Accessories', 9, '2025-03-05 17:54:11'),
	(67, 'Cleaning', 10, '2025-03-05 17:54:11'),
	(68, 'Printing', 10, '2025-03-05 17:54:11'),
	(69, 'Graphics Design', 10, '2025-03-05 17:54:11'),
	(70, 'IT and Web', 10, '2025-03-05 17:54:11'),
	(71, 'Plumbing', 10, '2025-03-05 17:54:11'),
	(72, 'Electrical', 10, '2025-03-05 17:54:11'),
	(73, 'Landscaping', 10, '2025-03-05 17:54:11'),
	(74, 'Pest Control', 10, '2025-03-05 17:54:11'),
	(75, 'Beauty and Spa', 10, '2025-03-05 17:54:11'),
	(76, 'Health and Fitness', 10, '2025-03-05 17:54:11'),
	(77, 'Childcare', 10, '2025-03-05 17:54:11'),
	(78, 'Elderly Care', 10, '2025-03-05 17:54:11'),
	(79, 'Accounting and Finance', 10, '2025-03-05 17:54:11'),
	(80, 'Marketing and Advertising', 10, '2025-03-05 17:54:11'),
	(81, 'Legal', 10, '2025-03-05 17:54:11'),
	(82, 'Catering', 10, '2025-03-05 17:54:11'),
	(83, 'Event Planning', 10, '2025-03-05 17:54:11'),
	(84, 'Photography', 10, '2025-03-05 17:54:11'),
	(85, 'Entertainment', 10, '2025-03-05 17:54:11'),
	(86, 'Master Class', 11, '2025-03-05 17:54:11'),
	(87, 'Workshop', 11, '2025-03-05 17:54:11'),
	(88, 'Online Courses', 11, '2025-03-05 17:54:11'),
	(89, 'Private Tutors', 11, '2025-03-05 17:54:11'),
	(90, 'Textbooks and Study Materials', 11, '2025-03-05 17:54:11'),
	(91, 'Language Learning', 11, '2025-03-05 17:54:11'),
	(92, 'Farm Machinery and Tools', 12, '2025-03-05 17:54:11'),
	(93, 'Livestock', 12, '2025-03-05 17:54:11'),
	(94, 'Animal Feeds and Supplements', 12, '2025-03-05 17:54:11'),
	(95, 'Crops and Seeds', 12, '2025-03-05 17:54:11'),
	(96, 'Sports Gear', 13, '2025-03-05 17:54:11'),
	(97, 'Sports Equipment', 13, '2025-03-05 17:54:11'),
	(98, 'Baby Gear and Furniture', 14, '2025-03-05 17:54:11'),
	(99, 'Toys and Games', 14, '2025-03-05 17:54:11'),
	(100, 'Children Clothing', 14, '2025-03-05 17:54:11'),
	(101, 'Concert', 15, '2025-03-05 17:54:11'),
	(102, 'Parties', 15, '2025-03-05 17:54:11'),
	(103, 'Church Program', 15, '2025-03-05 17:54:11'),
	(104, 'Dating', 16, '2025-03-05 17:54:11'),
	(105, 'Casual Encounters', 16, '2025-03-05 17:54:11'),
	(106, 'Fligt Booking', 17, '2025-03-05 17:54:11'),
	(107, 'Hotel Booking', 17, '2025-03-05 17:54:11'),
	(108, 'Delivery', 18, '2025-03-05 17:54:11');
	
	
-- Dumping data for table av.ads: ~1 rows (approximately)
INSERT INTO `ads` (`ad_id`, `user_id`, `title`, `description`, `category_id`, `media_url`, `media_type`, `is_featured`, `featured_expiry`, `created_at`) VALUES
	(1, 27, 'Best Key', 'Durable key best offer in the market', 5, 'key product.mp4', 'video', 0, NULL, '2025-09-06 16:52:33');


-- Dumping structure for table av.locations
CREATE TABLE IF NOT EXISTS `locations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `district` varchar(255) NOT NULL,
  `area` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `district` (`district`,`area`)
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table av.locations: ~73 rows (approximately)
INSERT INTO `locations` (`id`, `district`, `area`) VALUES
	(13, 'Apo-Dutse', 'Apo Resettlement'),
	(14, 'Apo-Dutse', 'Dutse'),
	(1, 'Asokoro', NULL),
	(2, 'Central Business District (CBD)', NULL),
	(65, 'Chika', NULL),
	(15, 'Dakibiyu', NULL),
	(48, 'Dakwo', NULL),
	(72, 'Dei-Dei', 'Building Materials Market Area'),
	(73, 'Dei-Dei', 'International Livestock Market Area'),
	(16, 'Duboyi', NULL),
	(17, 'Durumi', NULL),
	(18, 'Durumi', NULL),
	(19, 'Durumi', 'Durumi I'),
	(20, 'Durumi', 'Durumi II'),
	(21, 'Durumi', 'Durumi III'),
	(22, 'Gaduwa', NULL),
	(33, 'Galadimawa', NULL),
	(3, 'Garki', 'Garki I'),
	(4, 'Garki', 'Garki II'),
	(23, 'Gudu', NULL),
	(71, 'Gwagwa', NULL),
	(55, 'Gwagwalada', NULL),
	(34, 'Gwarinpa', '1st Avenue'),
	(35, 'Gwarinpa', '2nd Avenue'),
	(36, 'Gwarinpa', '3rd Avenue'),
	(37, 'Gwarinpa', '4th Avenue'),
	(38, 'Gwarinpa', '5th Avenue'),
	(39, 'Gwarinpa', '6th Avenue'),
	(40, 'Gwarinpa', '7th Avenue'),
	(41, 'Gwarinpa', '8th Avenue'),
	(42, 'Gwarinpa', '9th Avenue'),
	(50, 'Idu', 'Idu Industrial Area'),
	(51, 'Idu', 'Idu Residential Area'),
	(24, 'Jabi', NULL),
	(25, 'Jahi', NULL),
	(59, 'Jukwoyi', 'Jukwoyi Phase 1'),
	(60, 'Jukwoyi', 'Jukwoyi Phase 2'),
	(61, 'Jukwoyi', 'Jukwoyi Phase 3'),
	(43, 'Kabusa', NULL),
	(26, 'Kado', NULL),
	(45, 'Kafe', NULL),
	(70, 'Karimu', NULL),
	(44, 'Karmo', NULL),
	(52, 'Karsana', NULL),
	(54, 'Karu', NULL),
	(28, 'Katampe', 'Katampe Extension'),
	(27, 'Katampe', 'Katampe Main'),
	(29, 'Kaura', NULL),
	(56, 'Kubwa', 'Phase 1'),
	(57, 'Kubwa', 'Phase 2'),
	(58, 'Kubwa', 'Phase 3'),
	(66, 'Kuchigworo', NULL),
	(30, 'Kukwuaba', NULL),
	(46, 'Life Camp', NULL),
	(49, 'Lokogoma', NULL),
	(62, 'Lugbe', 'FHA Lugbe'),
	(63, 'Lugbe', 'Lugbe Across'),
	(64, 'Lugbe', 'Lugbe Berger Camp'),
	(5, 'Maitama', NULL),
	(69, 'Mpape', 'Mpape Extension'),
	(68, 'Mpape', 'Mpape Main'),
	(47, 'Nbora', NULL),
	(53, 'Nyanya', NULL),
	(67, 'Pyakassa', NULL),
	(31, 'Utako', NULL),
	(6, 'Wuse', 'Wuse Zone 1'),
	(7, 'Wuse', 'Wuse Zone 2'),
	(8, 'Wuse', 'Wuse Zone 3'),
	(9, 'Wuse', 'Wuse Zone 4'),
	(10, 'Wuse', 'Wuse Zone 5'),
	(11, 'Wuse', 'Wuse Zone 6'),
	(12, 'Wuse', 'Wuse Zone 7'),
	(32, 'Wuye', NULL);

 

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
