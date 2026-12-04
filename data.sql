-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: ecom037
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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` binary(16) NOT NULL,
  `admin_username` varchar(50) NOT NULL,
  `admin_useremail` varchar(50) NOT NULL,
  `admin_userpassword` varbinary(255) NOT NULL,
  `admin_useraddress` tinytext NOT NULL,
  `admin_profile_image` varchar(20) DEFAULT NULL,
  `admin_phone_no` varchar(12) DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  `account_status` enum('active','inactive') DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `admin_useremail` (`admin_useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary 'x¡ò\‰Ø\Ò•\Ë\«œµúπ','Durgasumanth','durgasumanthdammalapati@gmail.com',_binary '$2b$12$Ag0ntMEGTdt1JKJzrPT8y.G1h6PZ/Qai/y5QumHKSBwNnxBZGL.y.','vijayawada',NULL,NULL,'M2xM8s','2026-11-20 12:27:59','inactive'),(_binary 'p\Ã\»F\Â|\Òâö\Ë\«œµúπ','durga','durgasumanthdammalapati@outlook.com',_binary '$2b$12$MANoMDQsfjf5YrDey4XV3uJT63zIEqJKaAafixHOHNLgn8DPdU1UC','Vijayawada',NULL,NULL,'S7tP0m','2026-11-21 12:58:21','inactive'),(_binary '\Ó&ç$\‰µ\Ò•\Ë\«œµúπ','Durgasumanth','dammalapatidurgasumanth05@gmail.com',_binary '$2b$12$ixD2dQgiz9gx.JpVS8pD4ugDMYtmqOuqL5wxHehkqIISF9C6HoYSy','vijayawada',NULL,NULL,'N9lY1x','2026-11-20 13:17:22','inactive'),(_binary '˚±\—:\„\Ò•\Ë\«œµúπ','Durgasumanth','nanichowdary0503@gmail.com',_binary '$2b$12$A.c4EqvjbGTeAj4vhwzCN.5WrXTgBVhgczJvBE7Alnl01hI5g1xPO','abc vijayawada',NULL,NULL,NULL,NULL,'active');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `cart_id` binary(16) NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  PRIMARY KEY (`cart_id`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `itemname` varchar(255) NOT NULL,
  `item_description` longtext,
  `item_about` longtext,
  `item_price` decimal(20,4) NOT NULL,
  `item_stock` int unsigned DEFAULT '1',
  `item_imagename` varchar(20) NOT NULL,
  `item_category` enum('home_appliences','fashion','toys','Electronis','sports') DEFAULT NULL,
  `added_by` binary(16) NOT NULL,
  PRIMARY KEY (`itemid`),
  UNIQUE KEY `item_imagename` (`item_imagename`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '+@(∂\Á\Œ\ÒÄ\›\N§Üæs','air condit','AIR CONDITIONER','AI Powered Cooling: Advanced AI in this Godrej air conditioner delivers intelligent and efficient cooling for superior comfort in your AC for home.\r\n5-in-1 Convertible: This split AC offers flexible cooling modes from 40% to 110%, ensuring customized performance and energy savings.\r\nHeavy Duty Cooling at 52¬∞C: Experience powerful cooling even in extreme summers with this Godrej inverter AC designed for Indian weather conditions.\r\n5 YEARS COMPREHENSIVE WARRANTY : This Godrej air conditioner comes with 5 year comprehensive warranty with no hidden cost. It covers gas refill charges, technician visit charges and remote replacement cost\r\ni-Sense Technology : Intelligent sensors in this Godrej AC detect room temperature and adjust airflow for precise cooling comfoRT',30000.0000,97,'Z5bR8v.jpg','home_appliences',_binary '˚±\—:\„\Ò•\Ë\«œµúπ'),(_binary 'Ñ¡OM\Á\Õ\ÒÄ\›\N§Üæs','Bat','CRICKET BAT','Handcrafted Willow Bat: This Kookaburra Kahuna Pro 8.1 cricket bat is meticulously handcrafted from premium Kashmir willow for exceptional performance.\r\nOptimal Weight Distribution: The bat features a carefully balanced weight distribution, ensuring optimal power transfer and control during shots.\r\nTextured Grip: The handle is coated with a textured grip, providing a secure and comfortable hold for enhanced grip and swing control.\r\nMassive Sweet Spot: The bat\'s large sweet spot maximises the area for powerful, well-timed strikes, delivering maximum energy transfer.',6969.0000,98,'Y1xD9d.jpg','sports',_binary '˚±\—:\„\Ò•\Ë\«œµúπ'),(_binary '°\’\Á\Œ\ÒÄ\›\N§Üæs','BEN 10 (wa','BEN 10 WATCH','ALIEN PROJECTION FEATURE: Insert the included slide discs into this Omnitrix-inspired watch to project iconic alien images onto any wall or surface for imaginative play.\r\nINCLUDES 2 SLIDE DISCS: Comes with 2 interchangeable discs featuring multiple alien characters, offering endless entertainment and variety during playtime.\r\nOMNITRIX-INSPIRED DESIGN: Styled after the iconic Omnitrix from the beloved series, making it perfect for young fans who want to feel like their favourite alien hero.',123654.0000,99,'Z5gQ3a.jpg','toys',_binary '˚±\—:\„\Ò•\Ë\«œµúπ'),(_binary '\ﬂs\Òª\Á\Õ\ÒÄ\›\N§Üæs','iphone','IPHONE 18 PRO MAX','Four gorgeous colours. One durable design ‚Äî Built to last with an aluminium unibody design featuring colour-matched back glass for a more uniform look.\r\nImmersive pro display ‚Äî A 17.42 cm (6.9‚Ä≥) Super Retina XDR display. Brighter. Better anti-reflection. ProMotion up to 120Hz.\r\nDurable Ceramic Shield. Front and back ‚Äî Built to last with Ceramic Shield back ‚Äî and Ceramic Shield 2 front, with 3x better scratch resistance than iPhone 16 Pro.\r\nUltimate Pro camera system ‚Äî 48MP Fusion Main camera with variable aperture for improved low-light photos and video and impressive depth of field. Custom Pro controls. And 8x optical-quality zoom.\r\n18MP Center Stage front camera ‚Äî Flexible ways to frame your shot. Fit more people in the picture. Front and rear Dual Capture video. And more.',199999.0000,100,'X2mM0m.jpg','Electronis',_binary '˚±\—:\„\Ò•\Ë\«œµúπ');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_details_id` int NOT NULL AUTO_INCREMENT,
  `orderid` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `itemname` longtext,
  `itemprice` decimal(10,2) DEFAULT NULL,
  `itemquantity` int DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `itemcategory` enum('home_appliences','fashion','toys','Electronics','sports','grocery') DEFAULT NULL,
  `itemimage` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`order_details_id`),
  KEY `orderid` (`orderid`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`orderid`) REFERENCES `orders` (`orderid`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,_binary '+@(∂\Á\Œ\ÒÄ\›\N§Üæs','air condit',30000.00,1,30000.00,'home_appliences','Z5bR8v.jpg');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_ordid` varchar(255) DEFAULT NULL,
  `razorpay_paymentid` varchar(255) DEFAULT NULL,
  `grand_total` decimal(20,4) DEFAULT NULL,
  `delivery` int DEFAULT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `sub_total` decimal(20,4) DEFAULT NULL,
  `status` varchar(10) DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `userid` (`userid`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'order_U751K7X9v843gr','pay_U751zW0khrOske',31540.0000,40,1500.00,_binary 'Énx\È\È`\ÒÄ\›\N§Üæs',30000.0000,'paid','2026-12-02 12:01:56');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `userpassword` varbinary(255) NOT NULL,
  `useraddress` tinytext NOT NULL,
  `user_gender` enum('male','female','other') DEFAULT NULL,
  `user_profile_image` varchar(20) DEFAULT NULL,
  `user_phone_no` varchar(12) DEFAULT NULL,
  `otp` char(6) DEFAULT NULL,
  `otp_expiry_time` datetime DEFAULT NULL,
  `account_status` enum('active','inactive') DEFAULT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary 'Énx\È\È`\ÒÄ\›\N§Üæs','Durga','durgasumanthdammalapati@gmail.com',_binary '$2b$12$4tHolTROX/ZLjvLkxnp5FuBQqVtkJNPqPaS.EFe8UmSSWHWBGhqB2','vijayawada',NULL,NULL,NULL,NULL,NULL,'active');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 13:01:17
