-- MySQL dump 10.13  Distrib 8.4.0, for macos13.2 (arm64)
--
-- Host: localhost    Database: SettleUP
-- ------------------------------------------------------
-- Server version	8.4.0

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
-- Table structure for table `amenities`
--

DROP TABLE IF EXISTS `amenities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `amenities` (
  `amenity_id` int NOT NULL AUTO_INCREMENT,
  `amenity_name` varchar(100) NOT NULL,
  PRIMARY KEY (`amenity_id`),
  UNIQUE KEY `amenity_name` (`amenity_name`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `amenities`
--

LOCK TABLES `amenities` WRITE;
/*!40000 ALTER TABLE `amenities` DISABLE KEYS */;
INSERT INTO `amenities` VALUES (2,'Aircon (or aircon-ready)'),(10,'Closet / cabinet'),(7,'Common study area'),(11,'Drinking water dispenser / refill station'),(5,'Kitchen access'),(6,'Laundry / drying area'),(8,'Parking space (motorcycle / car)'),(3,'Private bathroom'),(4,'Shared bathroom'),(9,'Study desk & chair in room'),(1,'WiFi');
/*!40000 ALTER TABLE `amenities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bed_types`
--

DROP TABLE IF EXISTS `bed_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bed_types` (
  `bed_type_id` int NOT NULL AUTO_INCREMENT,
  `bed_type_name` varchar(200) NOT NULL,
  PRIMARY KEY (`bed_type_id`),
  UNIQUE KEY `bed_type_name` (`bed_type_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bed_types`
--

LOCK TABLES `bed_types` WRITE;
/*!40000 ALTER TABLE `bed_types` DISABLE KEYS */;
INSERT INTO `bed_types` VALUES (3,'Double bed'),(2,'Double deck (bunk bed)'),(1,'Single bed'),(4,'Unfurnished (tenant brings own bed)');
/*!40000 ALTER TABLE `bed_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `curfew_policy`
--

DROP TABLE IF EXISTS `curfew_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `curfew_policy` (
  `curfew_id` int NOT NULL AUTO_INCREMENT,
  `curfew_type` varchar(100) NOT NULL,
  PRIMARY KEY (`curfew_id`),
  UNIQUE KEY `curfew_type` (`curfew_type`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `curfew_policy`
--

LOCK TABLES `curfew_policy` WRITE;
/*!40000 ALTER TABLE `curfew_policy` DISABLE KEYS */;
INSERT INTO `curfew_policy` VALUES (3,'10:00 PM'),(4,'11:00 PM'),(5,'12:00 MN'),(2,'9:00 PM'),(1,'No curfew'),(6,'Others');
/*!40000 ALTER TABLE `curfew_policy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Dorm`
--

DROP TABLE IF EXISTS `Dorm`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Dorm` (
  `dorm_id` int NOT NULL AUTO_INCREMENT,
  `dorm_name` varchar(300) NOT NULL,
  `dorm_min_rate` decimal(10,2) NOT NULL,
  `dorm_max_rate` decimal(10,2) NOT NULL,
  `rate_notes` text,
  `rate_charge_type_id` int NOT NULL,
  `advance_months` int NOT NULL DEFAULT '0',
  `security_deposit` decimal(10,2) NOT NULL DEFAULT '0.00',
  `dormlocation_id` int NOT NULL,
  `landlord_caretaker_id` int NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `dorm_fb_page` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`dorm_id`),
  KEY `rate_charge_type_id` (`rate_charge_type_id`),
  KEY `dormlocation_id` (`dormlocation_id`),
  KEY `landlord_caretaker_id` (`landlord_caretaker_id`),
  CONSTRAINT `dorm_ibfk_1` FOREIGN KEY (`rate_charge_type_id`) REFERENCES `rate_charge_type` (`rate_charge_type_id`),
  CONSTRAINT `dorm_ibfk_2` FOREIGN KEY (`dormlocation_id`) REFERENCES `dormlocation` (`dormlocation_id`),
  CONSTRAINT `dorm_ibfk_3` FOREIGN KEY (`landlord_caretaker_id`) REFERENCES `Landlord_caretaker_info` (`landlord_caretaker_id`),
  CONSTRAINT `dorm_chk_1` CHECK ((`dorm_max_rate` >= `dorm_min_rate`))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Dorm`
--

LOCK TABLES `Dorm` WRITE;
/*!40000 ALTER TABLE `Dorm` DISABLE KEYS */;
INSERT INTO `Dorm` VALUES (1,'Sample Dorm',4000.00,7000.00,NULL,2,1,0.00,1,1,NULL,NULL),(2,'Jaxx Dormitory',6500.00,6500.00,NULL,2,0,0.00,2,2,NULL,NULL),(3,'Silva Dormitory',1225.00,1225.00,NULL,1,0,1500.00,3,3,'09919504507',NULL);
/*!40000 ALTER TABLE `Dorm` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dorm_amenities`
--

DROP TABLE IF EXISTS `dorm_amenities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dorm_amenities` (
  `dorm_id` int NOT NULL,
  `amenity_id` int NOT NULL,
  PRIMARY KEY (`dorm_id`,`amenity_id`),
  KEY `amenity_id` (`amenity_id`),
  CONSTRAINT `dorm_amenities_ibfk_1` FOREIGN KEY (`dorm_id`) REFERENCES `Dorm` (`dorm_id`),
  CONSTRAINT `dorm_amenities_ibfk_2` FOREIGN KEY (`amenity_id`) REFERENCES `amenities` (`amenity_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dorm_amenities`
--

LOCK TABLES `dorm_amenities` WRITE;
/*!40000 ALTER TABLE `dorm_amenities` DISABLE KEYS */;
INSERT INTO `dorm_amenities` VALUES (1,1),(2,1),(3,1),(2,2),(2,3),(3,3),(3,5),(3,6),(2,9),(1,10),(2,10),(3,10),(3,11);
/*!40000 ALTER TABLE `dorm_amenities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dorm_bed_types`
--

DROP TABLE IF EXISTS `dorm_bed_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dorm_bed_types` (
  `dorm_id` int NOT NULL,
  `bed_type_id` int NOT NULL,
  PRIMARY KEY (`dorm_id`,`bed_type_id`),
  KEY `bed_type_id` (`bed_type_id`),
  CONSTRAINT `dorm_bed_types_ibfk_1` FOREIGN KEY (`dorm_id`) REFERENCES `Dorm` (`dorm_id`),
  CONSTRAINT `dorm_bed_types_ibfk_2` FOREIGN KEY (`bed_type_id`) REFERENCES `bed_types` (`bed_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dorm_bed_types`
--

LOCK TABLES `dorm_bed_types` WRITE;
/*!40000 ALTER TABLE `dorm_bed_types` DISABLE KEYS */;
INSERT INTO `dorm_bed_types` VALUES (1,1),(2,1),(3,1),(1,2),(3,2),(2,3);
/*!40000 ALTER TABLE `dorm_bed_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dorm_images`
--

DROP TABLE IF EXISTS `dorm_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dorm_images` (
  `dorm_image_id` int NOT NULL AUTO_INCREMENT,
  `dorm_id` int NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `is_cover` tinyint(1) NOT NULL DEFAULT '0',
  `uploaded_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`dorm_image_id`),
  KEY `dorm_id` (`dorm_id`),
  CONSTRAINT `dorm_images_ibfk_1` FOREIGN KEY (`dorm_id`) REFERENCES `Dorm` (`dorm_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dorm_images`
--

LOCK TABLES `dorm_images` WRITE;
/*!40000 ALTER TABLE `dorm_images` DISABLE KEYS */;
/*!40000 ALTER TABLE `dorm_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dorm_policies`
--

DROP TABLE IF EXISTS `dorm_policies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dorm_policies` (
  `dorm_id` int NOT NULL,
  `dormer_type_id` int NOT NULL,
  `curfew_id` int NOT NULL,
  `visitor_policy_id` int NOT NULL,
  `room_cooking_policy_id` int NOT NULL,
  `min_stay_id` int NOT NULL,
  `pets_allowed` enum('Yes','No') NOT NULL,
  PRIMARY KEY (`dorm_id`),
  KEY `dormer_type_id` (`dormer_type_id`),
  KEY `curfew_id` (`curfew_id`),
  KEY `visitor_policy_id` (`visitor_policy_id`),
  KEY `room_cooking_policy_id` (`room_cooking_policy_id`),
  KEY `min_stay_id` (`min_stay_id`),
  CONSTRAINT `dorm_policies_ibfk_1` FOREIGN KEY (`dorm_id`) REFERENCES `Dorm` (`dorm_id`),
  CONSTRAINT `dorm_policies_ibfk_2` FOREIGN KEY (`dormer_type_id`) REFERENCES `dormer_type` (`dormer_type_id`),
  CONSTRAINT `dorm_policies_ibfk_3` FOREIGN KEY (`curfew_id`) REFERENCES `curfew_policy` (`curfew_id`),
  CONSTRAINT `dorm_policies_ibfk_4` FOREIGN KEY (`visitor_policy_id`) REFERENCES `visitor_policy` (`visitor_policy_id`),
  CONSTRAINT `dorm_policies_ibfk_5` FOREIGN KEY (`room_cooking_policy_id`) REFERENCES `room_cooking_policy` (`room_cooking_policy_id`),
  CONSTRAINT `dorm_policies_ibfk_6` FOREIGN KEY (`min_stay_id`) REFERENCES `min_stay_policy` (`min_stay_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dorm_policies`
--

LOCK TABLES `dorm_policies` WRITE;
/*!40000 ALTER TABLE `dorm_policies` DISABLE KEYS */;
INSERT INTO `dorm_policies` VALUES (1,3,1,1,1,2,'No'),(2,3,3,4,4,3,'No'),(3,3,1,3,1,2,'Yes');
/*!40000 ALTER TABLE `dorm_policies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dorm_rate_inclusions`
--

DROP TABLE IF EXISTS `dorm_rate_inclusions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dorm_rate_inclusions` (
  `dorm_id` int NOT NULL,
  `rate_inclusion_id` int NOT NULL,
  PRIMARY KEY (`dorm_id`,`rate_inclusion_id`),
  KEY `rate_inclusion_id` (`rate_inclusion_id`),
  CONSTRAINT `dorm_rate_inclusions_ibfk_1` FOREIGN KEY (`dorm_id`) REFERENCES `Dorm` (`dorm_id`),
  CONSTRAINT `dorm_rate_inclusions_ibfk_2` FOREIGN KEY (`rate_inclusion_id`) REFERENCES `monthly_rate_inclusions` (`rate_inclusion_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dorm_rate_inclusions`
--

LOCK TABLES `dorm_rate_inclusions` WRITE;
/*!40000 ALTER TABLE `dorm_rate_inclusions` DISABLE KEYS */;
INSERT INTO `dorm_rate_inclusions` VALUES (1,1),(1,3),(2,4),(3,4);
/*!40000 ALTER TABLE `dorm_rate_inclusions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dorm_room_types`
--

DROP TABLE IF EXISTS `dorm_room_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dorm_room_types` (
  `dorm_id` int NOT NULL,
  `roomtype_id` int NOT NULL,
  PRIMARY KEY (`dorm_id`,`roomtype_id`),
  KEY `roomtype_id` (`roomtype_id`),
  CONSTRAINT `dorm_room_types_ibfk_1` FOREIGN KEY (`dorm_id`) REFERENCES `Dorm` (`dorm_id`),
  CONSTRAINT `dorm_room_types_ibfk_2` FOREIGN KEY (`roomtype_id`) REFERENCES `room_types` (`roomtype_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dorm_room_types`
--

LOCK TABLES `dorm_room_types` WRITE;
/*!40000 ALTER TABLE `dorm_room_types` DISABLE KEYS */;
INSERT INTO `dorm_room_types` VALUES (1,1),(2,1),(1,2),(3,4),(3,5);
/*!40000 ALTER TABLE `dorm_room_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dorm_safety_features`
--

DROP TABLE IF EXISTS `dorm_safety_features`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dorm_safety_features` (
  `dorm_id` int NOT NULL,
  `safety_feature_id` int NOT NULL,
  PRIMARY KEY (`dorm_id`,`safety_feature_id`),
  KEY `safety_feature_id` (`safety_feature_id`),
  CONSTRAINT `dorm_safety_features_ibfk_1` FOREIGN KEY (`dorm_id`) REFERENCES `Dorm` (`dorm_id`),
  CONSTRAINT `dorm_safety_features_ibfk_2` FOREIGN KEY (`safety_feature_id`) REFERENCES `safety_features` (`safety_feature_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dorm_safety_features`
--

LOCK TABLES `dorm_safety_features` WRITE;
/*!40000 ALTER TABLE `dorm_safety_features` DISABLE KEYS */;
INSERT INTO `dorm_safety_features` VALUES (1,1),(2,1),(3,1),(2,2),(3,2),(3,3),(1,4),(2,4),(3,4);
/*!40000 ALTER TABLE `dorm_safety_features` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dormer_type`
--

DROP TABLE IF EXISTS `dormer_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dormer_type` (
  `dormer_type_id` int NOT NULL AUTO_INCREMENT,
  `dormer_type` varchar(200) NOT NULL,
  PRIMARY KEY (`dormer_type_id`),
  UNIQUE KEY `dormer_type` (`dormer_type`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dormer_type`
--

LOCK TABLES `dormer_type` WRITE;
/*!40000 ALTER TABLE `dormer_type` DISABLE KEYS */;
INSERT INTO `dormer_type` VALUES (3,'Co-ed'),(1,'Female only'),(2,'Male only');
/*!40000 ALTER TABLE `dormer_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dormlocation`
--

DROP TABLE IF EXISTS `dormlocation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dormlocation` (
  `dormlocation_id` int NOT NULL AUTO_INCREMENT,
  `street` varchar(300) DEFAULT NULL,
  `purok` varchar(300) DEFAULT NULL,
  `sitio` varchar(300) DEFAULT NULL,
  `barangay` varchar(300) NOT NULL,
  `city` varchar(300) NOT NULL,
  `landmark` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`dormlocation_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dormlocation`
--

LOCK TABLES `dormlocation` WRITE;
/*!40000 ALTER TABLE `dormlocation` DISABLE KEYS */;
INSERT INTO `dormlocation` VALUES (1,NULL,'Purok 5',NULL,'Mintal','Davao City','Near the public market'),(2,NULL,NULL,'Basak','Mintal','Davao City','near Peniel'),(3,NULL,NULL,'Basak','Mintal','Davao City','1 Tricycle ride from UP admin');
/*!40000 ALTER TABLE `dormlocation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Landlord_caretaker_info`
--

DROP TABLE IF EXISTS `Landlord_caretaker_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Landlord_caretaker_info` (
  `landlord_caretaker_id` int NOT NULL AUTO_INCREMENT,
  `landlord_caretaker_firstname` varchar(75) NOT NULL,
  `landlord_caretaker_lastname` varchar(75) NOT NULL,
  `landlord_caretaker_socmed` varchar(500) DEFAULT NULL,
  `role_id` int NOT NULL,
  `consent_to_display` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`landlord_caretaker_id`),
  KEY `fk_role` (`role_id`),
  CONSTRAINT `fk_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Landlord_caretaker_info`
--

LOCK TABLES `Landlord_caretaker_info` WRITE;
/*!40000 ALTER TABLE `Landlord_caretaker_info` DISABLE KEYS */;
INSERT INTO `Landlord_caretaker_info` VALUES (1,'Maria','Santos','https://facebook.com/example',3,0),(2,'Shirly','Daeser',NULL,1,1),(3,'Manikoi','Fernandez',NULL,3,1);
/*!40000 ALTER TABLE `Landlord_caretaker_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `min_stay_policy`
--

DROP TABLE IF EXISTS `min_stay_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `min_stay_policy` (
  `min_stay_id` int NOT NULL AUTO_INCREMENT,
  `min_stay_type` varchar(150) NOT NULL,
  PRIMARY KEY (`min_stay_id`),
  UNIQUE KEY `min_stay_type` (`min_stay_type`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `min_stay_policy`
--

LOCK TABLES `min_stay_policy` WRITE;
/*!40000 ALTER TABLE `min_stay_policy` DISABLE KEYS */;
INSERT INTO `min_stay_policy` VALUES (3,'1 academic year (10-12 months)'),(2,'1 semester (5-6 months)'),(1,'No minimum stay (month-to-month)'),(4,'Other');
/*!40000 ALTER TABLE `min_stay_policy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `monthly_rate_inclusions`
--

DROP TABLE IF EXISTS `monthly_rate_inclusions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `monthly_rate_inclusions` (
  `rate_inclusion_id` int NOT NULL AUTO_INCREMENT,
  `rate_inclusion_type` varchar(300) NOT NULL,
  PRIMARY KEY (`rate_inclusion_id`),
  UNIQUE KEY `rate_inclusion_type` (`rate_inclusion_type`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `monthly_rate_inclusions`
--

LOCK TABLES `monthly_rate_inclusions` WRITE;
/*!40000 ALTER TABLE `monthly_rate_inclusions` DISABLE KEYS */;
INSERT INTO `monthly_rate_inclusions` VALUES (2,'Electricity'),(4,'None (utilities metered or billed separately)'),(3,'Water'),(1,'Wifi/Internet');
/*!40000 ALTER TABLE `monthly_rate_inclusions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rate_charge_type`
--

DROP TABLE IF EXISTS `rate_charge_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rate_charge_type` (
  `rate_charge_type_id` int NOT NULL AUTO_INCREMENT,
  `rate_charge_type_name` varchar(150) NOT NULL,
  PRIMARY KEY (`rate_charge_type_id`),
  UNIQUE KEY `rate_charge_type_name` (`rate_charge_type_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rate_charge_type`
--

LOCK TABLES `rate_charge_type` WRITE;
/*!40000 ALTER TABLE `rate_charge_type` DISABLE KEYS */;
INSERT INTO `rate_charge_type` VALUES (3,'Both, depending on the room'),(4,'Other'),(1,'Per person (bedspace / per head)'),(2,'Per room (split among occupants)');
/*!40000 ALTER TABLE `rate_charge_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `dorm_id` int NOT NULL,
  `user_id` int NOT NULL,
  `rating` tinyint NOT NULL,
  `comment` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`review_id`),
  UNIQUE KEY `dorm_id` (`dorm_id`,`user_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`dorm_id`) REFERENCES `Dorm` (`dorm_id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `role_name` varchar(50) NOT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_name` (`role_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (3,'Caretaker'),(1,'Landlord'),(4,'Manager'),(2,'Owner');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_cooking_policy`
--

DROP TABLE IF EXISTS `room_cooking_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_cooking_policy` (
  `room_cooking_policy_id` int NOT NULL AUTO_INCREMENT,
  `room_cook_policy` varchar(250) NOT NULL,
  PRIMARY KEY (`room_cooking_policy_id`),
  UNIQUE KEY `room_cook_policy` (`room_cook_policy`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_cooking_policy`
--

LOCK TABLES `room_cooking_policy` WRITE;
/*!40000 ALTER TABLE `room_cooking_policy` DISABLE KEYS */;
INSERT INTO `room_cooking_policy` VALUES (1,'Inside the rooms'),(3,'Light cooking / reheating only (e.g., rice cooker, electric kettle)'),(4,'No cooking allowed'),(2,'Shared / common kitchen only');
/*!40000 ALTER TABLE `room_cooking_policy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_types`
--

DROP TABLE IF EXISTS `room_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_types` (
  `roomtype_id` int NOT NULL AUTO_INCREMENT,
  `roomtype_name` varchar(75) NOT NULL,
  PRIMARY KEY (`roomtype_id`),
  UNIQUE KEY `roomtype_name` (`roomtype_name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_types`
--

LOCK TABLES `room_types` WRITE;
/*!40000 ALTER TABLE `room_types` DISABLE KEYS */;
INSERT INTO `room_types` VALUES (5,'Bedspace / Dormitory style'),(2,'Double room (2 persons)'),(4,'Quad room (4 persons)'),(1,'Single'),(6,'Studio / Apartment unit'),(3,'Triple room (3 persons)');
/*!40000 ALTER TABLE `room_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `safety_features`
--

DROP TABLE IF EXISTS `safety_features`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `safety_features` (
  `safety_feature_id` int NOT NULL AUTO_INCREMENT,
  `safety_feature_name` varchar(100) NOT NULL,
  PRIMARY KEY (`safety_feature_id`),
  UNIQUE KEY `safety_feature_name` (`safety_feature_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `safety_features`
--

LOCK TABLES `safety_features` WRITE;
/*!40000 ALTER TABLE `safety_features` DISABLE KEYS */;
INSERT INTO `safety_features` VALUES (1,'CCTV'),(3,'Fire extinguisher'),(2,'Gated / fenced compound'),(4,'On-site caretaker / guard');
/*!40000 ALTER TABLE `safety_features` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `saved_dorms`
--

DROP TABLE IF EXISTS `saved_dorms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `saved_dorms` (
  `user_id` int NOT NULL,
  `dorm_id` int NOT NULL,
  `saved_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`,`dorm_id`),
  KEY `dorm_id` (`dorm_id`),
  CONSTRAINT `saved_dorms_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `saved_dorms_ibfk_2` FOREIGN KEY (`dorm_id`) REFERENCES `Dorm` (`dorm_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `saved_dorms`
--

LOCK TABLES `saved_dorms` WRITE;
/*!40000 ALTER TABLE `saved_dorms` DISABLE KEYS */;
/*!40000 ALTER TABLE `saved_dorms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `user_role` enum('admin','user') NOT NULL DEFAULT 'user',
  `is_verified` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `verification_requests`
--

DROP TABLE IF EXISTS `verification_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `verification_requests` (
  `request_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `proof_document` varchar(255) NOT NULL,
  `notes` text,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `reviewed_by` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`request_id`),
  KEY `user_id` (`user_id`),
  KEY `reviewed_by` (`reviewed_by`),
  CONSTRAINT `verification_requests_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `verification_requests_ibfk_2` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `verification_requests`
--

LOCK TABLES `verification_requests` WRITE;
/*!40000 ALTER TABLE `verification_requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `verification_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visitor_policy`
--

DROP TABLE IF EXISTS `visitor_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visitor_policy` (
  `visitor_policy_id` int NOT NULL AUTO_INCREMENT,
  `visitor_policy_type` varchar(300) NOT NULL,
  PRIMARY KEY (`visitor_policy_id`),
  UNIQUE KEY `visitor_policy_type` (`visitor_policy_type`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visitor_policy`
--

LOCK TABLES `visitor_policy` WRITE;
/*!40000 ALTER TABLE `visitor_policy` DISABLE KEYS */;
INSERT INTO `visitor_policy` VALUES (1,'Anytime'),(2,'Daytime / specific hours only'),(4,'Immediate family / parents only'),(5,'No visitors allowed'),(3,'Not in the rooms');
/*!40000 ALTER TABLE `visitor_policy` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-05 11:01:33
