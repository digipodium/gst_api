-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: gst_db
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `u510366792_gst_db`
--


USE `u510366792_gst_db`;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_logs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `target` varchar(255) DEFAULT NULL,
  `meta` json DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_created_at` (`created_at`),
  CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `target`, `meta`, `created_at`) VALUES (1,2,'SPONSOR_ENQUIRY_STATUS_UPDATED','sponsor_enquiry:3','{\"status\": \"read\", \"enquiry_id\": \"3\"}','2026-10-29 11:53:08'),(2,2,'MEMBER_STATUS_CHANGE','member:7','{\"member_id\": \"7\", \"new_status\": \"active\"}','2026-10-29 12:28:58'),(3,2,'MEMBER_STATUS_CHANGE','member:7','{\"member_id\": \"7\", \"new_status\": \"inactive\"}','2026-10-29 12:29:01'),(4,2,'PAYMENT_STATUS_UPDATED','registration:12','{\"payment_status\": \"refunded\", \"registration_id\": \"12\"}','2026-10-29 12:56:11'),(5,2,'MEMBER_STATUS_CHANGE','member:7','{\"member_id\": \"7\", \"new_status\": \"active\"}','2026-10-29 13:40:11'),(6,2,'MEMBER_DELETED','member:8','{\"member_id\": \"8\"}','2026-11-02 09:24:45'),(7,2,'MEMBER_DELETED','member:7','{\"member_id\": \"7\"}','2026-11-02 09:24:48'),(8,2,'MEMBER_DELETED','member:3','{\"member_id\": \"3\"}','2026-11-02 09:24:55');
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_inquiries`
--

DROP TABLE IF EXISTS `contact_inquiries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_inquiries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subject` varchar(500) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_is_read` (`is_read`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_inquiries`
--

LOCK TABLES `contact_inquiries` WRITE;
/*!40000 ALTER TABLE `contact_inquiries` DISABLE KEYS */;
INSERT INTO `contact_inquiries` (`id`, `name`, `email`, `subject`, `message`, `is_read`, `created_at`) VALUES (1,'Mohammad Mubassir','triplem656@gmail.com','membership','some membership enquiry',1,'2026-07-16 20:07:07'),(2,'Digipodium Students','digipodiumstudents@gmail.com','membership','tell me something',1,'2026-09-08 10:22:21'),(3,'john stewart','stewart@mail.com','membership','my message',1,'2026-09-22 17:04:01');
/*!40000 ALTER TABLE `contact_inquiries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donations`
--

DROP TABLE IF EXISTS `donations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `donor_name` varchar(255) DEFAULT NULL,
  `donor_email` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `is_monthly` tinyint(1) DEFAULT '0',
  `payment_method` enum('card','paypal','check') DEFAULT 'card',
  `payment_status` enum('pending','completed','failed') DEFAULT 'pending',
  `user_id` int unsigned DEFAULT NULL,
  `donated_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `idx_donor_email` (`donor_email`),
  KEY `idx_payment_status` (`payment_status`),
  CONSTRAINT `donations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donations`
--

LOCK TABLES `donations` WRITE;
/*!40000 ALTER TABLE `donations` DISABLE KEYS */;
/*!40000 ALTER TABLE `donations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_gallery`
--

DROP TABLE IF EXISTS `event_gallery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_gallery` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `event_id` int unsigned NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `sort_order` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `event_id` (`event_id`),
  CONSTRAINT `event_gallery_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_gallery`
--

LOCK TABLES `event_gallery` WRITE;
/*!40000 ALTER TABLE `event_gallery` DISABLE KEYS */;
/*!40000 ALTER TABLE `event_gallery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_keynotes`
--

DROP TABLE IF EXISTS `event_keynotes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_keynotes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `event_id` int unsigned NOT NULL,
  `keynote` text NOT NULL,
  `sort_order` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `event_id` (`event_id`),
  CONSTRAINT `event_keynotes_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_keynotes`
--

LOCK TABLES `event_keynotes` WRITE;
/*!40000 ALTER TABLE `event_keynotes` DISABLE KEYS */;
/*!40000 ALTER TABLE `event_keynotes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_registrations`
--

DROP TABLE IF EXISTS `event_registrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_registrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `event_id` int unsigned NOT NULL,
  `user_id` int unsigned DEFAULT NULL,
  `attendee_name` varchar(255) NOT NULL,
  `attendee_email` varchar(255) NOT NULL,
  `company` varchar(255) DEFAULT NULL,
  `dietary_notes` varchar(255) DEFAULT NULL,
  `attendee_type` enum('member','guest') DEFAULT 'member',
  `guests` json DEFAULT NULL,
  `payment_method` enum('card','at_door','waived') DEFAULT 'card',
  `payment_status` enum('pending','paid','failed','refunded') DEFAULT 'pending',
  `amount_paid` decimal(10,2) DEFAULT '0.00',
  `registered_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `reminder_sent` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `idx_event_id` (`event_id`),
  KEY `idx_attendee_email` (`attendee_email`),
  CONSTRAINT `event_registrations_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE,
  CONSTRAINT `event_registrations_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_registrations`
--

LOCK TABLES `event_registrations` WRITE;
/*!40000 ALTER TABLE `event_registrations` DISABLE KEYS */;
INSERT INTO `event_registrations` (`id`, `event_id`, `user_id`, `attendee_name`, `attendee_email`, `company`, `dietary_notes`, `attendee_type`, `guests`, `payment_method`, `payment_status`, `amount_paid`, `registered_at`, `reminder_sent`) VALUES (8,9,5,'Leon Kennedy','leon@mail.com','Digipodium',NULL,'member','[\"Ada Wong\"]','at_door','paid',50.00,'2026-09-05 09:59:26',0),(9,9,5,'Leon Kennedy','leon@mail.com',NULL,NULL,'member','[]','at_door','refunded',25.00,'2026-09-22 16:55:58',0),(10,9,NULL,'Ada Wong','mtriplem656@gmail.com',NULL,NULL,'member','[\"my guest\"]','at_door','refunded',50.00,'2026-09-22 16:57:34',0),(11,10,NULL,'Ada Wong','mtriplem656@gmail.com','DP','Protien rich foods','member','[\"tbd\"]','at_door','paid',50.00,'2026-10-23 11:03:38',0),(12,10,NULL,'Ram Lal','ram@mail.com','dp',NULL,'member','[]','at_door','refunded',25.00,'2026-10-28 16:15:10',0),(13,10,5,'Leon Kennedy','leon@mail.com',NULL,NULL,'member','[]','card','pending',25.00,'2026-11-02 10:05:15',0);
/*!40000 ALTER TABLE `event_registrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(500) NOT NULL,
  `event_type` varchar(100) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `description` text,
  `detailed_summary` text,
  `speaker_name` varchar(255) DEFAULT NULL,
  `speaker_org` varchar(255) DEFAULT NULL,
  `event_date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `duration_minutes` int unsigned DEFAULT NULL,
  `rsvp_deadline` date DEFAULT NULL,
  `location_name` varchar(255) DEFAULT NULL,
  `location_address` varchar(500) DEFAULT NULL,
  `location_type` enum('online','physical','hybrid') DEFAULT 'physical',
  `location_url` varchar(500) DEFAULT NULL,
  `capacity` int DEFAULT '0' COMMENT '0 = unlimited',
  `ticket_cost` decimal(10,2) DEFAULT '0.00',
  `member_ticket_cost` decimal(10,2) DEFAULT '0.00',
  `non_member_ticket_cost` decimal(10,2) DEFAULT '0.00',
  `register_url` varchar(500) DEFAULT NULL,
  `status` enum('upcoming','past','draft','cancelled') DEFAULT 'upcoming',
  `featured` tinyint(1) DEFAULT '0',
  `color` varchar(30) DEFAULT 'teal',
  `banner_url` varchar(500) DEFAULT NULL,
  `video_url` varchar(500) DEFAULT NULL,
  `revenue` decimal(10,2) DEFAULT '0.00',
  `created_by` int unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `speaker_image_url` varchar(500) DEFAULT NULL,
  `speaker_bio` text,
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  KEY `idx_status` (`status`),
  KEY `idx_event_date` (`event_date`),
  KEY `idx_featured` (`featured`),
  FULLTEXT KEY `ft_search` (`title`,`description`,`speaker_name`,`category`),
  CONSTRAINT `events_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` (`id`, `title`, `event_type`, `category`, `description`, `detailed_summary`, `speaker_name`, `speaker_org`, `event_date`, `start_time`, `end_time`, `duration_minutes`, `rsvp_deadline`, `location_name`, `location_address`, `location_type`, `location_url`, `capacity`, `ticket_cost`, `member_ticket_cost`, `non_member_ticket_cost`, `register_url`, `status`, `featured`, `color`, `banner_url`, `video_url`, `revenue`, `created_by`, `created_at`, `updated_at`, `speaker_image_url`, `speaker_bio`) VALUES (9,'Q4 Technical Luncheon — Basin Analysis Deep Dive','Technical Luncheon',NULL,'Join us for an in-depth discussion on the latest developments in Tulsa Basin exploration. Our keynote speaker will walk through seismic interpretation techniques and basin modelling workflows used in current production projects.',NULL,'Dr. Sarah Mitchell','University of Tulsa – Geosciences Dept.','2026-10-04','00:30:00','02:00:00',90,'2026-09-29',NULL,'Tulsa Country Club, 701 N Union Ave, Tulsa, OK 74127','physical',NULL,100,0.00,25.00,35.00,NULL,'upcoming',0,'teal',NULL,'https://www.youtube.com/watch?v=dQw4w9WgXcQ',0.00,2,'2026-09-04 22:53:38','2026-09-05 10:28:21',NULL,'Dr. Mitchell is an award-winning geoscientist specializing in structural geology and basin modeling.'),(10,'Q4 Technical Luncheon — Basin Analysis Deep Dive','Technical Luncheon',NULL,'Join us for an in-depth discussion on the latest developments in Tulsa Basin exploration. Our keynote speaker will walk through seismic interpretation techniques and basin modelling workflows used in current production projects.',NULL,'Dr. Sarah Mitchell','University of Tulsa – Geosciences Dept.','2026-11-22','11:30:00','13:00:00',90,'2026-11-17','Tulsa Country Club','701 N Union Ave, Tulsa, OK 74127','physical',NULL,150,0.00,25.00,35.00,NULL,'upcoming',0,'teal',NULL,'https://www.youtube.com/watch?v=dQw4w9WgXcQ',0.00,2,'2026-10-23 11:02:56','2026-10-23 11:02:56',NULL,'Dr. Mitchell is an award-winning geoscientist specializing in structural geology and basin modeling.');
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `members` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `member_id` varchar(50) DEFAULT NULL,
  `user_id` int unsigned DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `avatar_url` varchar(500) DEFAULT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `linkedin_url` varchar(500) DEFAULT NULL,
  `company` varchar(255) DEFAULT NULL,
  `job_title` varchar(255) DEFAULT NULL,
  `experience` varchar(50) DEFAULT NULL,
  `industry` varchar(100) DEFAULT NULL,
  `motivation` text,
  `referred` tinyint(1) DEFAULT '0',
  `tier` enum('student','professional','corporate') DEFAULT 'professional',
  `status` enum('pending','active','inactive','expired') DEFAULT 'pending',
  `is_executive` tinyint(1) DEFAULT '0',
  `exec_position` varchar(100) DEFAULT NULL,
  `exec_bio` text,
  `exec_photo_url` varchar(500) DEFAULT NULL,
  `joined_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `expires_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `home_street` varchar(255) DEFAULT NULL,
  `home_city` varchar(100) DEFAULT NULL,
  `home_state` varchar(100) DEFAULT NULL,
  `home_zip` varchar(30) DEFAULT NULL,
  `privacy_policy` tinyint(1) DEFAULT '0',
  `event_announcements` tinyint(1) DEFAULT '1',
  `newsletter_opt_in` tinyint(1) DEFAULT '1',
  `directory_visible` tinyint(1) DEFAULT '1',
  `nickname` varchar(100) DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `company_street` varchar(255) DEFAULT NULL,
  `company_city` varchar(100) DEFAULT NULL,
  `company_state` varchar(100) DEFAULT NULL,
  `company_zip` varchar(30) DEFAULT NULL,
  `company_phone` varchar(30) DEFAULT NULL,
  `board_position` varchar(150) DEFAULT NULL,
  `seg_status` enum('active','associate','emeritus','student','non-member') DEFAULT 'non-member',
  `university` varchar(255) DEFAULT NULL,
  `degree` varchar(100) DEFAULT NULL,
  `major` varchar(150) DEFAULT NULL,
  `education` json DEFAULT NULL,
  `tgs_member` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `user_id` (`user_id`),
  UNIQUE KEY `member_id` (`member_id`),
  KEY `idx_status` (`status`),
  KEY `idx_tier` (`tier`),
  KEY `idx_is_executive` (`is_executive`),
  KEY `idx_email` (`email`),
  KEY `idx_expires_at` (`expires_at`),
  CONSTRAINT `members_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `members`
--

LOCK TABLES `members` WRITE;
/*!40000 ALTER TABLE `members` DISABLE KEYS */;
INSERT INTO `members` (`id`, `member_id`, `user_id`, `email`, `avatar_url`, `first_name`, `last_name`, `phone`, `linkedin_url`, `company`, `job_title`, `experience`, `industry`, `motivation`, `referred`, `tier`, `status`, `is_executive`, `exec_position`, `exec_bio`, `exec_photo_url`, `joined_at`, `expires_at`, `updated_at`, `home_street`, `home_city`, `home_state`, `home_zip`, `privacy_policy`, `event_announcements`, `newsletter_opt_in`, `directory_visible`, `nickname`, `company_name`, `company_street`, `company_city`, `company_state`, `company_zip`, `company_phone`, `board_position`, `seg_status`, `university`, `degree`, `major`, `education`, `tgs_member`) VALUES (2,'51002442',3,'triplem656@gmail.com','http://localhost:5000/uploads/avatars/avatar-3-1783272513537.jpg','Mohammad','Mubassir',NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,'professional','active',0,NULL,NULL,NULL,'2026-06-30 20:16:17','2027-06-30 20:16:17','2026-10-30 13:27:11',NULL,NULL,NULL,NULL,0,1,1,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'non-member',NULL,NULL,NULL,NULL,0),(4,'51004134',5,'leon@mail.com',NULL,'Leon','Kennedy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,'professional','active',1,NULL,NULL,NULL,'2026-07-04 11:58:43','2027-07-04 11:58:43','2026-10-30 13:27:11',NULL,NULL,NULL,NULL,0,1,1,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'non-member',NULL,NULL,NULL,NULL,0),(5,'51005743',6,'albert@mail.com',NULL,'Albert','Wesker',NULL,NULL,'Digipodium','Geophysist','2-5 years','Geothermal Energy','some details here',0,'professional','active',0,NULL,NULL,NULL,'2026-07-04 21:39:04','2027-10-21 20:04:06','2026-10-30 13:27:11',NULL,NULL,NULL,NULL,0,1,1,1,NULL,'Digipodium',NULL,NULL,NULL,NULL,NULL,NULL,'non-member',NULL,NULL,NULL,NULL,0),(6,'51006258',2,'admin@gst.com',NULL,'Admin','User',NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,'professional','active',0,NULL,NULL,NULL,'2026-07-05 22:51:35','2028-07-05 22:51:35','2026-10-30 13:27:11',NULL,NULL,NULL,NULL,0,1,1,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'non-member',NULL,NULL,NULL,NULL,0),(9,'51307957',9,'slroche314@gmail.com',NULL,'Steven','Roche','918 606-7236',NULL,'Geophysical Consultant','Geophysicist',NULL,NULL,NULL,0,'professional','active',1,NULL,NULL,NULL,'2019-08-16 00:00:00','2027-08-01 23:59:59','2026-10-31 17:48:20','1762 newman place','carson city','NV','89703',1,1,1,1,'Steve','Geophysical Consultant','1762 newman place','Carson City','NV','89703','918 606-7236','Director of Wandering and Wondering','active','Colorado School of Mines','Ph.D.','Geophysics','[{\"year\": \"1997\", \"major\": \"Geophysics\", \"degree\": \"Ph.D.\", \"university\": \"Colorado School of Mines\"}, {\"year\": \"1978\", \"major\": \"Geophysics\", \"degree\": \"Bachelors\", \"university\": \"University of California Riverside\"}]',0),(10,'51307693',10,'snb928@gmail.com',NULL,'Shannon','Jeffries','918-939-9377',NULL,'Jeffries Geophysical Consulting, LLC','Owner',NULL,NULL,NULL,0,'professional','active',1,NULL,NULL,NULL,'2026-08-31 00:00:00','2027-08-01 23:59:59','2026-10-31 17:48:20','10857 251st St','Beggs','Ok','74421',1,1,1,1,NULL,'Jeffries Geophysical Consulting, LLC','10857 251st ST','Beggs','OK','74421','9189399377','Webmaster','active','Oklahoma State University','Masters','Geology','[{\"year\": \"2011\", \"major\": \"Geology\", \"degree\": \"Masters\", \"university\": \"Oklahoma State University\"}, {\"year\": \"\", \"major\": \"Geology\", \"degree\": \"Bachelors\", \"university\": \"Missouri State University\"}]',0),(11,'51307744',11,'dklepacki@coterra.com',NULL,'Doug','Klepacki',NULL,NULL,'Coterra Energy',NULL,NULL,NULL,NULL,0,'corporate','expired',0,NULL,NULL,NULL,'2019-09-01 00:00:00','2020-08-01 23:59:59','2026-10-31 17:48:20','202 S. Cheyenne AveSte. 1500','Tulsa','Oklahoma','74104',0,0,0,1,NULL,'Coterra Energy',NULL,NULL,NULL,NULL,NULL,NULL,'non-member',NULL,NULL,NULL,NULL,0),(12,'51307949',12,'kw61fordpu@gmail.com',NULL,'Kenton','West','9185131785',NULL,'retired','Retired',NULL,NULL,NULL,0,'professional','active',0,NULL,NULL,NULL,'2019-09-09 00:00:00','2027-08-01 23:59:59','2026-10-31 17:48:20','2532 Williamsburg St.','Bartlesville','OK','74006',1,1,1,1,'Kent','retired','2532 Williamsburg St.','Bartlesville','OK','74006','918-513-1785',NULL,'active','fort hays state','Bachelors','geology','[{\"year\": \"1976\", \"major\": \"geology\", \"degree\": \"Bachelors\", \"university\": \"fort hays state\"}, {\"year\": \"1979\", \"major\": \"geophysics\", \"degree\": \"Masters\", \"university\": \"New Mexico Institute of Mining and Technology\"}]',0),(13,'51307914',13,'keithwillsonreb@gmail.com',NULL,'Keith','Willson','9182891926',NULL,'None','na',NULL,NULL,NULL,0,'professional','active',1,NULL,NULL,NULL,'2019-09-12 00:00:00','2090-01-01 23:59:59','2026-10-31 17:48:20','8916 S Kingston Ave','Tulsa','Oklahoma','74137',1,1,1,1,'Keith','None','ns','n','na','ns','na','Advisor','active','Stanford University','Masters','Geophysics','[{\"year\": \"1978\", \"major\": \"Geophysics\", \"degree\": \"Masters\", \"university\": \"Stanford University\"}, {\"year\": \"1978\", \"major\": \"Physics\", \"degree\": \"Bachelors\", \"university\": \"Stanford University\"}]',0),(14,'51307871',14,'seskew2007@sbcglobal.net',NULL,'Sherwin','Eskew',NULL,NULL,'WPX Energy',NULL,NULL,NULL,NULL,0,'professional','expired',0,NULL,NULL,NULL,'2019-10-10 00:00:00','2018-06-30 23:59:59','2026-10-31 17:48:20','6490 Lindsay Drive','Sapulpa','OK','74066',0,0,0,1,NULL,'WPX Energy','One Williams CenterrnP.O. Box 74172  MD 35','Tulsa','OK','74101-3102','918-576-8941',NULL,'non-member',NULL,NULL,NULL,NULL,0),(15,'51307887',15,'phil@plxinc.us',NULL,'Phil','Lakin','918-704-0555',NULL,'PLX, Inc','President',NULL,NULL,NULL,0,'professional','active',0,NULL,NULL,NULL,'2021-09-13 00:00:00','2027-08-01 23:59:59','2026-10-31 17:48:20','12445 S. 75th E. Ave.','Bixby','Oklahoma','74008',1,1,1,1,'Phil','PLX, Inc','12445 S. 75th E. Ave.','Bixby','Ok','74008','9187040555',NULL,'emeritus','Texas Western','Bachelors','Physics','[{\"year\": \"1966\", \"major\": \"Physics\", \"degree\": \"Bachelors\", \"university\": \"Texas Western\"}]',1),(16,'51307694',16,'wmcmanthey@gmail.com',NULL,'William','Manthey','(405) 205-5290',NULL,'AURORA ENERGY & TECHNOLOGY, LLC','Geophysicist/Geologist',NULL,NULL,NULL,0,'professional','active',1,NULL,NULL,NULL,'2020-01-08 00:00:00','2027-08-01 23:59:59','2026-10-31 17:48:20','8200 NW 82nd Street','Oklahoma City','OK','73132',1,1,1,1,'Bill','AURORA ENERGY & TECHNOLOGY, LLC','8200 NW 82nd Street','Oklahoma City','OK','73132','(405) 205-5290','Geophysicist/Geologist','active','Michigan Technological University','Bachelors','Geophysics','[{\"year\": \"1975\", \"major\": \"Geophysics\", \"degree\": \"Bachelors\", \"university\": \"Michigan Technological University\"}]',0),(17,'53308882',17,'garyhoov@sbcglobal.net',NULL,'Gary','Hoover','918 397 0881',NULL,'Dawson Geopysical Company','Director',NULL,NULL,NULL,0,'professional','active',0,NULL,NULL,NULL,'2020-01-07 00:00:00',NULL,'2026-10-31 17:48:21','2919 Ridge Court','Bartlesville','Oklahoma','74006',1,1,1,1,NULL,'Dawson Geopysical Company','508 West Wall, Suite 800','Midland','Texas','79701','4326843000',NULL,'emeritus','University of Nebraska, Lincoln','Bachelors','Physics & Math','[{\"year\": \"1961\", \"major\": \"Physics & Math\", \"degree\": \"Bachelors\", \"university\": \"University of Nebraska, Lincoln\"}, {\"year\": \"1968\", \"major\": \"Physics\", \"degree\": \"Ph.D.\", \"university\": \"Kansas State University, Manhattan\"}]',0),(18,'53351038',18,'bfisher@lithochim.com',NULL,'Berton','Fisher','9185272332',NULL,'Lithochimeia, LLC','Managing Principal',NULL,NULL,NULL,0,'professional','active',0,NULL,NULL,NULL,'2024-10-24 00:00:00','2027-08-01 23:59:59','2026-10-31 17:48:21','3622 South Yorktown Avenue','Tulsa','OK','74105',1,1,0,1,'Bert','Lithochimeia, LLC','3622 S. Yorktown Ave','Tulsa','US','74105','9185272332',NULL,'non-member','Yale University','Bachelors','Geology & Geophysics','[{\"year\": \"1973\", \"major\": \"Geology & Geophysics\", \"degree\": \"Bachelors\", \"university\": \"Yale University\"}, {\"year\": \"1976\", \"major\": \"Earth Sciences\", \"degree\": \"Masters\", \"university\": \"Case Western Reserve University\"}, {\"year\": \"1979\", \"major\": \"Earth Sciences\", \"degree\": \"Ph.D.\", \"university\": \"Case Western Reserve University\"}]',1),(19,'51307884',19,'tlcampb@yahoo.com',NULL,'Tammy','Campbell','9182098045',NULL,'Crescent Energy/Vital Energy','Geoscience Manager',NULL,NULL,NULL,0,'professional','active',0,NULL,NULL,NULL,'2021-09-13 00:00:00','2027-08-01 23:59:59','2026-10-31 17:48:21','10842 S 94TH EAST AVE','TULSA','Co','74133',1,1,1,1,NULL,'Crescent Energy/Vital Energy','521 E 2nd St. Suite 900','Tulsa','OK','74120','918-858-5072',NULL,'active','Colorado School of Mines','Bachelors','Geophysical Engineering','[{\"year\": \"1998\", \"major\": \"Geophysical Engineering\", \"degree\": \"Bachelors\", \"university\": \"Colorado School of Mines\"}, {\"year\": \"2024\", \"major\": \"Energy Business\", \"degree\": \"Masters\", \"university\": \"University of Tulsa\"}]',1),(20,'51307923',20,'dennis.langlois@tgs.com',NULL,'Dennis','Langlois','17137036830',NULL,'TGS','Project Development and Sales',NULL,NULL,NULL,0,'corporate','expired',1,NULL,NULL,NULL,'2022-08-25 00:00:00','2023-08-01 23:59:59','2026-10-31 17:48:21','10451 Clay Road','Houston','TX','77041',1,1,1,1,NULL,'TGS','10451 Clay Road','Houston','TX','77041','17137036830','Project Development and Sales','active','URL','Bachelors','Everyday living','[{\"year\": \"1979\", \"major\": \"Everyday living\", \"degree\": \"Bachelors\", \"university\": \"URL\"}]',1),(21,'61761524',21,'shantanugst7@gmail.com',NULL,'Shantanu','Singh','8327589238',NULL,'CatSeis Consulting LLC','Geophysical consultant',NULL,NULL,NULL,0,'professional','active',1,NULL,NULL,NULL,'2026-08-31 00:00:00','2027-08-01 23:59:59','2026-10-31 17:48:21','12010 S Pittsburg Ave','Tulsa','OK','74137',1,1,1,1,NULL,'CatSeis Consulting LLC','12010 S Pittsburg Ave','Tulsa','OK','74137','8327589238','Treasurer','active','Texas A&M University, College Station','Masters','Geophysics','[{\"year\": \"2005\", \"major\": \"Geophysics\", \"degree\": \"Masters\", \"university\": \"Texas A&M University, College Station\"}]',1),(22,'69274216',22,'fredduffy@att.net',NULL,'Fred','Duffy','5124228827',NULL,'retired','blank',NULL,NULL,NULL,0,'professional','active',0,NULL,NULL,NULL,'2023-10-14 00:00:00','2027-08-01 23:59:59','2026-10-31 17:48:21','411 N 84th Place','Broken Arrow','Oklahoma','74014',1,1,1,1,'Fred','retired','blank','blank','blank','blank','blank',NULL,'non-member','CUNY','Bachelors','Geology','[{\"year\": \"1975\", \"major\": \"Geology\", \"degree\": \"Bachelors\", \"university\": \"CUNY\"}, {\"year\": \"1977\", \"major\": \"Geology\", \"degree\": \"Masters\", \"university\": \"Ball State University\"}]',1),(23,'70473976',23,'mcleod1999@gmail.com',NULL,'John','McLeod','9189260258',NULL,'Source Rocks International','Founder',NULL,NULL,NULL,0,'professional','active',1,NULL,NULL,NULL,'2023-11-09 00:00:00','2027-08-01 23:59:59','2026-10-31 17:48:21','7928 South Quebec Avenue','TULSA','OK','74136',1,1,1,1,NULL,'Source Rocks International','321 South Boston Avenue, Suite 201','Tulsa','OK','74103','9189260258','Self','non-member','Northern Illinois University','Masters','Geology','[{\"year\": \"1979\", \"major\": \"Geology\", \"degree\": \"Masters\", \"university\": \"Northern Illinois University\"}]',1),(24,'73498655',24,'magnolia.mclaughlin@okstate.edu',NULL,'Magnolia','McLaughlin','4046155004',NULL,'Oklahoma State University','Graduate Student',NULL,NULL,NULL,0,'student','expired',0,NULL,NULL,NULL,'2025-10-14 00:00:00','2025-02-27 23:59:59','2026-10-31 17:48:21','PO Box 721322','Oklahoma City','Oklahoma','73172',1,1,1,1,NULL,'Oklahoma State University','105 Noble Research Ctr','Stillwater','Oklahoma','74078','(405) 744-6358',NULL,'student','Oklahoma State University','Ph.D.','Geology','[{\"year\": \"2026\", \"major\": \"Geology\", \"degree\": \"Ph.D.\", \"university\": \"Oklahoma State University\"}, {\"year\": \"2023\", \"major\": \"Geosciences\", \"degree\": \"Masters\", \"university\": \"Georgia State University\"}, {\"year\": \"2023\", \"major\": \"Geosciences\", \"degree\": \"Bachelors\", \"university\": \"Georgia State University\"}]',0),(25,'78977983',25,'johnmhooper@gmail.com',NULL,'John','Hooper','4054088367',NULL,'PetroSEIS L.P.','Managing Partner',NULL,NULL,NULL,0,'professional','expired',1,NULL,NULL,NULL,'2025-09-18 00:00:00','2025-08-01 23:59:59','2026-10-31 17:48:22','4805 Crystal Lake Rd','Norman','Oklahoma','73072',1,1,1,1,NULL,'PetroSEIS L.P.','4805 Crystal Lake Rd','Norman','Oklahoma','73072','4054088367','Chair','active','Iowa State University','Bachelors','Geology','[{\"year\": \"1974\", \"major\": \"Geology\", \"degree\": \"Bachelors\", \"university\": \"Iowa State University\"}, {\"year\": \"1978\", \"major\": \"Geology\", \"degree\": \"Masters\", \"university\": \"Iowa State University\"}]',0),(26,'95865734',26,'cancerout@ymail.com',NULL,'William','Benzing','9182025713',NULL,'Spartan College of Aeronautics and Technology','Adjunct Physics Teacher',NULL,NULL,NULL,0,'professional','active',0,NULL,NULL,NULL,'2025-12-31 00:00:00','2027-08-01 23:59:59','2026-10-31 17:48:22','5126 S Wheeling Ave, Apt 107','Tulsa','Oklahoma','74105',1,1,1,1,NULL,'Spartan College of Aeronautics and Technology','8820 East Pine Street','Tulsa','Oklahoma','74115','9188315313',NULL,'non-member','University of Hawaii','Bachelors','Geoscience','[{\"year\": \"1969\", \"major\": \"Geoscience\", \"degree\": \"Bachelors\", \"university\": \"University of Hawaii\"}, {\"year\": \"1974\", \"major\": \"Geophysical Sciences\", \"degree\": \"Ph.D.\", \"university\": \"University of Chicago\"}]',0);
/*!40000 ALTER TABLE `members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newsletter_subscribers`
--

DROP TABLE IF EXISTS `newsletter_subscribers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `newsletter_subscribers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `subscribed_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newsletter_subscribers`
--

LOCK TABLES `newsletter_subscribers` WRITE;
/*!40000 ALTER TABLE `newsletter_subscribers` DISABLE KEYS */;
/*!40000 ALTER TABLE `newsletter_subscribers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_otps`
--

DROP TABLE IF EXISTS `password_reset_otps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_otps` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `otp_code` varchar(6) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used` tinyint(1) DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_otps`
--

LOCK TABLES `password_reset_otps` WRITE;
/*!40000 ALTER TABLE `password_reset_otps` DISABLE KEYS */;
INSERT INTO `password_reset_otps` (`id`, `email`, `otp_code`, `expires_at`, `used`, `created_at`) VALUES (1,'mtriplem656@gmail.com','824748','2026-07-05 17:41:27',0,'2026-07-05 23:06:27'),(2,'triplem656@gmail.com','855938','2026-07-05 17:43:44',1,'2026-07-05 23:08:44');
/*!40000 ALTER TABLE `password_reset_otps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `refresh_tokens`
--

DROP TABLE IF EXISTS `refresh_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refresh_tokens` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned NOT NULL,
  `token` varchar(512) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`),
  KEY `idx_user_id` (`user_id`),
  CONSTRAINT `refresh_tokens_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refresh_tokens`
--

LOCK TABLES `refresh_tokens` WRITE;
/*!40000 ALTER TABLE `refresh_tokens` DISABLE KEYS */;
INSERT INTO `refresh_tokens` (`id`, `user_id`, `token`, `expires_at`, `created_at`) VALUES (1,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgyODE3NzY3LCJleHAiOjE3ODM0MjI1Njd9.sZ9UFruLMz8eAdO3fYGusKYF51VzpJhjp8_mp8ql0Lw','2026-07-07 11:09:27','2026-06-30 16:39:27'),(2,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgyODI3NjQ3LCJleHAiOjE3ODM0MzI0NDd9.EMTWdwGo1xPzT_fCLWT7hs7HZs4MZ7kdAKOVsPN4rDg','2026-07-07 13:54:07','2026-06-30 19:24:07'),(3,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgyODI5MTM0LCJleHAiOjE3ODM0MzM5MzR9.3VU4rVasrBgPSgs987oKX4dqgQng637FChWhW-Ym15w','2026-07-07 14:18:54','2026-06-30 19:48:54'),(4,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgyODMwNDA5LCJleHAiOjE3ODM0MzUyMDl9.heCK_X_AfDXfJADJyTZijpmjQTzXGBbPzSCSo87m_4Q','2026-07-07 14:40:09','2026-06-30 20:10:09'),(7,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgyODMyODAwLCJleHAiOjE3ODM0Mzc2MDB9.W4OeKRo507buHEDubSksQitYcMn7GQJoDwoQKOaFa_M','2026-07-07 15:20:00','2026-06-30 20:50:00'),(9,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgyODgyMTU3LCJleHAiOjE3ODM0ODY5NTd9.jimI2ONMPnmrm5cRPihNpziXLYeoVfvQOLSCgY4l7DE','2026-07-08 05:02:37','2026-07-01 10:32:37'),(11,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgyODgzNzY3LCJleHAiOjE3ODM0ODg1Njd9.l2qvsSlOPkJ2O-1LZzy7WvPQYayDMXN6FUNISC0Vx_w','2026-07-08 05:29:27','2026-07-01 10:59:27'),(16,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgyOTE1ODI4LCJleHAiOjE3ODM1MjA2Mjh9.cpxYd31kC0ZTtP4pvIX_6wLS0TkSvS3z_1WsbrHQTbs','2026-07-08 14:23:48','2026-07-01 19:53:48'),(17,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgyOTE3NTA0LCJleHAiOjE3ODM1MjIzMDR9.kZ3Xq16vxjAl6BUHvBNuu7hTQauF5Z_YDJSAhOs15H4','2026-07-08 14:51:44','2026-07-01 20:21:44'),(18,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgyOTE4NTYzLCJleHAiOjE3ODM1MjMzNjN9.F3xrtEQ50hY59846utvdJs0u9XNG-wmqgNHVSoadtss','2026-07-08 15:09:23','2026-07-01 20:39:23'),(19,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgyOTE5ODg3LCJleHAiOjE3ODM1MjQ2ODd9.WnFLTiu1iGWbtzm02IWZXt1jwmDlclkYhWdq2PidWjA','2026-07-08 15:31:27','2026-07-01 21:01:27'),(20,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMDA0Njc3LCJleHAiOjE3ODM2MDk0Nzd9.eN9BnltjaScw47WQUmUe0VWHVVXi7xGuiPigFD2zaDE','2026-07-09 15:04:37','2026-07-02 20:34:37'),(21,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMDc2ODQxLCJleHAiOjE3ODM2ODE2NDF9.xMRjzb18n_hGYaW7vf6Q6QozNLoQPLuuNwQnUACbFhQ','2026-07-10 11:07:21','2026-07-03 16:37:21'),(22,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMDc3MDQzLCJleHAiOjE3ODM2ODE4NDN9.IbO-EDO-MTLNZdxiJ31RsBipNdsVFo4X56CWfuvUupc','2026-07-10 11:10:43','2026-07-03 16:40:43'),(24,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMDk2NDAzLCJleHAiOjE3ODM3MDEyMDN9.qywzD-M73CsBpNjdlBTxnKPiS-tvwSSXAjhEgycac90','2026-07-10 16:33:23','2026-07-03 22:03:23'),(26,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMDk4NDA4LCJleHAiOjE3ODM3MDMyMDh9.GDIHwqmTIxinPTvry9mL55x6yxqYDDfJS0sIcO6-Dp0','2026-07-10 17:06:48','2026-07-03 22:36:48'),(28,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMTM4ODY5LCJleHAiOjE3ODM3NDM2Njl9.PA_vhTFTMiIT9FWHtUUv5x36a30r_7hyaeLK5F2g9hE','2026-07-11 04:21:09','2026-07-04 09:51:09'),(29,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMTQwMjQ1LCJleHAiOjE3ODM3NDUwNDV9.882UlgOrzgG8YQgRlCVDSqTyulxlr6bmwf7Hw3YX_YY','2026-07-11 04:44:05','2026-07-04 10:14:05'),(30,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMTQ2MjE4LCJleHAiOjE3ODM3NTEwMTh9.k1ebwqNpx1cMsQl1o6LjaYuBniggCtNDsQoMYSgnDc4','2026-07-11 06:23:38','2026-07-04 11:53:38'),(31,5,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NSwiZW1haWwiOiJsZW9uQG1haWwuY29tIiwicm9sZSI6Im1lbWJlciIsImlhdCI6MTc4MzE0NjU5NCwiZXhwIjoxNzgzNzUxMzk0fQ.MznGrNWWoxPAx1zI1bb7B1AlavRprftKKEW9BzKd0pE','2026-07-11 06:29:54','2026-07-04 11:59:54'),(32,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMTQ2ODIzLCJleHAiOjE3ODM3NTE2MjN9.QkgxOkEFXcAyLnko0kSGb5Azm_0NjdmFPwUL-wOU3xY','2026-07-11 06:33:43','2026-07-04 12:03:43'),(33,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMTQ2ODk5LCJleHAiOjE3ODM3NTE2OTl9.yeQZ7RSSUhc1dnWAhAaaHZsUxMFXiebOgLK4DAdD8YQ','2026-07-11 06:34:59','2026-07-04 12:04:59'),(36,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMTgwNDYwLCJleHAiOjE3ODM3ODUyNjB9.DtKD6KGFXTeKVHFL14FRmNOLeJPVYg3AvMH1ehKJ9f8','2026-07-11 15:54:20','2026-07-04 21:24:20'),(38,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMTgxMDg5LCJleHAiOjE3ODM3ODU4ODl9.3Nd83JJksxJibe5Gsar_ssN_QafCZSB-nOn-B-fYd7o','2026-07-11 16:04:49','2026-07-04 21:34:49'),(39,6,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NiwiZW1haWwiOiJhbGJlcnRAbWFpbC5jb20iLCJyb2xlIjoiZXhlY3V0aXZlIiwiaWF0IjoxNzgzMTgxNjMxLCJleHAiOjE3ODM3ODY0MzF9.oAXTF0E3iV8f5xN9ONZgup2O09aHN8FwFaXy3KFbshA','2026-07-11 16:13:51','2026-07-04 21:43:51'),(40,6,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NiwiZW1haWwiOiJhbGJlcnRAbWFpbC5jb20iLCJyb2xlIjoibWVtYmVyIiwiaWF0IjoxNzgzMTgxNjU2LCJleHAiOjE3ODM3ODY0NTZ9.1-3-0NPsb488BVj7YfSbwt7qWfogjnJxTwfLAVA1g9Q','2026-07-11 16:14:16','2026-07-04 21:44:16'),(41,6,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NiwiZW1haWwiOiJhbGJlcnRAbWFpbC5jb20iLCJyb2xlIjoiZXhlY3V0aXZlIiwiaWF0IjoxNzgzMTgxNzIxLCJleHAiOjE3ODM3ODY1MjF9.uJClmXhCxoa3J6H7txmkehejo2OLyRlMtSDYpNNaLNM','2026-07-11 16:15:21','2026-07-04 21:45:21'),(43,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMTgzMDg5LCJleHAiOjE3ODM3ODc4ODl9.sRGUp6qSrO_djJwHdljHZzItaJ5MDKeV6bwvcVQ9K3s','2026-07-11 16:38:09','2026-07-04 22:08:09'),(44,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMjcyMDk1LCJleHAiOjE3ODM4NzY4OTV9.0XSyXmyl4VOxrXc2AR0zbjC-JsJylhogxiQnwKMCWAE','2026-07-12 17:21:35','2026-07-05 22:51:35'),(47,3,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MywiZW1haWwiOiJ0cmlwbGVtNjU2QGdtYWlsLmNvbSIsInJvbGUiOiJtZW1iZXIiLCJpYXQiOjE3ODMyNzMxOTMsImV4cCI6MTc4Mzg3Nzk5M30.3G8AIe9eXvHv9Ai4w3Upp2exO-xjJ2bCCB7hOiz8MJM','2026-07-12 17:39:53','2026-07-05 23:09:53'),(49,3,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MywiZW1haWwiOiJ0cmlwbGVtNjU2QGdtYWlsLmNvbSIsInJvbGUiOiJtZW1iZXIiLCJpYXQiOjE3ODMzMTE5MDYsImV4cCI6MTc4MzkxNjcwNn0.4oq4pG-hS9nUp3TjEQDsynhyyquUjIMUugYuTEVq-FU','2026-07-13 04:25:06','2026-07-06 09:55:06'),(50,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMzEyMDcwLCJleHAiOjE3ODM5MTY4NzB9.ploVGgBUzz41mPYOKvSvSmNiIlYtJ3GysPYQM5qc4_I','2026-07-13 04:27:50','2026-07-06 09:57:50'),(51,3,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MywiZW1haWwiOiJ0cmlwbGVtNjU2QGdtYWlsLmNvbSIsInJvbGUiOiJtZW1iZXIiLCJpYXQiOjE3ODMzMjQ0MTcsImV4cCI6MTc4MzkyOTIxN30._keyuP0qFj2ti2qfG6hTfKZ2gxoTKPgZXVaGie4N1WE','2026-07-13 07:53:37','2026-07-06 13:23:37'),(52,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMzI0NDM4LCJleHAiOjE3ODM5MjkyMzh9.I7P5J4ATPbvvoAwGQFENpwHgDCYH9YXXl3suRLakINg','2026-07-13 07:53:58','2026-07-06 13:23:58'),(53,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMzI1NTk5LCJleHAiOjE3ODM5MzAzOTl9.gkfxZvNWDm5vEA5SeDXn5_VpZdJEQ-kKMlcDJNu2yiQ','2026-07-13 08:13:19','2026-07-06 13:43:19'),(54,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMzM1ODM2LCJleHAiOjE3ODM5NDA2MzZ9.EWhSn_u6I-IqRIrVnTHuSECfgslmxuqUx0k0KHsPVIM','2026-07-13 11:03:56','2026-07-06 16:33:56'),(55,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMzQ3NDIwLCJleHAiOjE3ODM5NTIyMjB9.m0PydhKRWTT7GwbQ8PZ38Z0wA-hh4qxigLRsVJGVCic','2026-07-13 14:17:00','2026-07-06 19:47:00'),(56,3,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MywiZW1haWwiOiJ0cmlwbGVtNjU2QGdtYWlsLmNvbSIsInJvbGUiOiJtZW1iZXIiLCJpYXQiOjE3ODMzNDc0ODgsImV4cCI6MTc4Mzk1MjI4OH0.ECZSFXpSL_-4ckAL88ZvXICEp-9vD5sJlcFznUtfUKc','2026-07-13 14:18:08','2026-07-06 19:48:08'),(57,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMzQ3NTExLCJleHAiOjE3ODM5NTIzMTF9.RIcx62yRrY-249Hok-SM__t_WR3O1k05B-URSstdwLU','2026-07-13 14:18:31','2026-07-06 19:48:31'),(58,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMzQ4NDY4LCJleHAiOjE3ODM5NTMyNjh9.ECOEzgkt7LPMgr4BAIPpcJ_M7oSuJ4HaDB0hmHZntvI','2026-07-13 14:34:28','2026-07-06 20:04:28'),(59,3,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MywiZW1haWwiOiJ0cmlwbGVtNjU2QGdtYWlsLmNvbSIsInJvbGUiOiJtZW1iZXIiLCJpYXQiOjE3ODMzNDg2ODAsImV4cCI6MTc4Mzk1MzQ4MH0.D4ohw84yz5ptRkOR450jJkDcAp-ljioriVJXVyocZ1g','2026-07-13 14:38:00','2026-07-06 20:08:00'),(60,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzgzMzU1MTA5LCJleHAiOjE3ODM5NTk5MDl9.QvWu8NSfxG1dde32Ql1oj3ZAL64qKdyKkxn_QHitE3Y','2026-07-13 16:25:09','2026-07-06 21:55:09'),(61,3,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MywiZW1haWwiOiJ0cmlwbGVtNjU2QGdtYWlsLmNvbSIsInJvbGUiOiJtZW1iZXIiLCJpYXQiOjE3ODQyMTI1NzUsImV4cCI6MTc4NDgxNzM3NX0.8nk91m3A5el970agLCs5fpRClMDyu5cTlFvIj0EkUaQ','2026-07-23 14:36:15','2026-07-16 20:06:15'),(62,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg0MjEyNTg1LCJleHAiOjE3ODQ4MTczODV9.YGBggy8JDzkmT2yLAr_kwP3sKjC_r0x-1LCFyWoJODo','2026-07-23 14:36:25','2026-07-16 20:06:25'),(63,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg0MjEyODA2LCJleHAiOjE3ODQ4MTc2MDZ9.QCXxdTm4u1e_A9qDNv7wDiCR5nvxkJocMH6OTHxodtE','2026-07-23 14:40:06','2026-07-16 20:10:06'),(64,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg0MjEzMzg5LCJleHAiOjE3ODQ4MTgxODl9.0egQlk3OwkZy_vrYPLelXdxeXtpA1mOHXZcXzfQcHmU','2026-07-23 14:49:49','2026-07-16 20:19:49'),(65,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg0MjE0MzE2LCJleHAiOjE3ODQ4MTkxMTZ9.qL6XjIST6tAWtZJgIbI1_DZvl0TLewK4IkJ21VJylRQ','2026-07-23 15:05:16','2026-07-16 20:35:16'),(67,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg0OTAxNjI4LCJleHAiOjE3ODU1MDY0Mjh9.GBDa6s0Gbx9FwG6YWbolESXx_MgroOsD67ApFcOSjBM','2026-07-31 14:00:28','2026-07-24 19:30:28'),(68,3,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MywiZW1haWwiOiJ0cmlwbGVtNjU2QGdtYWlsLmNvbSIsInJvbGUiOiJtZW1iZXIiLCJpYXQiOjE3ODQ5MDIwOTksImV4cCI6MTc4NTUwNjg5OX0.mI995tdy6w9NwkH1Ug2i3Ao8lq9yWqLMGfhrX5TbQ5g','2026-07-31 14:08:19','2026-07-24 19:38:19'),(69,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg0OTAzMDMxLCJleHAiOjE3ODU1MDc4MzF9.Ece9-3mUHA2hianYSpZDlADI26m6LmNRzOvIhaSNe_8','2026-07-31 14:23:51','2026-07-24 19:53:51'),(70,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg0OTAzMTUyLCJleHAiOjE3ODU1MDc5NTJ9.wnlYZy3yHS-5v9usDwXxKvY07Rqao3omuNoqWE4Ld9k','2026-07-31 14:25:52','2026-07-24 19:55:52'),(71,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg3NzUzMjgxLCJleHAiOjE3ODgzNTgwODF9.E-N-xbBqV1-uDTjYsUcn97i6Z7_tEJLQCyNb30Qgvsg','2026-09-02 14:08:01','2026-08-26 19:38:01'),(72,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg3ODA3MTIyLCJleHAiOjE3ODg0MTE5MjJ9.NSjGHt5VOVuzWypT0AJ2P2163etdXBw0jssipiBY_8U','2026-09-03 05:05:22','2026-08-27 10:35:22'),(73,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg3ODA3OTUzLCJleHAiOjE3ODg0MTI3NTN9.oU6vTeTsdGwziF9LTqXZhw-Yy8mY8pFzO7Sn3EBekts','2026-09-03 05:19:13','2026-08-27 10:49:13'),(74,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg3ODA3OTY5LCJleHAiOjE3ODg0MTI3Njl9.uNVGpO4PgaEfdZK6xFMDQXFU3jzJzoXPJOpCguFnYfo','2026-09-03 05:19:29','2026-08-27 10:49:29'),(75,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg3OTg5MDkzLCJleHAiOjE3ODg1OTM4OTN9.F19NpDLDeud27ufBTaSHhq6vE7ss_xngceqdAokf8Nw','2026-09-05 07:38:13','2026-08-29 13:08:13'),(76,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg3OTg5MTMwLCJleHAiOjE3ODg1OTM5MzB9.KO5Puv2RTqYjed3c6RpT0yqKoP2rHzVUClT6OW-LqCY','2026-09-05 07:38:50','2026-08-29 13:08:50'),(77,5,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NSwiZW1haWwiOiJsZW9uQG1haWwuY29tIiwicm9sZSI6Im1lbWJlciIsImlhdCI6MTc4Nzk4OTE0OCwiZXhwIjoxNzg4NTkzOTQ4fQ.aSiB9mZalNqIB-0NJFB-Wi0ezB-79y42ZG0flJP7wIg','2026-09-05 07:39:08','2026-08-29 13:09:08'),(78,5,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NSwiZW1haWwiOiJsZW9uQG1haWwuY29tIiwicm9sZSI6Im1lbWJlciIsImlhdCI6MTc4ODAwMzQ0NywiZXhwIjoxNzg4NjA4MjQ3fQ.u5XXGbt-BHnsyQeX0IA_NBV-tqEGbpqBh21NZvkphMc','2026-09-05 11:37:27','2026-08-29 17:07:27'),(79,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4MDAzNjU1LCJleHAiOjE3ODg2MDg0NTV9.glGw-ysoEke-xVr7eP8GVzkk5kNaw1b5KgGX-uuW2hc','2026-09-05 11:40:55','2026-08-29 17:10:55'),(80,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4MTkzMDkxLCJleHAiOjE3ODg3OTc4OTF9.Pz25eSKRcWPK1qvbf2y_9k79gqQItXfkirs3orZ7TPA','2026-09-07 16:18:11','2026-08-31 21:48:11'),(81,5,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NSwiZW1haWwiOiJsZW9uQG1haWwuY29tIiwicm9sZSI6Im1lbWJlciIsImlhdCI6MTc4ODE5NDk3OCwiZXhwIjoxNzg4Nzk5Nzc4fQ.8PhSA8mCxf-0iW4IsdqUBThwaPFkO0qjkMw2Rv3FC1E','2026-09-07 16:49:38','2026-08-31 22:19:38'),(82,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4MTk1Mjk5LCJleHAiOjE3ODg4MDAwOTl9.0z93TOKWNg1o9iJSnAgAfaKnuBR3_kJlMdiyYeUVt2c','2026-09-07 16:54:59','2026-08-31 22:24:59'),(83,5,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NSwiZW1haWwiOiJsZW9uQG1haWwuY29tIiwicm9sZSI6Im1lbWJlciIsImlhdCI6MTc4ODE5NTMzNywiZXhwIjoxNzg4ODAwMTM3fQ.O_im-ksoHRvEuZUjnwGARIBUkseNiTxMtykiQfi-HYs','2026-09-07 16:55:37','2026-08-31 22:25:37'),(84,5,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NSwiZW1haWwiOiJsZW9uQG1haWwuY29tIiwicm9sZSI6ImV4ZWN1dGl2ZSIsImlhdCI6MTc4ODE5NTM1NCwiZXhwIjoxNzg4ODAwMTU0fQ.O1Vv6DhL6sUnlP4avWt8Mtfwn_B-ubbzFOuWgZLfhpI','2026-09-07 16:55:54','2026-08-31 22:25:54'),(85,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4MjU5MjUzLCJleHAiOjE3ODg4NjQwNTN9.FexzULtqxvxFhlllTsLxYCgzTBdrxwgeY_UYklHmm5A','2026-09-08 10:40:53','2026-09-01 16:10:53'),(86,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4MjYxNDU3LCJleHAiOjE3ODg4NjYyNTd9.QOXjeF71n484pS1N0t_pdf3TA41QQTc9z624jvG9nNo','2026-09-08 11:17:37','2026-09-01 16:47:37'),(87,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4NDQzNTA3LCJleHAiOjE3ODkwNDgzMDd9.0XPrA0eS-SzVkWUiBIXaS88LZi9A7XDoXOI6g4-F5mg','2026-09-10 13:51:47','2026-09-03 19:21:47'),(88,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4NDQ0OTEyLCJleHAiOjE3ODkwNDk3MTJ9.ldrSs0H1XgjNucgYm0z3f_8JUEGo-8MFDTjGnrwIBUA','2026-09-10 14:15:12','2026-09-03 19:45:12'),(89,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4NTM3MDU1LCJleHAiOjE3ODkxNDE4NTV9.R_QarGuUMAxxB0AXIiXVgrtD52T6LndGWHyO5wGGKBQ','2026-09-11 15:50:55','2026-09-04 21:20:55'),(90,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4NTQxODkwLCJleHAiOjE3ODkxNDY2OTB9.8_NKMsYyHIgRCj25xKYVyRFmOn5rAN3aRPF018kZQm8','2026-09-11 17:11:30','2026-09-04 22:41:30'),(91,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4NTQzNTgzLCJleHAiOjE3ODkxNDgzODN9.Sqt8On49SQ70mdL-5J1OCtkQiwnzbV6yGWW8zQPhWik','2026-09-11 17:39:43','2026-09-04 23:09:43'),(92,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4NTQ0NTQ5LCJleHAiOjE3ODkxNDkzNDl9.Sgy2lK8wMsRe-Nh9XHY5pEjDNUf3pqfl7pRYdJ8iqyM','2026-09-11 17:55:49','2026-09-04 23:25:49'),(93,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4NTQ0NjE5LCJleHAiOjE3ODkxNDk0MTl9.gAW408aXgxwZSt_RIEeJmKjIM_ntwFoCw0GFKY9Grkg','2026-09-11 17:56:59','2026-09-04 23:26:59'),(94,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4NTgyMDc5LCJleHAiOjE3ODkxODY4Nzl9.sO1xIS_Z5He6qyBHyrFz-APWQCNTmK99H8WKbQEaH-Y','2026-09-12 04:21:19','2026-09-05 09:51:19'),(95,5,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NSwiZW1haWwiOiJsZW9uQG1haWwuY29tIiwicm9sZSI6ImV4ZWN1dGl2ZSIsImlhdCI6MTc4ODU4MjU0MiwiZXhwIjoxNzg5MTg3MzQyfQ.diNR17ShaJKOMg5xZuwR8sgZOeZ6huslfUVM8KDvHe8','2026-09-12 04:29:02','2026-09-05 09:59:02'),(96,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4NTg0MTMyLCJleHAiOjE3ODkxODg5MzJ9.q-cewJ0myacB8EfDhh9wS21DkK1uJ6mgazJNneD4Sqg','2026-09-12 04:55:32','2026-09-05 10:25:32'),(97,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4NTg2MjAxLCJleHAiOjE3ODkxOTEwMDF9.CwdBad5e5CN6_b1KmkCXH4nbQElqCjiqe2_pgGcwDD4','2026-09-12 05:30:01','2026-09-05 11:00:01'),(98,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4NTg3ODcxLCJleHAiOjE3ODkxOTI2NzF9.otQXzAihDvR_hhMqkmPCoU2JvmnX-_u-lHrHYb5tBKc','2026-09-12 05:57:51','2026-09-05 11:27:51'),(99,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4NjEwNTQ1LCJleHAiOjE3ODkyMTUzNDV9.KcTxR-cNj5hvMdl7SFa1ZBPH-wVeHluz0FQ5mvkyv08','2026-09-12 12:15:45','2026-09-05 17:45:45'),(100,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4ODA0NTIxLCJleHAiOjE3ODk0MDkzMjF9.fmV7NlakuivEeZi79iisvFO4Bh2btQvKQlUNt01FAKI','2026-09-14 18:08:41','2026-09-07 23:38:41'),(101,5,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NSwiZW1haWwiOiJsZW9uQG1haWwuY29tIiwicm9sZSI6ImV4ZWN1dGl2ZSIsImlhdCI6MTc4ODgwNDUyMywiZXhwIjoxNzg5NDA5MzIzfQ.YhiLHhKd_5o_U5aT335UVtZtot-3nPAxV4s-qAI3qqM','2026-09-14 18:08:43','2026-09-07 23:38:43'),(102,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4ODMwNzMzLCJleHAiOjE3ODk0MzU1MzN9.lCNomtMYMG4CiTBU75natNEAgDqeq1czwd4vPQ4itXY','2026-09-15 01:25:33','2026-09-08 06:55:33'),(103,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4ODMwNzY5LCJleHAiOjE3ODk0MzU1Njl9.LCSvd_xbG-UtZ7LyIIHT-59leJ6a8CQZvzoN5iEwnEk','2026-09-15 01:26:09','2026-09-08 06:56:09'),(104,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4ODMyNjk4LCJleHAiOjE3ODk0Mzc0OTh9.QjevwkMOd_xiwCCU0UEruz5QN2UMfG_l_b5MDrYpgvQ','2026-09-15 01:58:18','2026-09-08 07:28:18'),(105,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4ODQxNjA4LCJleHAiOjE3ODk0NDY0MDh9.ZhCu99tpaNgSOYqtuWlwX-gfpfT-Lm00RdUuVHJDf7Q','2026-09-15 04:26:48','2026-09-08 09:56:48'),(106,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4ODQzNjEyLCJleHAiOjE3ODk0NDg0MTJ9.hJIt2-noj-1_Hly-jUcRDVQPO9fkhfBd185GIBev0rs','2026-09-15 05:00:12','2026-09-08 10:30:12'),(107,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4ODQ0MjI5LCJleHAiOjE3ODk0NDkwMjl9.sPCnDW-spp0Qw0s2uZVLK_XQPimlLq_vMaul9zaX9VY','2026-09-15 05:10:29','2026-09-08 10:40:29'),(108,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4ODQ0MzA3LCJleHAiOjE3ODk0NDkxMDd9.ANGqs4cW3B_z65otQQooxWJAsVFdsmkeUAZ9vPdDzdc','2026-09-15 05:11:47','2026-09-08 10:41:47'),(109,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4ODQ1NjM0LCJleHAiOjE3ODk0NTA0MzR9.IpqVAG77mpSuUvfc1YQHFpt2PjExhE2PWleigSXakaM','2026-09-15 05:33:54','2026-09-08 11:03:54'),(110,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4ODYzMDU4LCJleHAiOjE3ODk0Njc4NTh9.Q2ejnUWZYeAo_ZqmdU-UZihBbYlnQ1UpyJNP81S3FbM','2026-09-15 10:24:18','2026-09-08 15:54:18'),(111,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4ODY1ODY4LCJleHAiOjE3ODk0NzA2Njh9.U0kO7lIlJ-VO-VtuFmdeC4HS_rXJ1PJ3MoYaItF0RDs','2026-09-15 11:11:08','2026-09-08 16:41:08'),(112,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzg4ODY3MjkxLCJleHAiOjE3ODk0NzIwOTF9.M8l4TMM_N36OH2XNyqurqQHuelVEGiv00R1BU-Avkls','2026-09-15 11:34:51','2026-09-08 17:04:51'),(113,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkwMDc2MjYxLCJleHAiOjE3OTA2ODEwNjF9.8mcpkUPEJ5P1C6IxYdGxyKgY37vXTNPWF6TskNyGJJg','2026-09-29 11:24:21','2026-09-22 16:54:21'),(114,5,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NSwiZW1haWwiOiJsZW9uQG1haWwuY29tIiwicm9sZSI6ImV4ZWN1dGl2ZSIsImlhdCI6MTc5MDA3NjM0NCwiZXhwIjoxNzkwNjgxMTQ0fQ.TSyKzWmMGqw4fNvuBcNe4fEX-z0jaJyaeEO0nPkqLnI','2026-09-29 11:25:44','2026-09-22 16:55:44'),(116,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkyNTkxMjA2LCJleHAiOjE3OTMxOTYwMDZ9.3DFf_O27CvGOUzTpayy5phsjE3fGxOsr_6aqf-j_wdQ','2026-10-28 14:00:06','2026-10-21 19:30:06'),(117,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkyNzMyMjY3LCJleHAiOjE3OTMzMzcwNjd9.H9CZqb5o5wJimB6MeZPhGeLEPDSpSxqDiwdBzFGePAQ','2026-10-30 05:11:07','2026-10-23 10:41:07'),(119,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkyNzM2MTA0LCJleHAiOjE3OTMzNDA5MDR9.iMjCr7yxTnpiSLJD9uh0FLU1p-nA7tchnJHuGNBwR7s','2026-10-30 06:15:04','2026-10-23 11:45:04'),(121,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkyNzQxNjk3LCJleHAiOjE3OTMzNDY0OTd9.8qTiW3e-Bj7ZaRZJQzsFlzgZ54okMLBOoxtIaXYDDao','2026-10-30 07:48:17','2026-10-23 13:18:18'),(122,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkyNzQ2MzA0LCJleHAiOjE3OTMzNTExMDR9.pZQFIDV9txawoqiFlpX3S4CEHxzUXLltwY_fiT3toek','2026-10-30 09:05:04','2026-10-23 14:35:04'),(123,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkzMTgzMDkxLCJleHAiOjE3OTM3ODc4OTF9.UGNeHdaAkIvwlWVW8DTudbHMsi4_Lk3iRcFi7ex6pUo','2026-11-04 10:24:51','2026-10-28 15:54:51'),(125,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkzMTg0MzU4LCJleHAiOjE3OTM3ODkxNTh9.b5hZO6zRX1BoSa7WSZs9FxV9loDZqRsnFmSh8jKImxA','2026-11-04 10:45:58','2026-10-28 16:15:58'),(127,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkzMjU0OTU2LCJleHAiOjE3OTM4NTk3NTZ9.DmVDn8DgUS3itGreB8uqyoF40QYklcRcGdbYU0WQVhA','2026-11-05 06:22:36','2026-10-29 11:52:36'),(128,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkzMjU1ODk3LCJleHAiOjE3OTM4NjA2OTd9.pMog83-oHWM_LfIYqenbNwwPbedSY_tNEq8-hdCj9cY','2026-11-05 06:38:17','2026-10-29 12:08:17'),(129,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkzMjYwMjk5LCJleHAiOjE3OTM4NjUwOTl9.sAIaXf7--E5QRKESUcJXWs572bRn44c20-0qL0UDq9M','2026-11-05 07:51:39','2026-10-29 13:21:39'),(132,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkzNDQ4OTE2LCJleHAiOjE3OTQwNTM3MTZ9.sJdSF6mwFJbSDaz9dxBbHWlovt-WX8vNLKFgvRoYkBE','2026-11-07 12:15:16','2026-10-31 17:45:16'),(133,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkzNTkxNjIyLCJleHAiOjE3OTQxOTY0MjJ9.Q-G5SB0ZlkJ6KTo6ryfNlO8QHdZQFw7H9DbbDmSeTlI','2026-11-09 03:53:42','2026-11-02 09:23:42'),(134,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkzNTkzMjkyLCJleHAiOjE3OTQxOTgwOTJ9.E4Q1wKjXKY2gi7pEdeR3CW0mzEKvqV21dcDAW-I832s','2026-11-09 04:21:32','2026-11-02 09:51:32'),(135,2,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MiwiZW1haWwiOiJhZG1pbkBnc3QuY29tIiwicm9sZSI6ImFkbWluIiwiaWF0IjoxNzkzNTkzNTAwLCJleHAiOjE3OTQxOTgzMDB9.UAokfpyqnH3rhYaUciIhQoCUuc4VfVW31wqsd-GFN0w','2026-11-09 04:25:00','2026-11-02 09:55:00'),(136,5,'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NSwiZW1haWwiOiJsZW9uQG1haWwuY29tIiwicm9sZSI6ImV4ZWN1dGl2ZSIsImlhdCI6MTc5MzU5NDAyMywiZXhwIjoxNzk0MTk4ODIzfQ.K91FeO_3jzWOri2UW8YQpTB3f9AE9J8ahq4_BdpK3b4','2026-11-09 04:33:43','2026-11-02 10:03:43');
/*!40000 ALTER TABLE `refresh_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resources`
--

DROP TABLE IF EXISTS `resources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resources` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `event_id` int unsigned DEFAULT NULL,
  `title` varchar(500) NOT NULL,
  `speaker` varchar(255) DEFAULT NULL,
  `speaker_org` varchar(255) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `year` year DEFAULT NULL,
  `month` varchar(30) DEFAULT NULL,
  `has_video` tinyint(1) DEFAULT '0',
  `has_slides` tinyint(1) DEFAULT '0',
  `has_paper` tinyint(1) DEFAULT '0',
  `access` enum('public','members') DEFAULT 'members',
  `duration` varchar(30) DEFAULT NULL,
  `summary` text,
  `video_url` varchar(500) DEFAULT NULL,
  `slides_url` varchar(500) DEFAULT NULL,
  `paper_url` varchar(500) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `event_id` (`event_id`),
  KEY `idx_access` (`access`),
  KEY `idx_year` (`year`),
  KEY `idx_category` (`category`),
  FULLTEXT KEY `ft_search` (`title`,`speaker`,`category`,`summary`),
  CONSTRAINT `resources_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resources`
--

LOCK TABLES `resources` WRITE;
/*!40000 ALTER TABLE `resources` DISABLE KEYS */;
/*!40000 ALTER TABLE `resources` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sponsor_enquiries`
--

DROP TABLE IF EXISTS `sponsor_enquiries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sponsor_enquiries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `company_name` varchar(255) NOT NULL,
  `contact_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `tier_interest` varchar(50) DEFAULT NULL,
  `message` text,
  `status` enum('new','read','in_review','approved','declined') DEFAULT 'new',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sponsor_enquiries`
--

LOCK TABLES `sponsor_enquiries` WRITE;
/*!40000 ALTER TABLE `sponsor_enquiries` DISABLE KEYS */;
INSERT INTO `sponsor_enquiries` (`id`, `company_name`, `contact_name`, `email`, `phone`, `tier_interest`, `message`, `status`, `created_at`) VALUES (1,'Digipodium','Mubassir','mubassir@digipodium.com','1234567890','Gold','tell me something','new','2026-09-08 10:42:25'),(2,'Digipodium','Mubassir','mubassir@digipodium.com','1234567890','Gold','tell me something','new','2026-09-08 10:44:53'),(3,'BBDU','dasjkh','bbd@mail.com','16567','Gold','sdjfh','read','2026-09-22 17:01:02');
/*!40000 ALTER TABLE `sponsor_enquiries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sponsors`
--

DROP TABLE IF EXISTS `sponsors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sponsors` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `logo_url` varchar(1000) NOT NULL,
  `website_url` varchar(1000) DEFAULT NULL,
  `tier` enum('bronze','silver','gold','platinum') NOT NULL DEFAULT 'bronze',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_tier` (`tier`),
  KEY `idx_is_active` (`is_active`),
  KEY `idx_sort` (`sort_order`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sponsors`
--

LOCK TABLES `sponsors` WRITE;
/*!40000 ALTER TABLE `sponsors` DISABLE KEYS */;
INSERT INTO `sponsors` (`id`, `name`, `logo_url`, `website_url`, `tier`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES (1,'Events By Evara','/uploads/sponsors/sponsor-logo-2-1788444031443.jpg','https://digipodium.com','platinum',1,0,'2026-09-03 19:32:53','2026-09-22 17:03:05'),(2,'Digipodium','/uploads/sponsors/sponsor-logo-2-1788445803560.png','https://digipodium.com','gold',1,1,'2026-09-03 20:00:12','2026-09-22 17:03:05');
/*!40000 ALTER TABLE `sponsors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_settings`
--

DROP TABLE IF EXISTS `system_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(50) NOT NULL,
  `setting_value` text,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `setting_key` (`setting_key`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_settings`
--

LOCK TABLES `system_settings` WRITE;
/*!40000 ALTER TABLE `system_settings` DISABLE KEYS */;
INSERT INTO `system_settings` (`id`, `setting_key`, `setting_value`, `updated_at`) VALUES (1,'global_event_fee','35.00','2026-07-06 05:06:22'),(2,'member_ticket_cost','25','2026-07-06 14:17:48'),(3,'non_member_ticket_cost','35','2026-07-06 14:17:48'),(4,'tier_student_price','70','2026-09-08 04:30:20'),(5,'tier_professional_price','110','2026-07-06 14:17:48'),(6,'tier_corporate_price','160','2026-09-08 04:30:40');
/*!40000 ALTER TABLE `system_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('member','admin','executive') NOT NULL DEFAULT 'member',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` (`id`, `email`, `password_hash`, `role`, `is_active`, `created_at`, `updated_at`) VALUES (1,'admin@gs-tulsa.org','$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/lewdP9kMzHTnRxTk6','admin',1,'2026-06-30 16:35:40','2026-06-30 16:35:40'),(2,'admin@gst.com','$2b$12$83zmxzaV5Bt0DkGKhG148OesmpRfuLTYa4FYm95iOZEttDHIAPF06','admin',1,'2026-06-30 16:38:09','2026-06-30 16:38:09'),(3,'triplem656@gmail.com','$2b$12$w7htwe.m96BlVvtrq/fXLuNfGZoskLF3gObhS5iKaRHjexrGoFEEG','member',1,'2026-06-30 20:16:17','2026-10-29 12:15:15'),(5,'leon@mail.com','$2b$12$mZcWKxfb5zm2S6h1olg5OuGJMZGXehpUsKDbn.0EId93FrjMb7I.y','executive',1,'2026-07-04 11:58:43','2026-09-22 16:55:41'),(6,'albert@mail.com','$2b$12$j2TVvYDc1JdDgQZ59CVCGet2DCupbhHCWfp2XFXAOe2eSj14rkEyi','member',1,'2026-07-04 21:39:04','2026-10-28 16:22:33'),(9,'slroche314@gmail.com','$2b$10$5fIVa1O5QJkcyxHr067f/uN/Z7vBZDhHHl8ujLyJGObO49p1mOiXW','executive',1,'2026-10-31 17:48:20','2026-10-31 17:48:20'),(10,'snb928@gmail.com','$2b$10$VklM28ZfnMlIn37M4goa2uhAKPUAxhzDNdJZm8Ncxseq.1ZTUdsv.','admin',1,'2026-10-31 17:48:20','2026-10-31 17:48:20'),(11,'dklepacki@coterra.com','$2b$10$uS0P6oiR6LJ2v9wNgsLNXObNwR.S11AV29otO5uLMGEYc7smCr3D.','member',1,'2026-10-31 17:48:20','2026-10-31 17:48:20'),(12,'kw61fordpu@gmail.com','$2b$10$EF9SgVEMu4BsMpGXugwsLens4cq2Ofpf2ynuVbmCPEAs8IzorqqTq','member',1,'2026-10-31 17:48:20','2026-10-31 17:48:20'),(13,'keithwillsonreb@gmail.com','$2b$10$MECwThI3DZlNNEjJCnfBdeS33jCaW3zYzjnXg831JabMkmIl2b22C','executive',1,'2026-10-31 17:48:20','2026-10-31 17:48:20'),(14,'seskew2007@sbcglobal.net','$2b$10$0jQfnD8AbnRvv1JO/lhQoO40d7selE8kD5EmuM.hilgYUaFvR2LZG','member',1,'2026-10-31 17:48:20','2026-10-31 17:48:20'),(15,'phil@plxinc.us','$2b$10$HNZ64XNKVGI7J.sqmXWSsex4NDOHddUwWTsFucHL85NbyUrSthu5C','member',1,'2026-10-31 17:48:20','2026-10-31 17:48:20'),(16,'wmcmanthey@gmail.com','$2b$10$s.BR/AuvqRAlGAv6umszAuCeWU.REuTCjmUY4R1Q5uV91J4YUMgZK','executive',1,'2026-10-31 17:48:20','2026-10-31 17:48:20'),(17,'garyhoov@sbcglobal.net','$2b$10$hmXQdZ6j57D4GdG2cKdEkOgzcRAv1Ze8R117oaZDGJd7KcCvwozwW','member',1,'2026-10-31 17:48:21','2026-10-31 17:48:21'),(18,'bfisher@lithochim.com','$2b$10$iq6EYtA4FlOYtVWXu9bJ/ecgDrItBeDSLHslnL0NCxXpimeIDlfqK','member',1,'2026-10-31 17:48:21','2026-10-31 17:48:21'),(19,'tlcampb@yahoo.com','$2b$10$vYF94Fg0kYIr6XUvhG73FelZkQdZWFCtxmWTjRMsPzqqFKG36BdUO','member',1,'2026-10-31 17:48:21','2026-10-31 17:48:21'),(20,'dennis.langlois@tgs.com','$2b$10$.bROVgMZuK9th0j86GAXb..GnykAJyPKr0d/gVNmg5OpeQHFfzPLm','executive',1,'2026-10-31 17:48:21','2026-10-31 17:48:21'),(21,'shantanugst7@gmail.com','$2b$10$F2lWh4DK1eth6SG4aMek3eO3rNiENvhuf.o56QfEFIzaENRVqlWMW','admin',1,'2026-10-31 17:48:21','2026-10-31 17:48:21'),(22,'fredduffy@att.net','$2b$10$gdDk7N0Z5smGNnKhy0S6POXmONkpWR7eZnhQ4VM2F5bLnXT.g5dUi','member',1,'2026-10-31 17:48:21','2026-10-31 17:48:21'),(23,'mcleod1999@gmail.com','$2b$10$pC43deRg4Yz/9OnObt7BdOnmOORIcL.2HIO0qwdbXxqnq5qlGslNy','executive',1,'2026-10-31 17:48:21','2026-10-31 17:48:21'),(24,'magnolia.mclaughlin@okstate.edu','$2b$10$oinH1F./ZXzXtfdWXWufeO3MSycds1o9Atc4IkVr9c8fyIavpg6MG','member',1,'2026-10-31 17:48:21','2026-10-31 17:48:21'),(25,'johnmhooper@gmail.com','$2b$10$K8t7QbV4iUczaRSH.s5G5OZy1FblMdgd8oS8Hm0krwBMURe23hAoW','executive',1,'2026-10-31 17:48:22','2026-10-31 17:48:22'),(26,'cancerout@ymail.com','$2b$10$Mnrmup9acwmk.D5YBUSIJ.MDLRoYN3QYwG7AuiLL7knzsuaJwz.Ae','member',1,'2026-10-31 17:48:22','2026-10-31 17:48:22');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'gst_db'
--

--
-- Dumping routines for database 'gst_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-15 10:54:02
