-- MySQL dump 10.13  Distrib 8.0.43, for Linux (x86_64)
--
-- Host: localhost    Database: nishgrid
-- ------------------------------------------------------
-- Server version	8.0.43-0ubuntu0.24.04.1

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
-- Table structure for table `attendance_logs`
--

DROP TABLE IF EXISTS `attendance_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance_logs` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `check_in_time` time(6) DEFAULT NULL,
  `check_out_time` time(6) DEFAULT NULL,
  `date` date NOT NULL,
  `present_status` varchar(255) DEFAULT NULL,
  `working_hours` decimal(38,2) DEFAULT NULL,
  `employee_code` varchar(255) NOT NULL,
  PRIMARY KEY (`log_id`),
  KEY `FK4ql0acibmy36j4hkk4gks7g91` (`employee_code`),
  CONSTRAINT `FK4ql0acibmy36j4hkk4gks7g91` FOREIGN KEY (`employee_code`) REFERENCES `employee_master` (`employee_code`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance_logs`
--

LOCK TABLES `attendance_logs` WRITE;
/*!40000 ALTER TABLE `attendance_logs` DISABLE KEYS */;
INSERT INTO `attendance_logs` VALUES (2,'09:00:00.000000','18:00:00.000000','2025-08-07','Present',9.00,'Emp-01'),(3,'09:00:00.000000','18:00:00.000000','2025-08-14','Present',9.00,'Emp-01'),(4,'09:00:00.000000','18:00:00.000000','2025-08-08','Present',9.00,'Emp-01');
/*!40000 ALTER TABLE `attendance_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `backup_logs`
--

DROP TABLE IF EXISTS `backup_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `backup_logs` (
  `log_id` bigint NOT NULL AUTO_INCREMENT,
  `action_type` enum('Export','Import','Auto_Backup') NOT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `file_size` bigint DEFAULT NULL,
  `performed_at` datetime(6) DEFAULT NULL,
  `performed_by` varchar(255) DEFAULT NULL,
  `remarks` tinytext,
  `status` enum('Success','Failed') NOT NULL,
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `backup_logs`
--

LOCK TABLES `backup_logs` WRITE;
/*!40000 ALTER TABLE `backup_logs` DISABLE KEYS */;
INSERT INTO `backup_logs` VALUES (8,'Export','erp_backup_20250905_071033.xlsx',0,'2025-09-05 05:10:35.507569','admin','Database exported to Excel successfully.','Success'),(9,'Export','erp_backup_20250905_115845.sql.zip',138360,'2025-09-05 09:58:46.553922','admin','Database exported successfully.','Success'),(10,'Export','erp_backup_20250905_115850.xlsx',0,'2025-09-05 09:58:51.032537','admin','Database exported to Excel successfully.','Success'),(11,'Export','erp_backup_20250905_144624.xlsx',0,'2025-09-05 12:46:24.937726','admin','Database exported to Excel successfully.','Success'),(12,'Export','erp_backup_20250905_144648.sql.zip',138779,'2025-09-05 12:46:49.708206','admin','Database exported successfully.','Success'),(13,'Export','erp_backup_20250906_061637.xlsx',0,'2025-09-06 04:16:38.002134','admin','Database exported to Excel successfully.','Success'),(14,'Export','erp_backup_20250906_061643.sql.zip',139058,'2025-09-06 04:16:44.454167','admin','Database exported successfully.','Success'),(15,'Export','erp_backup_20250906_063029.xlsx',0,'2025-09-06 04:30:30.111680','admin','Database exported to Excel successfully.','Success'),(16,'Export','erp_backup_20250906_063312.xlsx',0,'2025-09-06 04:33:12.419191','admin','Database exported to Excel successfully.','Success'),(17,'Export','erp_backup_20250906_063444.sql.zip',139477,'2025-09-06 04:34:45.580148','admin','Database exported successfully.','Success'),(18,'Export','erp_backup_20250906_064917.xlsx',0,'2025-09-06 04:49:20.172379','admin','Database exported to Excel successfully.','Success'),(19,'Export','erp_backup_20250906_112658.xlsx',0,'2025-09-06 09:27:01.159927','admin','Database exported to Excel successfully.','Success'),(20,'Export','erp_backup_20250906_184838.xlsx',0,'2025-09-06 16:48:40.567005','admin','Database exported to Excel successfully.','Success'),(21,'Export','erp_backup_20250917_122957.xlsx',0,'2025-09-17 10:29:58.824669','admin','Database exported to Excel successfully.','Success');
/*!40000 ALTER TABLE `backup_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bank_details`
--

DROP TABLE IF EXISTS `bank_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bank_details` (
  `bank_id` bigint NOT NULL AUTO_INCREMENT,
  `account_name` varchar(255) NOT NULL,
  `account_number` varchar(255) NOT NULL,
  `bank_name` varchar(255) NOT NULL,
  `branch_name` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `ifsc_code` varchar(255) NOT NULL,
  `qr_code_path` varchar(255) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`bank_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bank_details`
--

LOCK TABLES `bank_details` WRITE;
/*!40000 ALTER TABLE `bank_details` DISABLE KEYS */;
INSERT INTO `bank_details` VALUES (2,'Rameshwar Prasad','5302739306','Central Bank Of India','Sahupokhar','2025-09-18 10:54:36.823381','CBIN282211','5e052ade-95f6-4622-bc27-e5a41a01a7c6.png','Active','2025-09-18 10:54:36.823534');
/*!40000 ALTER TABLE `bank_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `barcode_generation`
--

DROP TABLE IF EXISTS `barcode_generation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `barcode_generation` (
  `generation_id` bigint NOT NULL AUTO_INCREMENT,
  `barcode_value` varchar(50) NOT NULL,
  `created_for` enum('purchase','stock','repair','exchange') NOT NULL,
  `generated_at` datetime DEFAULT NULL,
  `hsn_code` varchar(10) DEFAULT NULL,
  `item_id` bigint DEFAULT NULL,
  `item_type` enum('gold_jewellery','coin','diamond','silver','accessory') NOT NULL,
  `linked_transaction_id` bigint DEFAULT NULL,
  `location_id` bigint DEFAULT NULL,
  `making_charge` decimal(10,2) DEFAULT NULL,
  `print_status` enum('pending','printed') DEFAULT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `purchase_rate` decimal(10,2) DEFAULT NULL,
  `purity` varchar(10) DEFAULT NULL,
  `remarks` tinytext,
  `status` enum('active','used','archived','damaged') DEFAULT NULL,
  `stone_charge` decimal(10,2) DEFAULT NULL,
  `weight` decimal(10,3) DEFAULT NULL,
  `generated_by` int DEFAULT NULL,
  PRIMARY KEY (`generation_id`),
  UNIQUE KEY `UK_7abtj9nn6ijt5jvrcovb3fm52` (`barcode_value`),
  KEY `FKe878r27l7w3l9e8p3cycgtl30` (`generated_by`),
  CONSTRAINT `FKe878r27l7w3l9e8p3cycgtl30` FOREIGN KEY (`generated_by`) REFERENCES `employee_master` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `barcode_generation`
--

LOCK TABLES `barcode_generation` WRITE;
/*!40000 ALTER TABLE `barcode_generation` DISABLE KEYS */;
INSERT INTO `barcode_generation` VALUES (1,'ITM1756805475590552','stock','2025-09-02 09:31:16','7113',101,'gold_jewellery',2025001,1,550.50,'pending','22K Gold Chain',6500.00,'916','New arrival for festival season.','active',0.00,10.500,4),(2,'ITM1756876231296254','stock','2025-09-03 05:10:31','212',111,'diamond',112,1,500.00,'pending','22',121.00,'916','sdf','active',111.00,112.000,4),(3,'ITM1756878004996965','purchase','2025-09-03 05:40:05','7113',111,'gold_jewellery',121,1,222.00,'pending','22',65000.00,'916','sd','active',222.00,1200.000,4),(4,'ITM1756878299616187','purchase','2025-09-03 05:45:00','7113',111,'coin',1,1,200.00,'pending','22',6500.00,'916','as','active',112.00,111.000,4),(5,'ITM1756878420139302','purchase','2025-09-03 05:47:00','7113',111,'coin',1,1,111.00,'pending','22',65000.00,'916','sdd','active',11.00,1050.000,4),(6,'ITM1756878555696375','purchase','2025-09-03 05:49:16','7113',111,'coin',1,1,111.00,'pending','22',65000.00,'916','sdd','active',11.00,1050.000,4),(7,'ITM1756878562419411','purchase','2025-09-03 05:49:22','7113',111,'coin',1,1,111.00,'pending','22',65000.00,'916','sdd','active',11.00,1050.000,4),(8,'ITM1756878871607695','purchase','2025-09-03 05:54:32','7113',11,'coin',1,1,222.00,'pending','22',1221.00,'916','sdf','active',11.00,1055.000,4),(9,'ITM1756879746054897','purchase','2025-09-03 06:09:06','7113',11,'gold_jewellery',11,1,11.00,'pending','22',6500.00,'916','sd','active',111.00,111.000,4),(10,'ITM1756879928844893','purchase','2025-09-03 06:12:09','7113',11,'coin',11,1,441.00,'pending','ring',6500.00,'916','df','active',11.00,121.000,4),(11,'ITM1756880092379917','stock','2025-09-03 06:14:52','7113',101,'gold_jewellery',2025001,1,550.50,'pending','22K Gold Chain',6500.00,'916','New arrival for festival season.','active',0.00,10.500,4),(12,'ITM1756880093871853','stock','2025-09-03 06:14:54','7113',101,'gold_jewellery',2025001,1,550.50,'pending','22K Gold Chain',6500.00,'916','New arrival for festival season.','active',0.00,10.500,4),(13,'ITM1756889773816765','purchase','2025-09-03 08:56:14','711',11,'gold_jewellery',11,1,111.00,'pending','22',111.00,'916','sdf','active',1.00,12.000,4),(14,'ITM1756903535936752','stock','2025-09-03 12:45:36','7113',1011,'coin',9999,1,550.00,'pending','22',65000.00,'916','sdfs','active',190.00,11.000,4);
/*!40000 ALTER TABLE `barcode_generation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `barcode_tracking`
--

DROP TABLE IF EXISTS `barcode_tracking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `barcode_tracking` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `barcode_no` varchar(255) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `scanned_by` varchar(255) DEFAULT NULL,
  `weight` decimal(38,2) DEFAULT NULL,
  `grn_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_hkkyg4otk99hcxxpay4iu2mkd` (`barcode_no`),
  KEY `FKcajnem8ko49lerycse510kxw1` (`grn_id`),
  CONSTRAINT `FKcajnem8ko49lerycse510kxw1` FOREIGN KEY (`grn_id`) REFERENCES `grn` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `barcode_tracking`
--

LOCK TABLES `barcode_tracking` WRITE;
/*!40000 ALTER TABLE `barcode_tracking` DISABLE KEYS */;
INSERT INTO `barcode_tracking` VALUES (1,'BC10001','Gold Ring 2.5g','admin',2.50,4),(2,'BC10002','Silver Coin 50g','admin',50.00,4),(5,'BC100011','Gold Ring 2.5g','admin',2.50,5),(6,'BC100021','Silver Coin 50g','admin',50.00,5);
/*!40000 ALTER TABLE `barcode_tracking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cancelled_expense_log`
--

DROP TABLE IF EXISTS `cancelled_expense_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cancelled_expense_log` (
  `log_id` bigint NOT NULL AUTO_INCREMENT,
  `cancel_reason` tinytext,
  `cancelled_by` varchar(255) DEFAULT NULL,
  `cancelled_on` datetime(6) DEFAULT NULL,
  `expense_category` varchar(255) DEFAULT NULL,
  `old_amount` decimal(38,2) DEFAULT NULL,
  `expense_id` bigint NOT NULL,
  PRIMARY KEY (`log_id`),
  KEY `FKmj3rugoavcpe0akydm39seo7y` (`expense_id`),
  CONSTRAINT `FKmj3rugoavcpe0akydm39seo7y` FOREIGN KEY (`expense_id`) REFERENCES `other_expenses` (`expense_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cancelled_expense_log`
--

LOCK TABLES `cancelled_expense_log` WRITE;
/*!40000 ALTER TABLE `cancelled_expense_log` DISABLE KEYS */;
INSERT INTO `cancelled_expense_log` VALUES (1,'normal','admin','2025-08-23 09:35:05.091449','rent',1000.00,8),(2,'personal','admin','2025-08-23 09:38:30.384041','a',5000.00,11),(3,'nothing','admin','2025-08-23 09:53:14.932481','a',5000.00,11),(4,'issue','admin','2025-08-23 09:58:17.410547','a',5000.00,11),(5,'rejected','admin','2025-08-23 09:58:35.554503','rent',1000.00,8),(6,'ppp','admin','2025-08-23 09:59:05.088374','rrreeennnt',11111111.00,10),(7,'money isse','admin','2025-08-25 12:23:38.827490','rrreeennnt',11111111.00,10);
/*!40000 ALTER TABLE `cancelled_expense_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `client_details_form`
--

DROP TABLE IF EXISTS `client_details_form`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `client_details_form` (
  `id` int NOT NULL AUTO_INCREMENT,
  `address` varchar(255) DEFAULT NULL,
  `admin_account_locked` bit(1) DEFAULT NULL,
  `admin_failed_attempts` int DEFAULT NULL,
  `admin_password` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `company_type` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `email_address` varchar(255) DEFAULT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `gst_number` varchar(255) DEFAULT NULL,
  `last_login` date DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `mobile_number` bigint NOT NULL,
  `pincode` int NOT NULL,
  `state` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_bc0lh1nbpo75dia3yjy32u3kx` (`email_address`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client_details_form`
--

LOCK TABLES `client_details_form` WRITE;
/*!40000 ALTER TABLE `client_details_form` DISABLE KEYS */;
INSERT INTO `client_details_form` VALUES (12,'DF',_binary '\0',0,'$2a$10$HHtf/SAWIuDCplCEVF3zR.4g1tymonxjMlcOy4HmmkiRJX7xKHqia','Arasarlapadu','NishGrid Pvt Ltd','SERVICE','India','john.doe@nishgrid.com','John Doe','GST1234567890',NULL,'favicon.png',1234567890,507164,'Telangana'),(13,'asdf',_binary '\0',0,'$2a$10$tzW/t.E30ZlMERR593puR.lRlDVjnqPtcZJXxo4rc2AhUCL4U78mW','Arasarlapadu','Rameshwar Prasad Gupta & Sons','service','India','rameshwarprasad@gmail.com','Rameshwar Prasad','GSTIN54321',NULL,'calender.jpg',1234567890,507164,'Telangana');
/*!40000 ALTER TABLE `client_details_form` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `client_photo`
--

DROP TABLE IF EXISTS `client_photo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `client_photo` (
  `id` int NOT NULL AUTO_INCREMENT,
  `unique_id` varchar(255) NOT NULL,
  `photo` longblob,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_id` (`unique_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client_photo`
--

LOCK TABLES `client_photo` WRITE;
/*!40000 ALTER TABLE `client_photo` DISABLE KEYS */;
INSERT INTO `client_photo` VALUES (1,'52f4c43d-0e21-49d1-bb34-a4134f8b3080',_binary 'ˇ\ÿˇ\‡\0JFIF\0\0\0\0\0\0ˇ\€\0Ñ\0	\Z\Z\Z\Z( \Z%!1\"%)+...383-7(-.+\n\n\n\r\Z-%%-+----/--------------0----------------------------ˇ¿\0\0∑\"\0ˇ\ƒ\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0ˇ\ƒ\0I\0\0\0\0\0!1AQq\"2aÅë°\—BRr±¡#3b≤\·\CÇí¢\¬\“4STì\Ò$sDc\‚ˇ\ƒ\0\0\0\0\0\0\0\0\0\0\0\0\0\0ˇ\ƒ\0*\0\0\0\0\0\0\0!1AQ\"a\qÅ¡2\Ò#ë±ˇ\⁄\0\0\0?\0∞--ZLy\«h\Ú\ó≤b@\«!\÷`pÑ¿∆í–≥%K\ÂoKt√úçZW-\∆*Zá00¥u`ï>Å_ê3,Jr4\Òeï\∆ é®≤Iiî¡\‡ä\Òg2J∂`q\€¶hˇ\0d\ˆ8`U†Å†--ó0~PÅ°d†a≥F5xs6X\"¿ï°≈†$s40º1ö\Z™[\0	\·ÖbﬂÖ/$\Ë\÷=\"ââí¨hª*z\·6Ä≠ó)õ x\Ï\Ôâr¥o¥›É\Œ\'\÷9&AÇ\‚\rDCìâfT•õâû\”Ωtéîõ:ú£ñ¶X\0s\»D:\¬uz\Zø#\ÔG_ÜøX=\ZQñ\”eJSZìt9Æ\ \Ê`Jÿõ†\·o\∆b€Æ\÷T\¬Zº\”\‘./{c\·\›vµ=D∞íáPº\›ÌáÑZ\√&\'4èGiî&Éy¿E=ª[lí∞3C\“˘«º`;\„\À\Ì∂π≥Mf\Ãw?iâÉ!\Ÿ\\F\—˝:\Ú\»y_Éq§?\ƒF\ƒIìOµ0\◊˘W\Œ3zGYmsIΩ9Ä\ˆSò?ó\⁄b°å!1ºq\∆=#7&\«Lm\˘¿\rf¿∆¶eÄH\ËkO\–h]0\√0\¬#à\‹\ÈmFÄ\–÷á#\‘z†\÷˚J=\n\ Y{\Óñ \ˆ14éµNFQvXFê\ÃA\Ïj”æ\"¿\ı°£Ñ-a+	XC\ZzX\"Ib	\nHê	â\Ÿ\nábﬁÅL≥)\ŸN±-m\”9.F˘\‰\Î[ª3Ø\∆\ÏTΩëÜFæj0\"úb\ÿS.πàEYJë&]â\€e_îYJí´ê%MD†∫Xös™\0«™Ñ\·ú++eh\ı\„\âh\0¿\n®ZA\Ï≤\ÂìIåPS0∑±\›Jàû\¬Œ∑@éHΩ\⁄c\ ]≠zÆ\Ïàb`9\Z\√-v©r\«\“:®˚D¶¥\Î]öV(Ø0\ı´\ﬁ\ﬁP\È±]\Z)¡axêµƒÅR˙mÉ[,\Ë\‹bPìºv\Âu§5\Ó\“\ÿKTî:Ö\Ê\Ôl<#=n∂œõŒõ2cÉ\Ìw∞e\›\Z,-≠í\ÊzU∑X,r∫Sïé\È|\Û¸∏\”6\›yIì˚\”\ÙØúb•\“xE,QB\Ê\Ÿil\÷\\⁄ÜöTnNh\\ƒ\ˆò®u$\◊n\⁄\Êa\˜\·å¯∆ë%ã\…mâP\Œ\0ØV\'\0	\‡+bEÜÆ\È4â≈≠~]i\Õ\Ó\–\Ô»É\r\÷\Õ3.\‘\‡ ≥KêãêNëÆ\÷m±h˘á’ß4Km`8\n˘B\Á>-î¸âÖ\‰Ñ_&äAùOOÑHñæ™éœôÑˇ\0Pº\„f}%W%\'ÄÉ.èòvSâãi∂\‘G|6\…i\Â\\$∫^$\ÛL\·|ì} \„\€ \r\ﬁ\–\Ó1—™µj\Ï\…lQß…º)Z1\⁄\ˆz\·!ˇ\0\ A±\rXí\”\ZUW\Ë\Õ\ÏrG\Í¿\„C-¨≥._k u$ÆA Éâ•Té\ÿA¨\…\ÎKúºPüªX8–¨\–^ÑΩ…¨Vc˚U\ıW\ÔR&J∑Knã©\‡¿\ƒ\Òc≤`hZ\ƒeô\0“¥4ﬂ≤\¬B\“\Í.µ\Ï+ë;±\Œ	6icR\0\˜@Q\‹0ÖC≥¶\…\0\n8jåhª\‘jÖa\“f∫\‘+0BEF\„L\·\ˆy%ç;HH,•\0ääç†\ZW∂\0\"ÑÉz3\0Ç\»\”¿ƒ¶ëPX\n-iâ\ıuû4à\Û-\“%c=\’F\‚\·OeA\'∫&ác••4çq\Í4\∆>Q<\‡óT\ÂJ\›\√0	&Ω\ÒE7[¨©^LLõ\\ΩU\Ôl|\"ãJÎµ•á—™\À]Ñ∆º[æâ\‰ç\¬ †©¿o1ﬂ¨6Ij\ı,3∏Kñ=t\Êè\ÛFíõ4\÷l\«yâÉ!{@¢¯≈¨>\ƒ\Êk≠˙\ÛL$\…\Ìò•|\‚ö’¨ñôÉù0ØR£ºc\ﬁb-ÉJ]Yà,\Ú¶ó\¬\Û°fN¥ ä≠9ΩZq\√\ÒÜî#ÿü&<q&ßy\Œhò)ìB7≠1GP\«\ %.ÇE\"\òr\Ã1ÓåûHØ%®øF^\–\Òe§u¢\◊híí&\Õ-))un™ÅLD\n≈¶ô—í\’Wò\0©\„≥nq\œ:B≠V]@Ãöa∆¶æ§r¶¥âx\ÈÏßì,ú\0\'Ä¨IK\”\Íë\«ø∞⁄å\≈\Ê(3\Î¶\·\»\Á3\‹8y\∆r\ÃÔ¢ñ5\Ï†M˛≥¬ß\ ∫2XÃì\⁄\¬/\Êh¡ºû&!\ \—w≠<ù\r92\‘\Ì\Œ&9%\'WCqI]R\\•\…ExT¯\ƒ‘ï4\Ùe∑q\ /ìB\\∫iJ4æ\Î\Î∫4Kde\nQ˚\ŸQgî\€tø&\ÏÖM\Â4#\«|C˝6\‰\–(qãù9aQ>sRP˙F\≈\ÍN{∂@\‰≤˙\Ã~\¬\‘]\„KQ≤jO\»]$%≠ù\\Os5ΩP®\Óíwsõ1\ÌçIqY\œ\«i∞\n`°}\Ê§sB>(óéO…üìcf\»E˛®\Ë\Û\ÈåÄ=\Ã\"(¥\ÚFÄ©\˜MD\\\Íu™\ı°â\ˆ?©b≤\ŒNòE)á§eP\Û•.Ö2\Ê3\—*\ﬁ\‹ÛÑ±Ç·ªö8BA9æLò•H\ \ÍŒôTí\·\‰\œjÕòK,¢\ÎR\’ \”h\€K\ÿ=˘3ƒ¨I\‘I\À\»Lè\Ûæ¸jP&\÷ú⁄∂4b\»—≥§\◊w(\Ó&;\ı6\«0T2ú\r.îc]ùq∂k,ó¿§≤∆°Mv\ÌI§\ız\»+I6\‚%Ø ë¢∫*õ16-Y>ìhíì\\	k,≠Ö/Çr´lX˛Ä\“(∂ÇW0\Zå7{9\ƒ;≥$\ÎD\Œz\ÀTìNJd\ƒ5vt4*‚†ê3¿D{Nüur≤\'Z%\”+\ÛπJö\‰	SN5Ÿú[ì}0™-üI §ß>~÷â≤\‹íÅ±•&R6Qñï\„∫*\'i\\\‹t\¬:\’i\‘(†V+¶»òJT©´\·PFJs°\ \˜`Õºùo≥Rì%\ŒW\È\0X3•\“~B+-ˇ\0\‚%\Ïª3(ØJj\Ì˝\‹{/Fn]îâä\Zî£74ü≥Ü¯º≥(¶\‚¿ì\ÿMb%%\\b\ŸKo\÷\È\Û∞\Â É±\—\ﬁ1\ÒàÑñ&No*(\r\Î•I\'0A$∆öeÅ\Z\ÀZäf\nÀ¢\ÓÄ+,=\„Q\n\“±J\ˆSJ≥\Õ9)\Ì\√\„í\Õhi|ìN<íõ\◊/U;\Ó\‰5\ÌS°$Ø&*	æ\»_\nÑêr¬Çµ1g°πfY\¬p`T\0%\¬îb\Á)®r\DcTWJ\—2\ËIgjbrQªlHI6T$ìP∑∞nT\ÂZskC\«-±uöC<∆õàE\Ê®8≥Pê>\Â\ﬂ)*R˙	aäµ˘\Ã¡!M0¶Cºxú\„\ RæóIßK§µe\»\ıS\rú\"Ü—¨ìëæ¿äsA∑¢01∞“º\ıGI\ÎÄ\»ji∏E\\\›X≤∞yóß\Úﬁ≠n\\&î\≈n\‘Ωh\‰\√√ì\Ê\Õ2ZKâo†U\ÁJW®ñ.˙)hßù±ôØWç6lÄ\Ë˝5á§Z--5\ŸQÇë@/P\Ï8öBX¶Ãï-\"\ÛT\nñ8\”m¸\‡í&êäµËÄΩX›îc&’®˘˚\Z*ud=eï\Õ^\'\ÂVm0ïU\0$\⁄5A Éh€æ4:l\‘\'\ÚÜ\ÿtR\›y§A\œ\"ÉpªH\÷\„\Z∂AXÇ_L\Óµ\⁄\Ô#3ﬂå[8\€ï%íPPâ$íN$ìXïH\Õ\ \€e%JÄâb*-öU,÷•fVk“®Rµæw\≈\Ÿ¸\˜\√k\Î]3\œ\Í1¶sHúé¢hf\Îk3\Ë\ÛÇ\r™\‰¡´\‡6\√\Á\Î≥z≤eØø8|c\Œ+æ4u¸?üå\«\‰4Vª}\˜giíT≥4R\Á\\\È\⁄÷ªmR _åD∞\ÀZ^eΩS@	†4\œ\—UV\‰¬úH\ƒ\‘Rßv\·îf\‡ìˇ\0E©?\À:e¢N\”9∏∞\¬#=™^\…#\˜òòàaÑ\∆\—ƒæˇ\0\ˆf\Ê\…\ﬁGE%ézòIûz\◊gº\"Öåhµ\Î\Œ}ñ}!H•(…π#\“\Ì\»Cûbåo\Ÿ–∫J\œ\Ùá\Ë\∆Kô«¢3¿¸c¢dü\'˘˝=#3®\Ûàí\«ˇ\0∂a˛h“ô∆á,Aå~®†?˚&}\ËæißåãlàóS\Âëjó.É,¯u53Åh)¨\Ùwf`\\∆¶ï4ÇNö=:Q\«¸ª}\Ë≠\‘Yˇ\0¯ßﬂù∂ø¥h\ÁQ˙[7oh\»\Í˙_≥[TöõñQ]ø]0\√l\ˆ\"¶˛¿)èdJ\’QÕ∂\nR©f4>\Ûë\ﬂ\ÛàÇq∑RM\—*∑kÖj∏\“5\…v\Î\◊\ÙâÖk\˜-d\ V£5L∫T\‹45Æ∆†\»\ıEfõ\‰ídöYwçBöΩ.\Z–ù§¸b\√F±\‰T\n] \„º\ﬂ;xE>µV\Ùê3´w\“3\≈nu˚ó1\Õ^U35íXW<n¸\‚fâöC\\2qf˙\ \‰\0$(\Í5à\rh&z±\Ã\ŸÎ∫óÆú∂pâR-SVtπe\…JvÇÇ¯NXíUq\Íá(˚\ÙRz\—wi@1ò(ŒπDi<\Èé	†2\≈â°VE¿\‡ö\Ùv\÷\"ei\›)|Y\ƒs\„Øçg~KπV@%SµÆY∞¶\·J\ÛDq\Êz\‚º\ÍäUE∂ï¨rÕô,\ÛTBçUµV?,`ZV÷ìú≤®P%Å@\0\»“¶õcØ,Ö\Ú≥\›\ÙäIZN¡.∑äJ\„J˛0+^≥X\«E\∆U¿W\‡3\Íà\ˆ-é\ˆÜ*§Å…•T¨\Ùñu’´˚±w.\Õ$[¨\Ë\“\ÂÖDö\Ï\n\n9,°+\\\Œ>∏º•å¢õa)4\›\Á[)-f\0HjSÅ\ƒEG\Îb2ƒ∑g®\0PbNŒîhm≤Aîπ\n±¯¥g\Ïz¶\Œ\Ìiuí\—*Z•⁄íJ´\ﬂ\ÿ9l1è\È\Ò©I¶<≤\„C\ÁÈπßgnºP\0\ﬁ5à-4\œ?ì(Wâ©¿VòaÇöæg[\'\’\ÊK≥Kë|µ\˜*y\˜jWrá¥Gù»∞2[àcR5n›©eJ·≥§{∂GNLå[1ÜG&^iV\Êß\ÚãsDV\Èq@£è\ &\Ë\ˆ\¬8\\tt¶I^ô\˜G\ﬁ;vAÄ˘N~qf})\˜W\ÔD©Sü—ñ\„\∆c°6pS\·€ëå6æò_s\Á≥0SgÀ¢{¯\ˆ\∆_˛J˚Émv\∆\ÿW÷à\»˛ñP]\ÂóXeË≤±-\0<ù\‚kè@\‚uI“≥´`U9¥»åqÆ \Á\›H(ñƒ≥qRï® æ#∏∞≥Nòj\‡`\ (FBÑÆ4\Í¨$\ÀE\⁄™\Z°0©+|≥Äk∆Ω£t`\Ê\Ï€ä¢Ö\÷b˛x\Â(ñÇ\Ë \\M\ÊjäÂìãºF\Ë†1”évc8\–\√\Z-Eˇ\01∑!ñ}!îgHç¢µ-ëÄ\ƒ{\¬\œ\Ëb\«˛H\ı)$rß\Ë\€%\Ã\‘\ÙFy\¬Bijr≠\Õ|ó3èDu\¬\∆Sˇ\0\'˘˝ëÄ’õ$∆ëxOd\ﬂ\0®GK:≤òπóaò@>ô2á.l¨xs\"´Maf†´\Ã\Ÿ\ˆå\“ñJó\râ\rP™9ó\Í9∆Ñµp\«~\Ì\…\—1Z/éù\Èr\ÿ\⁄\ÁPJ*^íØ)&∑@πJ\ÎÇh	1d\Z\⁄f¶.n®ïNë\«g?úQ-4ã¿k0–∑:ä\‡VôP+Q∫\ÒÇdeì,	äYù\√\ﬁ∆ãSuç(@<6\∆u\"\ÙU\Ë.}\"≥&K I™ãµnsR\+≥e)úG¥\Ÿ\Á,\˜d.XK¡ç⁄ìQÅÀ≤4ö≠bWô<¥ƒºBQSP™Hzöa\œS?J\\òƒÇôér∂EEz\‚\Ì\ÚtN\“#Ëô∂ávY\Ì2ZÖ® .u/\\D”∂ÜFñ¿ªR\Òé9ï\√\"¿\È¢\«xcÄ\'≥,D#X\ÊNdò≤\…U&¥#h¶\”\rjV–πjä)\ZlâÇaZ\—JP∑X;¢\≈u¢ü±^\∆¸\"o\Ë\∆/\ \ÚS.*\∆\È\"•∫∂A&\Ë⁄ß(∑B\‰hq•0\ÈA/çΩ°ß*\Ï6å\“\‚t∑!.]*3≠k\n∂≤úªÄ	Y*@9T4√àÅ\Õ\–÷ã87\∆\rCRÑå*q!∫\‡r\‰YÇ´\ŒPçRVãâ®h\˜F?T\Ìtk\Œ\„^Jπz\Á;lô\¬∫%¶ª\ÃZéFN9\ÙÖ|bh)õí~\À\◊\„(|`o°•\ÕwØì?\¬:\\0ø*S]≤\≈5\Âáˇ\0\ZWyá{?\Ìeˇ\0Úäì†Wd\Ïz\‰Ã†\ÌZ\√_W\»?_\"õŸä¯2\÷≈á\◊˛çK\'≤\Ìµ\ÙëtŸñÉ/§?\€5\‰µ_˘\ˆ\≈\’\È\ƒ\ÛL∑\˜f•<Hé]^µˇ\0†Êõ®~p|8} \Áê\—I\◊UfU\Ù`/>≥*ê=ò\⁄Rvá˛˝\—\„\ˆã\’\Œ[è\›>Q\Ë\÷{HIRØW†øpg˘\ÒA$‚ç±Mª≤\“\’e≥Ã•Zp¶\ÂMøΩëd≥\ıìøÅ∫)ˇ\0I¶\Û\„˙A=øèîa≥M|çò9<¨‹Ä\∆P¶æ\‹)\Ùo\ı\ﬂfr∏g\Œ\ƒa\Û-Hh∞úÆß¥CVã\¬\÷\˜-ˇ\0W#∏\ÂéQEß5zM¢`qlU¢ÅC!˛Fù`\«U∑EE∏ªD¥ûô\ı6[•\ˆ…ò\"bj≠\0\Ÿg¡J\Ù&n\"æ0º£V´\∆-\‰ì\ÏJ	tI]Wfª=H•j\„º]\œ/h\’2+i≤∂ µ\Ê8–öSõ∞\·òlé\Ù∂›Ñ@≈ô™≥\Í\«“¨bß0\Ï0ºXl\Î=\ÒU˙Öh\Ÿh±ˇ\0\Ã∂-Z\÷O™`Fu=V\Ïˇ\0∏∏\Õ«¢\\S\ÏÅˇ\0\Û\€V…∂S\¬ˇ\0òµ’ΩIµIõ}ûE(Vh\'0vàh¥}ñ\áh\ˆOtS\…)*d®$\Ï\⁄\È\rZa!‘ä.<®\ˆ@;w\«F\'”∫æ1–ú\€v\n	\Z\\˜D£\Ÿ*N<¨—∑cë≤$i}U§§I*_úkÖ\r96U\Ã\––ïÓàöÉ¨ñY6[ì\'\0¸¨\”tf°rA¢ÉúhY•6\Â[&u•ù¿\Ôpm(ª2L\∆i-\∆\√5Ÿß≤§\‡™êº\‘ú\‘\'\ngî1l∂i|ï,v¿\˜\Õ\“e\Ú|°\ƒ\‹7\ÎÄ\Óã\Õ3=˝ìK\ÙS6UŸ®ytjO8\·ZaZ\Ïâ\”\ÁM4Ωg∞K\ÁTì¶M`N\⁄\ˆ\ƒx\ŸGõKµ-∞µ\∆PB†êå[öiô•;¢˙M™l\]n±4™Ø\À‘ú=ò≠”≤\ÀZß34¶#íñåØ+`∑â+ï*w∆ØG\ÈkO\"=\Z\…\"Rb\„¥1Sê8\‘\ÛÖ\"ì—Å∑\ÿ\'\Ú\≈e\Àb\‹\À\¬Zhp\∆\Í\ÂûÕëw\'WZ\Ûº\‘\“@i^¢®Üin∂ µz¨\¬Q*¢óK\\∆Ñû¯∑M*\ˆîY\”nó5CAù\÷\"¥\ŸX©9$Å$\ \Î+[•^\Ùk@yu¡^Üõnõ√Ø™4VBlîòÍ°¶ fªÜ$T\ÂΩiõ\"|\È\“\∆\Ú\‘b)\\\€3vù\∆4Z\r≠\Õgî% í´q@yÆXëAç\’p¨)¶5EUøX,∑\Ÿ\nµUäõ\’\Ã58TDã¶\∆\Î[ÚëΩö5å\Àé∂\◊B–ôï®\Êø≤ª\ÕcKi\‘\È\ríï?d¸é\ﬂ\Ëû.E\√hIseñì0©\"®]Ø)\∆\Ì(*N;Ü\ÿ\rõU\Á]-7ëd\0^!A \„]£*¯\Õ\Œ’â©å©ÕÜW™<Gî\'iY±~\€\‡Ó™∂}¢\r>ö\‰π\÷M.L©s†KöQRb∏5&µÆ3à,RÆW\≈A†zF9¯\≈u∑Yß∞ª:XWò&ΩÄ•Ï≤âz7Xe≥ÄW\ıhMo]#e^P5$Å%eÖõU-∏\ÍTµG\0®òôf\‘q-vJ\r\ÃU%©\Ók\„µbVâ÷ã`Zô≠∑£|b\ÓFΩZW§®\›t ¯\ZxF#/\„\Ù	ˇ\0\√…†`\Ï\·>ma4å\ı∫≤âBïbÜòûnû\Ë\‹Yˇ\0\ƒ=9:\‘\◊\‚b¥≈®¥«ò®X4\«jd@f-\Ûàn¸óDmM†é+\r\Âdüg¥~ø§\0\Âu\‚∏GzLñ⁄ß\ﬁQ\Û®v0Kî}é\¬<\·?F\À;;âÇ,ñ\ıT\>F\⁄*W\⁄^\r\Ê!Ä\—	\ˆáh\ÚÄ\Õ\— \‡á\Á≤&~é>¨\Áï¯õb¥zìE~\–¸4\›\ˆ&æ¿%hó\Ÿ9º∫\⁄>x\ ux\◊\»\√\’-ã˛õvÅ\Ò§8⁄≠Kùûæ\ÌO¬±[Äµö\÷ßªÊ∞Ç]∞z™{S\ÃC\€M≤˝dñ^5˘Åì¨íè™\›\√\‰a\”\Ù+^¿_µ\‰◊Ä\'\‡L4\⁄\Áîá˛(≥ó¶§¥\‚ß\ $K\“rNS\0\Ì§\Z\Ù\…Dt\≈3B;|\ƒ(\”)Ï∑áúiR\“O_ﬁ¨q\0\Ê\Ò\0¸D\Z\rô\œ\”	πªáú,^õ$ø\Ù\Â˘B¬§%j6ü≥»≤Rd\‘C\ L8ê\röE\Ã\Õp≥∂˘Yø˙\ÂªxÅH≥—öΩfñ9íe)\ÍA^˙E\ JP)Äç⁄≥\Z\ˆ©\”iv¡=±9FY`p8µ| \È¢\Ì≠à≥\Ÿ%uª¥\∆Å@\ÒçÉcî	§±\€\≈\Ãó\’…≤Ñ\…\”-+zkIFYrÇä	ÅVÑíp©=ë\'C\Ë;/¢\ kL˘\’d\»g2-\Œ\"\Í\”\Zúk\Z{vÄY¿cÉ+\·∂\È®´:∑$\Ê	\Ìâw\‡´1ù¢ÉÅ.]\ˆ®°ô´\÷X\„µ{FM\Ùq\Õ4º\‰à\Èúf5\ÓèFë´∂u5\≈b\Œ\Õañãu(©4òíI=§ì\€‹ä¥xFõ∞;[\‰´K\◊P:\Zn±Ncg|j4v§3KA:\◊8Ä¢®èD≠2Vë¸Lôr\€/ìRŒìeµ\≈fΩ,ë@3$Ç ∂y\⁄e\◊\ËÏåÉ|À™Gc\Z¯E\ \ÈP&∂;Iˇ\0á∂IV{D\–\”\÷T\∆P\ƒ])e¬ï$S|[hK({ûhj≥IB\’8ìtT\˜\÷1\”\Ï∫Vt\”.iu\\jj\n\¢\˜tTÆãπc6Öõ0:3QA¢\Ûf\√h;a8∂©±ßOG†<∏Å2\ŒP\Ó\Ÿ\∆\'°™åkÄ¯Dyù.œús≥dB¥h\ÒL\Í7ù)£R]¶\ŒUTUèDRπy\∆\ cÇfµëø\Ú,ß{ë‚±¶6Ïô≠\Z&]T\Ò˘òó\…\nü\Œ\»á\Ëúv\ƒ\·úfP*1N¡\\˙¢cDi†\◊sÄ\Ïxà\ CòS\ƒ\nƒáùL¡p2\»iR>àÕ£%üVú	¸D\Ù]:3&/m~â˛äß*\ˆCgoVgxˇ\0∏v*!z5°z3î˚\√\?\…÷µí\’˝\“+\˜´\·X\Õ∏\œ\¬÷≤Ω$a˘\Î§4\ƒC˝2\Î\ıñyâ\ÿi\‚\∆/OH9ñE~â≤¥îøj\ÔxÉ∫ ôòñ¸B∑\«wBﬂ∞2¥Ã£—ú\0\˜à\4âë˝Üj≠\Ò!\Ã\–Vc˚*{¨\√¬¥\àç´R}Wößen∞¯)\Òä®¯bﬂ¢\–\Ë˘9R˚\Ô\›\"#\Ã\–vs˚2=\◊?\’z\"˛Çú>Æ\”\ÿ\◊\◊\Ó\ﬁ\ﬁFﬁÜÇ\‰\Œá¿ê|!ˇ\0\"˛6≠I9<\≈\„uæK˝]q–¥ë\≈Y~\Îk\ÈKTø¨≥Ω7\›`;\ËDtΩgM™›î?86\Z\Ë;W˙\Èˇ\0#¸\÷:5éœΩªå,=˙ΩûΩ*TI\‰¿Å§FÜB¬òE0\ÈçRL\01Np\\\Z\Á\ÕHã*â!†Å‚Ω¶\”}&†	â±—Ä\“\ÕN#l´:pπ ± «¨cAoûëê\˜™fOùh?fíUz\ÈHø∂k+å+˘\Ôá7\’\r#cj≥\ cSN9¯\Ú\›#`)¢\ÌÖ.Nò\0aBT\⁄j¨ª¡\r˝búfbNf-t≠Øñ\—\Ûî\‚n^∫¡æQè\'çS6\ƒ¿§ÉAÉp\ﬂùôhiÛçæçí&\Ÿ\Â3\nﬁñçF\"™;¢5´C\Ï\\Ωñ¸¸arO±\Ùe\0S\Õdó\Ù\ˆC\ˆ\œ\≈#_m\—@oC\·\Ÿ˝cVI\÷k\‘\È\‡A˚IΩûãmµ±:\ÏVhâ\ÙåZrÄ\∆L\—ag\‘Rî\⁄{\"[\ÁÆ5\›\0Këò4\Í\∆\Z\¬[l^\Í¯;Æ^0åäq\"£\Û∂\n\"˙(Ç\À\€\r+0d¡º\Á∂\÷}ƒè\‚Æ77\∆äÄ=©\«NY¶ÒóóåNêóïn¯|!\‚\’L*a[ì|¬∑f=˘√±ir\‹TÑn∫à\∆\"L\—\Ú±¡á∫∫∞˘ö:^\À\ zç~8¯\√}\Z`\ËÃØΩá∆øb`•\Ë\ˆW8é£Q\Ø\¬R“æ\À\ û\ÏÑqi´ãKØXÀºTCñ⁄ß:é\Ã!à\“Nù9dwè!\„J¶®ØWîJïiÆ\n›ï√∫\Úê\Ù•°;\Èt\˜≠ LéìnSì¡®`Æ\˜∫A\\}•\˜Åà3¨é˙\!áq\ÒÅ~â†˙9£˘ê¯Tx\≈\"Y,\ÿlˇ\0\Ì\Â>êë¨∂°Ä\ı\Ú≤\Ò\Ô5éãﬂ≤u\Ë\ˆ9oÑ<Gï0C\Ô\÷.\Ã\Ë=N}\\À\›p\≈fõaZÉ(@qhIõ\Í8\ŒPäﬂì \ndbX\—\ny8àÆpq\≈\ƒ\Ÿ@é0;Ç3-fÇú\ˆ\…sÄbqº\«u2ß\\YÆØ≈áéﬂå_\À^∏ \€EõW\Â©\≈Wª\œµ≤\Ë˘kíé\Ô8î-\ËÕïa\Âò#\0b*º<LÑ\0≠6pE3àåŒô’ôSÆí∏©ºµÆ£\"1®’ô∞ç,òƒ©4\ÙW\Óy\ƒ\›\…YO^*{b3óNê\√~\Œ¯\ÙUç±\ıó\Û≤)\Ì\Z=7yΩ[;¢îÔ±ôîù∫\Ó\r:º¢MØCï©\\<W\ä;I Ä\’SS\ÂÅ\€Ié\Àvä˛|aå\’Œî¸\ÌàIhqü8x¡%\€–ö+ñ8¯û,vâá\n\Â¯\¬	u\»˛xè(arπ\·\«\œ(@≤\ÿGxà\ÊRˇ\0\÷ \‚á?«æ\Z\‡lÜ \\ë7~c\·\Œ\€F\∆]¯à5\⁄\Â\·è\‚!\»\À\¬A@\ƒ\‡v\“\‚\ˆa[à\«8Bµ9\«\ÃP\¬^µ=x˘|‚êò	ñIg\’+\Óú?öø	≤ë—ô¸Uc\∆&r,r \?#â\ÓÜLC€∏\‡a\Ÿ4Gπ4z∑∫\∆>+Ñ1-¿`A¯¡\»l\Ú\·\ÂXé}\÷\˜Ö~\"±JÖLç\Èk\Ì\„\Â\‰\Â\Ÿ\∆q˝Q\–\Ù=B[C\‘C√åif#°¿\◊\n\‡2©8pà\Â\ƒ%\ÍBlt∂Ñmàœùp;w\”\ÒÖ\"l™j:∑BLeÆu\Áô6b\ZDê\ÜdL„ù¢[) º¥\"ÕÄV8¥Ce$J\n™#K0p\¬$àx~∏åkΩ:&ÄZ$#q\ﬁ e\œd ôÖfÿôkNpäãuÖe\ŸLdj¿≠E|\Û\ﬁ3Ü•C<\ˆ~ã\\n\’N\Ï\◊\ä\€Uàè¨Jèhc¸\√\ÁKfàt5^p€ø∫!\Ï¸\ÌçTÇåå¥òøV\ı\Àyˇ\0\‘Kìolo°$eJ“º*vV.\'\Ë\ƒlG4\Ô\\ªDV\⁄,se\Â\ﬁ1\Ôz\'°\ËQ∫$vye\nRò~™k:÷®J¨Güèdg\Õ^êæ—≥é\Ó\–\"\\Cë8åw\Ÿ\Ë\'+ø\«>¸\‡24Ñ∂À©≤Ç∫\r\‰xè?T ¥à=¯è\√\∆\ \Í\Ó\ƒy¯@ƒ∫~¯g\·V\Ì\·@4À¶T<!\Í\Ï0¶\„à\Ó8Bôï\œ9\˜\Á\0¥q\ƒ|à\ÒäÿÜV≠=\”\Ú5‘Å8Æ80ßò\Òvî@√Ωq\\œ\¬\Ú\Î\◊¿√ød–ûÜ€èeà1\–€ÑoÖä∏Ö3\—\√B\Z3$\nd\»i;\·c¢\n\ \–\·\ræN\”\ŸG\n1¸\ıGGDÄ\0E`¢dttIG;°kæ::\rbF\‹ \“\ÂΩ\“¯P\rzÚÖéÑ¢ò65X¡˚££¢Aî\¬2W(\Ë\ËLCCòxx\Ë\ËCåG¥X\—\Û;\∆p±\–©µh\∆\\A®\Ó1ä\Ë\ËËÉ¥I~èGƒåwå\„S¥T\≈5SP;ééãï§∏\Ô#\⁄!ã\"b\Ù\Z\\–\‡{é1\—\–\ƒœ•¨)\÷\"\…\\69\ı\„^¸„£°0LFó\÷?{\ÃyCMT\–\‡s¶xq\—\—-R¥;ÿ¶n¸#ù∑\„\«>¸\ƒtt8ªG+Æ\ˆ\Ô5&:::+B?ˇ\Ÿ');
/*!40000 ALTER TABLE `client_photo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `credit_note_audit_logs`
--

DROP TABLE IF EXISTS `credit_note_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_note_audit_logs` (
  `log_id` bigint NOT NULL AUTO_INCREMENT,
  `change_description` text NOT NULL,
  `changed_at` datetime(6) DEFAULT NULL,
  `changed_by` varchar(255) DEFAULT NULL,
  `credit_note_id` bigint NOT NULL,
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `credit_note_audit_logs`
--

LOCK TABLES `credit_note_audit_logs` WRITE;
/*!40000 ALTER TABLE `credit_note_audit_logs` DISABLE KEYS */;
INSERT INTO `credit_note_audit_logs` VALUES (1,'Credit Note updated. Status changed from Approved to Draft.','2025-09-02 04:59:12.707407','sd',8),(2,'Credit Note updated. Status changed from Settled to Approved.','2025-09-02 04:59:30.444389','manger',11),(3,'Payment of 123 added via Cash','2025-09-02 05:50:45.163752','SYSTEM',10),(4,'Credit Note updated. Status changed from Settled to Settled.','2025-09-02 05:52:12.807679','sddd',10),(5,'Credit Note updated. Status changed from Draft to Approved.','2025-09-02 05:53:00.083614','sd',8),(6,'Credit Note updated. Status changed from Approved to Approved.','2025-09-02 05:53:24.533710','sd',8),(7,'Attached file: login.png','2025-09-02 05:58:59.809114','SYSTEM',8),(8,'Credit Note updated. Status changed from Approved to Approved.','2025-09-02 05:59:03.969763','sd',8),(9,'Credit Note updated. Status changed from Settled to Settled.','2025-09-02 06:01:28.512551','sddd',10);
/*!40000 ALTER TABLE `credit_note_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `credit_note_files`
--

DROP TABLE IF EXISTS `credit_note_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_note_files` (
  `file_id` bigint NOT NULL AUTO_INCREMENT,
  `file_type` varchar(255) DEFAULT NULL,
  `uploaded_at` datetime(6) DEFAULT NULL,
  `credit_note_id` bigint NOT NULL,
  `file_path` varchar(255) NOT NULL,
  PRIMARY KEY (`file_id`),
  KEY `FK2jpsbkr0msbpqnoa7fhrlvnc8` (`credit_note_id`),
  CONSTRAINT `FK2jpsbkr0msbpqnoa7fhrlvnc8` FOREIGN KEY (`credit_note_id`) REFERENCES `credit_notes` (`credit_note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `credit_note_files`
--

LOCK TABLES `credit_note_files` WRITE;
/*!40000 ALTER TABLE `credit_note_files` DISABLE KEYS */;
INSERT INTO `credit_note_files` VALUES (1,'image/jpeg','2025-09-01 09:16:28.269884',10,''),(2,'image/jpeg','2025-09-01 09:16:47.674082',10,''),(3,'image/png','2025-09-01 09:21:01.085442',8,''),(4,'image/png','2025-09-01 09:21:13.303030',8,''),(5,'image/jpeg','2025-09-01 09:22:12.600730',8,''),(6,'image/png','2025-09-01 09:29:37.299976',8,''),(7,'image/jpeg','2025-09-01 10:17:33.036061',10,''),(8,'image/png','2025-09-01 10:24:42.380880',8,''),(9,'image/jpeg','2025-09-01 10:27:24.678630',9,''),(10,'image/jpeg','2025-09-01 11:14:28.975264',8,'89ec6475-f1e4-484e-8ed4-7aa86d176491.jpeg'),(11,'image/png','2025-09-01 11:36:17.950401',10,'9e0a97e1-9a80-4298-8dc2-544525b500ff.png'),(12,'image/png','2025-09-01 11:37:12.991727',9,'0b24670e-443f-4880-a8b8-8d59d430d978.png'),(13,'image/png','2025-09-01 11:37:29.345065',11,'da91996b-fd0b-435e-822d-bc372abf0087.png'),(14,'image/png','2025-09-01 11:52:14.799739',9,'9e395d98-d6fb-4fb0-ab47-b71342a511e1.png'),(15,'image/png','2025-09-01 11:55:10.456508',8,'65f4ec8c-ec3e-4310-8717-cd7e77feb7cd.png'),(16,'image/png','2025-09-02 05:58:59.783248',8,'55bf4035-24aa-40cf-aa4e-57238b900a44.png');
/*!40000 ALTER TABLE `credit_note_files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `credit_note_items`
--

DROP TABLE IF EXISTS `credit_note_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_note_items` (
  `item_id` bigint NOT NULL AUTO_INCREMENT,
  `description` varchar(255) DEFAULT NULL,
  `discount_amount` decimal(38,2) DEFAULT NULL,
  `hsn_code` varchar(255) DEFAULT NULL,
  `purity` decimal(38,2) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `rate_per_gram` decimal(38,2) DEFAULT NULL,
  `tax_amount` decimal(38,2) DEFAULT NULL,
  `tax_rate` decimal(38,2) DEFAULT NULL,
  `taxable_amount` decimal(38,2) DEFAULT NULL,
  `total_amount` decimal(38,2) DEFAULT NULL,
  `weight` decimal(38,2) DEFAULT NULL,
  `credit_note_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  PRIMARY KEY (`item_id`),
  KEY `FKiw6h56sqsf6m773dntsef271t` (`credit_note_id`),
  KEY `FK3upfvmpaaglpkncc94y60w310` (`product_id`),
  CONSTRAINT `FK3upfvmpaaglpkncc94y60w310` FOREIGN KEY (`product_id`) REFERENCES `product_catalog` (`id`),
  CONSTRAINT `FKiw6h56sqsf6m773dntsef271t` FOREIGN KEY (`credit_note_id`) REFERENCES `credit_notes` (`credit_note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `credit_note_items`
--

LOCK TABLES `credit_note_items` WRITE;
/*!40000 ALTER TABLE `credit_note_items` DISABLE KEYS */;
INSERT INTO `credit_note_items` VALUES (8,'dimond ring',1.00,NULL,NULL,1,1111.00,1110.99,1.00,111099.00,112209.99,100.00,9,4),(10,'bangales',1.00,NULL,NULL,1,100.00,99.99,1.00,9999.00,10098.99,100.00,11,3),(14,'dimond ring',11.00,NULL,NULL,1,111111.00,13333.21,1.00,1333321.00,1346654.21,12.00,8,4),(15,'bangales',2.00,NULL,NULL,1,1.00,2.94,3.00,98.00,100.94,100.00,10,3);
/*!40000 ALTER TABLE `credit_note_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `credit_note_payments`
--

DROP TABLE IF EXISTS `credit_note_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_note_payments` (
  `payment_id` bigint NOT NULL AUTO_INCREMENT,
  `amount` decimal(15,2) NOT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `reference_number` varchar(255) DEFAULT NULL,
  `settlement_date` date NOT NULL,
  `settlement_type` enum('Cash','Bank_Transfer','Adjustment_in_Next_Purchase') NOT NULL,
  `credit_note_id` bigint NOT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `FKainyjp1muj3y3t8y3xb2i8ll2` (`credit_note_id`),
  CONSTRAINT `FKainyjp1muj3y3t8y3xb2i8ll2` FOREIGN KEY (`credit_note_id`) REFERENCES `credit_notes` (`credit_note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `credit_note_payments`
--

LOCK TABLES `credit_note_payments` WRITE;
/*!40000 ALTER TABLE `credit_note_payments` DISABLE KEYS */;
INSERT INTO `credit_note_payments` VALUES (14,1234.00,'2025-09-01 06:58:44.134398','cc','2025-09-01','Cash',10),(15,10098.99,'2025-09-01 07:01:06.043068','sdd','2025-09-01','Cash',11),(16,11220.00,'2025-09-01 07:01:38.521769','sd','2025-09-01','Bank_Transfer',9),(17,112209.99,'2025-09-01 07:02:10.603940','ssd','2025-09-01','Cash',9),(18,1346654.21,'2025-09-01 09:18:52.151942','dfgdf','2025-09-01','Cash',8),(19,104.94,'2025-09-01 11:56:20.939535','sd','2025-09-01','Cash',10),(20,123.00,'2025-09-02 05:50:45.141385','asd','2025-09-02','Cash',10);
/*!40000 ALTER TABLE `credit_note_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `credit_note_taxes`
--

DROP TABLE IF EXISTS `credit_note_taxes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_note_taxes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tax_amount` decimal(18,2) DEFAULT NULL,
  `tax_rate` decimal(5,2) DEFAULT NULL,
  `tax_type` enum('CGST','SGST','IGST') DEFAULT NULL,
  `credit_note_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK70vh0yudw1490v3b137fk0jlk` (`credit_note_id`),
  CONSTRAINT `FK70vh0yudw1490v3b137fk0jlk` FOREIGN KEY (`credit_note_id`) REFERENCES `credit_notes` (`credit_note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `credit_note_taxes`
--

LOCK TABLES `credit_note_taxes` WRITE;
/*!40000 ALTER TABLE `credit_note_taxes` DISABLE KEYS */;
INSERT INTO `credit_note_taxes` VALUES (15,555.50,0.50,'CGST',9),(16,555.49,0.50,'SGST',9),(19,49.99,0.50,'SGST',11),(20,50.00,0.50,'CGST',11),(27,6666.61,0.50,'CGST',8),(28,6666.60,0.50,'SGST',8),(29,1.47,1.50,'CGST',10),(30,1.47,1.50,'SGST',10);
/*!40000 ALTER TABLE `credit_note_taxes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `credit_notes`
--

DROP TABLE IF EXISTS `credit_notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_notes` (
  `credit_note_id` bigint NOT NULL AUTO_INCREMENT,
  `approved_by` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `credit_note_date` date NOT NULL,
  `credit_note_number` varchar(50) NOT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `issued_by` varchar(255) DEFAULT NULL,
  `reason` varchar(255) NOT NULL,
  `remarks` tinytext,
  `status` enum('Draft','Approved','Settled') NOT NULL,
  `total_amount` decimal(15,2) DEFAULT NULL,
  `total_amount_including_tax` decimal(15,2) DEFAULT NULL,
  `total_tax` decimal(15,2) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `customer_id` bigint NOT NULL,
  `original_invoice_id` bigint DEFAULT NULL,
  PRIMARY KEY (`credit_note_id`),
  UNIQUE KEY `UK_abchkricq0sc3vdu6x1eseabr` (`credit_note_number`),
  KEY `FK8ka4cscalb39tvpeklthke4to` (`customer_id`),
  KEY `FK60xe5gmxfsik80wdws2h779br` (`original_invoice_id`),
  CONSTRAINT `FK60xe5gmxfsik80wdws2h779br` FOREIGN KEY (`original_invoice_id`) REFERENCES `sales_invoices` (`invoice_id`),
  CONSTRAINT `FK8ka4cscalb39tvpeklthke4to` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `credit_notes`
--

LOCK TABLES `credit_notes` WRITE;
/*!40000 ALTER TABLE `credit_notes` DISABLE KEYS */;
INSERT INTO `credit_notes` VALUES (8,'ssddd','2025-08-30 02:43:29.432340','2025-09-02','CN-2025-0003','INR','sd','sd',NULL,'Approved',1333321.00,1346654.21,13333.21,'2025-09-02 05:53:00.087116',30,NULL),(9,'sdd','2025-09-01 05:45:45.511139','2025-09-12','CN-2025-0004','INR','sd','sd',NULL,'Approved',111099.00,112209.99,1110.99,'2025-09-01 11:52:04.101957',14,NULL),(10,'ssdddgfyhuj','2025-09-01 06:32:24.077797','2025-09-02','CN-2025-0005','INR','sddd','normal',NULL,'Settled',98.00,100.94,2.94,'2025-09-02 05:52:12.817697',29,NULL),(11,'director','2025-09-01 07:00:32.449639','2025-09-11','CN-2025-0006','INR','manger','billng',NULL,'Approved',9999.00,10098.99,99.99,'2025-09-02 04:59:30.452182',6,NULL);
/*!40000 ALTER TABLE `credit_notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_kyc`
--

DROP TABLE IF EXISTS `customer_kyc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_kyc` (
  `kyc_id` bigint NOT NULL AUTO_INCREMENT,
  `aadhaar_number` varchar(255) DEFAULT NULL,
  `pan_number` varchar(255) DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `remarks` text,
  `verified_by` varchar(255) DEFAULT NULL,
  `verified_on` datetime(6) DEFAULT NULL,
  `customer_id` bigint NOT NULL,
  PRIMARY KEY (`kyc_id`),
  UNIQUE KEY `UK_jp2jay05hfuto4plc7kwdsjyu` (`customer_id`),
  CONSTRAINT `FKgk35s1wru4syw1veayofgwj58` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_kyc`
--

LOCK TABLES `customer_kyc` WRITE;
/*!40000 ALTER TABLE `customer_kyc` DISABLE KEYS */;
INSERT INTO `customer_kyc` VALUES (1,'1234 5678 9012ss','ABCDE1234Fss','/uploads/kyc/photo_1.jpg','Initial verification complete.','Admin Userddd','2025-08-12 09:21:23.278415',1),(3,'1234567890121','GQJPP6365L','/home/dev1/Downloads/da968725-3a37-461e-bfa0-cde53df86e54.png','df','SystemAdmin','2025-09-19 06:58:32.885586',87);
/*!40000 ALTER TABLE `customer_kyc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` bigint NOT NULL AUTO_INCREMENT,
  `address` varchar(255) DEFAULT NULL,
  `created_at` date DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `gstin` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'KL University','2025-08-01','prashanth@example.com','29ABCDE1234F1Z5','9876543210','Prashanth Kumar',NULL),(2,'asdf','2025-08-11','pra@nishgrid.com','d12','1234567890','prashanth ',NULL),(3,'asdf','2025-08-11','pra@nishgrid.com','d12','1234567890','prashanth ',NULL),(4,'',NULL,'','','','binu',NULL),(5,'',NULL,'','','','',NULL),(6,'KL University','2025-08-01','prashanth@example.com','29ABCDE1234F1Z5','9876543210','Prashanth Kumar',NULL),(7,'KL University','2025-08-01','prashanth@example.com','29ABCDE1234F1Z5','9876543210','Prashanth Kumar',NULL),(12,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma',NULL),(13,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma',NULL),(14,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma',NULL),(15,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma',NULL),(16,'as','2025-08-14','pras@gmail.com','d12','6305497759','prashanth',NULL),(17,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma',NULL),(18,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma',NULL),(19,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma',NULL),(20,'Pune, Maharashtra','2025-08-13','rohan.mehra@example.com','27BBBCM1234A1Z5','9876554321','Rohan Mehra',NULL),(21,'Pune, Maharashtra','2025-08-13','rohan.mehra@example.com','27BBBCM1234A1Z5','9876554321','Rohan Mehra',NULL),(22,'Pune, Maharashtra','2025-08-13','420121@student.nitandhra.ac.in','27BBBCM1234A1Z5','6305497759','Rohan Mehra',NULL),(23,'Pune, Maharashtra','2025-08-13','420121@student.nitandhra.ac.in','27BBBCM1234A1Z5','6305497759','Rohan Mehra',NULL),(24,'Pune, Maharashtra','2025-08-13','420121@student.nitandhra.ac.in','27BBBCM1234A1Z5','6305497759','Rohan Mehra',NULL),(25,'Pune, Maharashtra','2025-08-13','9202101@student.nitandhra.ac.in','27BBBCM1234A1Z5','6305497759','Rohan Mehra',NULL),(26,'Pune, Maharashtra','2025-08-13','9202101@student.nitandhra.ac.in','27BBBCM1234A1Z5','6305497759','Rohan Mehra',NULL),(27,'Pune, Maharashtra','2025-08-13','prashanthkumarcheguri@gmail.com','27BBBCM1234A1Z5','6305497758','aruna',NULL),(28,'Pune, Maharashtra','2025-08-13','prashanthkumarcheguri@gmail.com','27BBBCM1234A1Z5','6305497758','aruna',NULL),(29,'asd','2025-08-18','raviprakash@nishgrid.com','s11','6305497759','ravi',NULL),(30,'Pune, Maharashtra','2025-08-13','prashanthkumarcheguri@gmail.com','27BBBCM1234A1Z5','6305497758','aruna',NULL),(31,'Pune, Maharashtra','2025-08-13','prashanthkumarcheguri@gmail.com','27BBBCM1234A1Z5','6305497758','aruna',NULL),(32,'sd','2025-07-29','pra@gmail.com','gst1221','1234567890','as',NULL),(34,'sdf','2025-09-03','sdf','sdf','1231','s',NULL),(35,'marlpadu','2025-09-04','420121@student.nitandhra.ac.in','GSTIN01','6305497759','cheguri prashanth kumar',NULL),(36,'asd','2025-09-04','420121@student.nitandhra.ac.in','df','6305497759','binnu',NULL),(37,'sdf','2025-09-13','9202101@nishgrid.com','gstin123','6305497759','chegri prashanth kumar',NULL),(38,'sathupalli','2025-09-13','420121@student.nitandhra.ac.in','gst1234','6305497759','arunabinnu',NULL),(39,'sathupalli','2025-09-13','420121@student.nitandhra.ac.in','gstin0011','6305497759','prashanthkumar',NULL),(40,'asdf','2025-09-13','9202@student.nitandhra.ac.in','gst1234','1234567890','prashanthkumar',NULL),(43,'15B, Tech Park Road, Bangalore','2025-09-15','riya.sharma@example.com','','9876543211','Riya Sharma',NULL),(44,'sdf','2025-09-15','praa@gmail.com','gust123','9948956041','cheguri binnu',NULL),(45,'sdf','2025-09-15','prasha@nish.com','gust123','9900990099','prashanth',NULL),(46,'sdf','2025-09-15','bin@gmail.com','s12','8977897789','pr',NULL),(47,'15B, Tech Park Road, Bangalore','2025-09-15','riya.sharma@exa2mple.com','','9876543212','Riya Sharma',NULL),(48,'sd','2025-09-15','asd@gmail.com','sd','1231231231','pp',NULL),(49,'asd','2025-09-15','sdf@gmail.com','sd','1321321221','osd',NULL),(50,'asd','2025-09-15','sdf@gmail.com','sd','1231231352','sdf',NULL),(51,'asdf','2025-09-15','asd','asd','sdf','sdf',NULL),(53,'sd','2025-09-15','asd@gmail.com','sdf','123123321','sd',NULL),(54,'asd','2025-09-15','prashanth','as','1233211233','aruna jyothi',NULL),(55,'sdf','2025-09-16','pras@gmail.com','gstin','1234512345','test1',NULL),(56,'asd','2025-09-16','xc@gmail.com','sd','5432154321','test2',NULL),(57,'ap','2025-09-16','prashanth@gmail.com','gts21','1234554321','ravi',NULL),(58,'asd','2025-09-16','as@gmail.com','sd','1234566889','xd',NULL),(59,'sd','2025-09-16','asd@gmail.com','asd','1234512344','arunabinnu',NULL),(60,'sd','2025-09-16','pras@gmai.com','sd','1234512312','arunabinnu',NULL),(61,'sadf','2025-09-16','sdfsd@gmail.com','dfg','1234121212','ravi',NULL),(62,'sdf','2025-09-16','f@gmail.com','sdf','1231233243','sdf',NULL),(63,'sdf','2025-09-16','fd@gmail.com','asd','2342341234','aruna',NULL),(64,'df','2025-09-17','pras@gmail.com','gstin123','4345235463','binnuaruna',NULL),(65,'sdf','2025-09-17','as@gmail.com','sdf','8937429338','test11',NULL),(66,'sad','2025-09-17','rpas@gmail.com','sdf','3243243353','tester2',NULL),(67,'sdf','2025-09-17','pr@gmail.com','sdf','9380923809','tester3',NULL),(68,'','2025-09-17','','','1232131233','tester5',NULL),(69,'sdf','2025-09-17','dfd@gmail.com','a','2343432432','tester6',NULL),(70,'asd','2025-09-17','sdf@gmail.com','sd','3423432543','tester7',NULL),(71,'asd','2025-09-17','sdf@gmail.com','sd','2343241212','arunabinnu',NULL),(72,'sd','2025-09-17','xcv@gmail.com','sd','2343242342','demo1',NULL),(73,'sd','2025-09-17','oss@gmail.com','sdf','1234123123','demo2',NULL),(74,'sdf','2025-09-17','asd@gmail.com','sdf','2342342342','demo3',NULL),(75,'sdf','2025-09-17','pas@gmail.com','sdfa','4345342342','tester10',NULL),(76,'asdf','2025-09-17','sdf@gmail.com','sdf','4352345324','tester11',NULL),(77,'','2025-09-17','','','1231231212','tester12',NULL),(78,'asdf','2025-09-17','werter@gmail.com','sdf','1231231234','teseter13',NULL),(79,'','2025-09-18','sdf@gmail.com','','0923432092','aruna binnu',NULL),(80,'','2025-09-18','','','2433242342','tester02',NULL),(81,'','2025-09-18','','','3452453245','tester5',NULL),(82,'','2025-09-18','','','5342345234','testere2',NULL),(83,'','2025-09-18','','','1234214124','sdf',NULL),(84,'','2025-09-18','','','1243235432','sdf',NULL),(85,'','2025-09-18','','','2345234234','sdf',NULL),(86,'','2025-09-18','','','9023409234','cheguri prashanth kumar',NULL),(87,'','2025-09-19','','','1241241241','ab',NULL),(88,'AD','2025-09-19','','GSTIN1234','4234523453','binnu',NULL),(89,'','2025-09-19','','','2342342134','demo2',NULL),(90,'','2025-09-19','','GSTIN12345','3523453245','aruna',NULL),(91,'','2025-09-19','','GSTIN1234','6246234623','prashanthdev1',NULL),(92,'','2025-09-19','','','2341234123','tester123',NULL),(93,'','2025-09-19','','GSTIN001','1234124123','arunabinnu',NULL),(94,'SDF','2025-09-19','','GSTIN001','4234632463','testing1',NULL),(95,'','2025-09-19','420121@student.nitandhra.ac.in','','4443242345','tester4',NULL),(96,'','2025-09-20','prashanthlumarcheguri@gmail.com','','1234124124','testing1',NULL),(97,'','2025-09-20','','','3453245324','tester1',NULL),(98,'','2025-09-20','','','8745092348','teset123',NULL),(99,'','2025-09-20','','','9730927359','testing10',NULL),(100,'','2025-09-20','','','3091923490','vishal',NULL);
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `debit_note_audit_logs`
--

DROP TABLE IF EXISTS `debit_note_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `debit_note_audit_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `action` enum('CREATED','UPDATED','DELETED','APPROVED') NOT NULL,
  `changed_at` datetime(6) DEFAULT NULL,
  `changed_by` varchar(255) NOT NULL,
  `new_value` mediumtext,
  `old_value` mediumtext,
  `debit_note_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK8jvwi5f80waa07teuvg4dfc5o` (`debit_note_id`),
  CONSTRAINT `FK8jvwi5f80waa07teuvg4dfc5o` FOREIGN KEY (`debit_note_id`) REFERENCES `debit_notes` (`debit_note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `debit_note_audit_logs`
--

LOCK TABLES `debit_note_audit_logs` WRITE;
/*!40000 ALTER TABLE `debit_note_audit_logs` DISABLE KEYS */;
INSERT INTO `debit_note_audit_logs` VALUES (1,'CREATED','2025-08-28 04:13:50.716129','sd','{\"debitNoteId\":14,\"debitNoteNo\":\"dn10212\",\"vendor\":{\"id\":2,\"name\":\"prashanth\",\"gstNumber\":null,\"contactPerson\":null,\"phone\":\"1232123\",\"email\":\"prashanth@ni.com\",\"address\":null,\"createdAt\":\"2025-08-18T07:45:22.341629\"},\"purchaseInvoice\":{\"id\":2,\"invoiceNumber\":\"1\",\"vendor\":{\"id\":2,\"name\":\"prashanth\",\"gstNumber\":null,\"contactPerson\":null,\"phone\":\"1232123\",\"email\":\"prashanth@ni.com\",\"address\":null,\"createdAt\":\"2025-08-18T07:45:22.341629\"},\"purchaseOrder\":{\"id\":7,\"poNumber\":\"p0011\",\"vendor\":{\"id\":2,\"name\":\"prashanth\",\"gstNumber\":null,\"contactPerson\":null,\"phone\":\"1232123\",\"email\":\"prashanth@ni.com\",\"address\":null,\"createdAt\":\"2025-08-18T07:45:22.341629\"},\"orderDate\":\"2025-08-07\",\"status\":\"RECEIVED\",\"totalAmount\":556200.00,\"remarks\":\"sd\",\"createdAt\":\"2025-08-18T12:22:44.392584\",\"items\":[{\"id\":4,\"productName\":\"glod ring\",\"purity\":\"22k\",\"weight\":12.00,\"ratePerUnit\":45000.00,\"taxPercent\":3.00,\"totalPrice\":556200.00}]},\"invoiceDate\":\"2025-08-20\",\"totalAmount\":556200.00,\"gstAmount\":1111.00,\"grandTotal\":557311.00},\"debitNoteDate\":\"2025-08-28\",\"reason\":\"aa\",\"totalAmount\":111,\"totalGstAmount\":1.11,\"totalAmountWithGst\":112.11,\"status\":\"Settled\",\"createdBy\":\"sd\",\"approvedBy\":\"asd\",\"createdAt\":\"2025-08-28T06:13:50.604827\",\"updatedAt\":\"2025-08-28T06:13:50.604958\",\"items\":[{\"id\":18,\"item\":{\"id\":3,\"name\":\"bangales\",\"purity\":\"22\",\"defaultRate\":\"50000\"},\"hsnCode\":\"1w2\",\"purity\":\"11\",\"weight\":1,\"qty\":1,\"unitRate\":111,\"gstRate\":1,\"gstAmount\":1.11,\"lineTotal\":111,\"totalWithGst\":112.11}],\"taxes\":[]}',NULL,14),(2,'UPDATED','2025-08-28 04:15:05.147229','sd','{\"debitNoteId\":14,\"debitNoteNo\":\"dn10212\",\"vendor\":{\"id\":2,\"name\":\"prashanth\",\"gstNumber\":null,\"contactPerson\":null,\"phone\":\"1232123\",\"email\":\"prashanth@ni.com\",\"address\":null,\"createdAt\":\"2025-08-18T07:45:22.341629\"},\"purchaseInvoice\":{\"id\":2,\"invoiceNumber\":\"1\",\"vendor\":{\"id\":2,\"name\":\"prashanth\",\"gstNumber\":null,\"contactPerson\":null,\"phone\":\"1232123\",\"email\":\"prashanth@ni.com\",\"address\":null,\"createdAt\":\"2025-08-18T07:45:22.341629\"},\"purchaseOrder\":{\"id\":7,\"poNumber\":\"p0011\",\"vendor\":{\"id\":2,\"name\":\"prashanth\",\"gstNumber\":null,\"contactPerson\":null,\"phone\":\"1232123\",\"email\":\"prashanth@ni.com\",\"address\":null,\"createdAt\":\"2025-08-18T07:45:22.341629\"},\"orderDate\":\"2025-08-07\",\"status\":\"RECEIVED\",\"totalAmount\":556200.00,\"remarks\":\"sd\",\"createdAt\":\"2025-08-18T12:22:44.392584\",\"items\":[{\"id\":4,\"productName\":\"glod ring\",\"purity\":\"22k\",\"weight\":12.00,\"ratePerUnit\":45000.00,\"taxPercent\":3.00,\"totalPrice\":556200.00}]},\"invoiceDate\":\"2025-08-20\",\"totalAmount\":556200.00,\"gstAmount\":1111.00,\"grandTotal\":557311.00},\"debitNoteDate\":\"2025-08-28\",\"reason\":\"aa\",\"totalAmount\":111.00,\"totalGstAmount\":1.11,\"totalAmountWithGst\":112.11,\"status\":\"Settled\",\"createdBy\":\"sd\",\"approvedBy\":\"asd\",\"createdAt\":\"2025-08-28T06:13:50.604827\",\"updatedAt\":\"2025-08-28T06:13:50.604958\",\"items\":[{\"id\":18,\"item\":{\"id\":3,\"name\":\"bangales\",\"purity\":\"22\",\"defaultRate\":\"50000\"},\"hsnCode\":\"1w2\",\"purity\":\"11\",\"weight\":1.00,\"qty\":1,\"unitRate\":111.00,\"gstRate\":1.00,\"gstAmount\":1.11,\"lineTotal\":111.00,\"totalWithGst\":112.11}],\"taxes\":[]}','{\"debitNoteId\":14,\"debitNoteNo\":\"dn10212\",\"vendor\":{\"id\":2,\"name\":\"prashanth\",\"gstNumber\":null,\"contactPerson\":null,\"phone\":\"1232123\",\"email\":\"prashanth@ni.com\",\"address\":null,\"createdAt\":\"2025-08-18T07:45:22.341629\"},\"purchaseInvoice\":{\"id\":2,\"invoiceNumber\":\"1\",\"vendor\":{\"id\":2,\"name\":\"prashanth\",\"gstNumber\":null,\"contactPerson\":null,\"phone\":\"1232123\",\"email\":\"prashanth@ni.com\",\"address\":null,\"createdAt\":\"2025-08-18T07:45:22.341629\"},\"purchaseOrder\":{\"id\":7,\"poNumber\":\"p0011\",\"vendor\":{\"id\":2,\"name\":\"prashanth\",\"gstNumber\":null,\"contactPerson\":null,\"phone\":\"1232123\",\"email\":\"prashanth@ni.com\",\"address\":null,\"createdAt\":\"2025-08-18T07:45:22.341629\"},\"orderDate\":\"2025-08-07\",\"status\":\"RECEIVED\",\"totalAmount\":556200.00,\"remarks\":\"sd\",\"createdAt\":\"2025-08-18T12:22:44.392584\",\"items\":[{\"id\":4,\"productName\":\"glod ring\",\"purity\":\"22k\",\"weight\":12.00,\"ratePerUnit\":45000.00,\"taxPercent\":3.00,\"totalPrice\":556200.00}]},\"invoiceDate\":\"2025-08-20\",\"totalAmount\":556200.00,\"gstAmount\":1111.00,\"grandTotal\":557311.00},\"debitNoteDate\":\"2025-08-28\",\"reason\":\"aa\",\"totalAmount\":111.00,\"totalGstAmount\":1.11,\"totalAmountWithGst\":112.11,\"status\":\"Settled\",\"createdBy\":\"sd\",\"approvedBy\":\"asd\",\"createdAt\":\"2025-08-28T06:13:50.604827\",\"updatedAt\":\"2025-08-28T06:13:50.604958\",\"items\":[{\"id\":18,\"item\":{\"id\":3,\"name\":\"bangales\",\"purity\":\"22\",\"defaultRate\":\"50000\"},\"hsnCode\":\"1w2\",\"purity\":\"11\",\"weight\":1.00,\"qty\":1,\"unitRate\":111.00,\"gstRate\":1.00,\"gstAmount\":1.11,\"lineTotal\":111.00,\"totalWithGst\":112.11}],\"taxes\":[]}',14),(3,'UPDATED','2025-08-28 04:18:05.808059','manager','{\"debitNoteId\":6,\"debitNoteNo\":\"dn22\",\"vendor\":{\"id\":8,\"name\":\"ravi\",\"gstNumber\":\"g122\",\"contactPerson\":\"prashanth\",\"phone\":\"1234567890\",\"email\":\"ravi@gmail.com\",\"address\":\"sss\",\"createdAt\":\"2025-08-22T15:11:05.930085\"},\"purchaseInvoice\":{\"id\":3,\"invoiceNumber\":\"inv123\",\"vendor\":{\"id\":7,\"name\":\"prashanth\",\"gstNumber\":\"g121\",\"contactPerson\":\"ss\",\"phone\":\"6305497759\",\"email\":\"prashanth@gmail.com\",\"address\":\"assdfd\",\"createdAt\":\"2025-08-21T06:17:54.331132\"},\"purchaseOrder\":{\"id\":11,\"poNumber\":\"p122\",\"vendor\":{\"id\":7,\"name\":\"prashanth\",\"gstNumber\":\"g121\",\"contactPerson\":\"ss\",\"phone\":\"6305497759\",\"email\":\"prashanth@gmail.com\",\"address\":\"assdfd\",\"createdAt\":\"2025-08-21T06:17:54.331132\"},\"orderDate\":\"2025-08-21\",\"status\":\"RECEIVED\",\"totalAmount\":45450.00,\"remarks\":\"121sd\",\"createdAt\":\"2025-08-21T06:31:58.161901\",\"items\":[{\"id\":7,\"productName\":\"glod ring\",\"purity\":\"22k\",\"weight\":1.00,\"ratePerUnit\":45000.00,\"taxPercent\":1.00,\"totalPrice\":45450.00}]},\"invoiceDate\":\"2025-08-22\",\"totalAmount\":45450.00,\"gstAmount\":1000.00,\"grandTotal\":46450.00},\"debitNoteDate\":\"2025-08-26\",\"reason\":\"cs\",\"totalAmount\":5000.00,\"totalGstAmount\":150.00,\"totalAmountWithGst\":5150.00,\"status\":\"Draft\",\"createdBy\":\"manager\",\"approvedBy\":\"director\",\"createdAt\":\"2025-08-26T08:55:31.149887\",\"updatedAt\":\"2025-08-26T08:55:31.149936\",\"items\":[{\"id\":8,\"item\":{\"id\":4,\"name\":\"dimond ring\",\"purity\":\"18k\",\"defaultRate\":\"50000\"},\"hsnCode\":\"1\",\"purity\":\"22\",\"weight\":1.00,\"qty\":1,\"unitRate\":5000.00,\"gstRate\":3.00,\"gstAmount\":150.00,\"lineTotal\":5000.00,\"totalWithGst\":5150.00}],\"taxes\":[]}','{\"debitNoteId\":6,\"debitNoteNo\":\"dn22\",\"vendor\":{\"id\":8,\"name\":\"ravi\",\"gstNumber\":\"g122\",\"contactPerson\":\"prashanth\",\"phone\":\"1234567890\",\"email\":\"ravi@gmail.com\",\"address\":\"sss\",\"createdAt\":\"2025-08-22T15:11:05.930085\"},\"purchaseInvoice\":{\"id\":3,\"invoiceNumber\":\"inv123\",\"vendor\":{\"id\":7,\"name\":\"prashanth\",\"gstNumber\":\"g121\",\"contactPerson\":\"ss\",\"phone\":\"6305497759\",\"email\":\"prashanth@gmail.com\",\"address\":\"assdfd\",\"createdAt\":\"2025-08-21T06:17:54.331132\"},\"purchaseOrder\":{\"id\":11,\"poNumber\":\"p122\",\"vendor\":{\"id\":7,\"name\":\"prashanth\",\"gstNumber\":\"g121\",\"contactPerson\":\"ss\",\"phone\":\"6305497759\",\"email\":\"prashanth@gmail.com\",\"address\":\"assdfd\",\"createdAt\":\"2025-08-21T06:17:54.331132\"},\"orderDate\":\"2025-08-21\",\"status\":\"RECEIVED\",\"totalAmount\":45450.00,\"remarks\":\"121sd\",\"createdAt\":\"2025-08-21T06:31:58.161901\",\"items\":[{\"id\":7,\"productName\":\"glod ring\",\"purity\":\"22k\",\"weight\":1.00,\"ratePerUnit\":45000.00,\"taxPercent\":1.00,\"totalPrice\":45450.00}]},\"invoiceDate\":\"2025-08-22\",\"totalAmount\":45450.00,\"gstAmount\":1000.00,\"grandTotal\":46450.00},\"debitNoteDate\":\"2025-08-26\",\"reason\":\"cs\",\"totalAmount\":5000.00,\"totalGstAmount\":150.00,\"totalAmountWithGst\":5150.00,\"status\":\"Draft\",\"createdBy\":\"manager\",\"approvedBy\":\"director\",\"createdAt\":\"2025-08-26T08:55:31.149887\",\"updatedAt\":\"2025-08-26T08:55:31.149936\",\"items\":[{\"id\":8,\"item\":{\"id\":4,\"name\":\"dimond ring\",\"purity\":\"18k\",\"defaultRate\":\"50000\"},\"hsnCode\":\"1\",\"purity\":\"22\",\"weight\":1.00,\"qty\":1,\"unitRate\":5000.00,\"gstRate\":3.00,\"gstAmount\":150.00,\"lineTotal\":5000.00,\"totalWithGst\":5150.00}],\"taxes\":[]}',6),(4,'CREATED','2025-08-28 04:20:02.774739','sd','{\"debitNoteId\":15,\"debitNoteNo\":\"nds\",\"vendor\":{\"id\":2,\"name\":\"prashanth\",\"gstNumber\":null,\"contactPerson\":null,\"phone\":\"1232123\",\"email\":\"prashanth@ni.com\",\"address\":null,\"createdAt\":\"2025-08-18T07:45:22.341629\"},\"purchaseInvoice\":{\"id\":2,\"invoiceNumber\":\"1\",\"vendor\":{\"id\":2,\"name\":\"prashanth\",\"gstNumber\":null,\"contactPerson\":null,\"phone\":\"1232123\",\"email\":\"prashanth@ni.com\",\"address\":null,\"createdAt\":\"2025-08-18T07:45:22.341629\"},\"purchaseOrder\":{\"id\":7,\"poNumber\":\"p0011\",\"vendor\":{\"id\":2,\"name\":\"prashanth\",\"gstNumber\":null,\"contactPerson\":null,\"phone\":\"1232123\",\"email\":\"prashanth@ni.com\",\"address\":null,\"createdAt\":\"2025-08-18T07:45:22.341629\"},\"orderDate\":\"2025-08-07\",\"status\":\"RECEIVED\",\"totalAmount\":556200.00,\"remarks\":\"sd\",\"createdAt\":\"2025-08-18T12:22:44.392584\",\"items\":[{\"id\":4,\"productName\":\"glod ring\",\"purity\":\"22k\",\"weight\":12.00,\"ratePerUnit\":45000.00,\"taxPercent\":3.00,\"totalPrice\":556200.00}]},\"invoiceDate\":\"2025-08-20\",\"totalAmount\":556200.00,\"gstAmount\":1111.00,\"grandTotal\":557311.00},\"debitNoteDate\":\"2025-08-28\",\"reason\":\"sd\",\"totalAmount\":1111,\"totalGstAmount\":11.11,\"totalAmountWithGst\":1122.11,\"status\":\"Draft\",\"createdBy\":\"sd\",\"approvedBy\":\"sd\",\"createdAt\":\"2025-08-28T06:20:02.687866\",\"updatedAt\":\"2025-08-28T06:20:02.68792\",\"items\":[{\"id\":21,\"item\":{\"id\":3,\"name\":\"bangales\",\"purity\":\"22\",\"defaultRate\":\"50000\"},\"hsnCode\":\"11\",\"purity\":\"22\",\"weight\":111,\"qty\":1,\"unitRate\":1111,\"gstRate\":1,\"gstAmount\":11.11,\"lineTotal\":1111,\"totalWithGst\":1122.11}],\"taxes\":[]}',NULL,15),(5,'UPDATED','2025-08-28 04:26:37.708005','admin','{\"debitNoteId\":4,\"debitNoteNo\":\"dn1111\",\"vendor\":{\"id\":8,\"name\":\"ravi\",\"gstNumber\":\"g122\",\"contactPerson\":\"prashanth\",\"phone\":\"1234567890\",\"email\":\"ravi@gmail.com\",\"address\":\"sss\",\"createdAt\":\"2025-08-22T15:11:05.930085\"},\"purchaseInvoice\":{\"id\":3,\"invoiceNumber\":\"inv123\",\"vendor\":{\"id\":7,\"name\":\"prashanth\",\"gstNumber\":\"g121\",\"contactPerson\":\"ss\",\"phone\":\"6305497759\",\"email\":\"prashanth@gmail.com\",\"address\":\"assdfd\",\"createdAt\":\"2025-08-21T06:17:54.331132\"},\"purchaseOrder\":{\"id\":11,\"poNumber\":\"p122\",\"vendor\":{\"id\":7,\"name\":\"prashanth\",\"gstNumber\":\"g121\",\"contactPerson\":\"ss\",\"phone\":\"6305497759\",\"email\":\"prashanth@gmail.com\",\"address\":\"assdfd\",\"createdAt\":\"2025-08-21T06:17:54.331132\"},\"orderDate\":\"2025-08-21\",\"status\":\"RECEIVED\",\"totalAmount\":45450.00,\"remarks\":\"121sd\",\"createdAt\":\"2025-08-21T06:31:58.161901\",\"items\":[{\"id\":7,\"productName\":\"glod ring\",\"purity\":\"22k\",\"weight\":1.00,\"ratePerUnit\":45000.00,\"taxPercent\":1.00,\"totalPrice\":45450.00}]},\"invoiceDate\":\"2025-08-22\",\"totalAmount\":45450.00,\"gstAmount\":1000.00,\"grandTotal\":46450.00},\"debitNoteDate\":\"2025-08-21\",\"reason\":\"sd\",\"totalAmount\":1000.00,\"totalGstAmount\":30.00,\"totalAmountWithGst\":1030.00,\"status\":\"Approved\",\"createdBy\":\"admin\",\"approvedBy\":\"manager\",\"createdAt\":\"2025-08-26T08:13:47.259979\",\"updatedAt\":\"2025-08-26T08:13:59.014286\",\"items\":[{\"id\":6,\"item\":{\"id\":5,\"name\":\"diamond ring\",\"purity\":\"22k\",\"defaultRate\":\"55000\"},\"hsnCode\":\"1011\",\"purity\":null,\"weight\":null,\"qty\":1,\"unitRate\":1000.00,\"gstRate\":3.00,\"gstAmount\":30.00,\"lineTotal\":1000.00,\"totalWithGst\":1030.00}],\"taxes\":[]}','{\"debitNoteId\":4,\"debitNoteNo\":\"dn1111\",\"vendor\":{\"id\":8,\"name\":\"ravi\",\"gstNumber\":\"g122\",\"contactPerson\":\"prashanth\",\"phone\":\"1234567890\",\"email\":\"ravi@gmail.com\",\"address\":\"sss\",\"createdAt\":\"2025-08-22T15:11:05.930085\"},\"purchaseInvoice\":{\"id\":3,\"invoiceNumber\":\"inv123\",\"vendor\":{\"id\":7,\"name\":\"prashanth\",\"gstNumber\":\"g121\",\"contactPerson\":\"ss\",\"phone\":\"6305497759\",\"email\":\"prashanth@gmail.com\",\"address\":\"assdfd\",\"createdAt\":\"2025-08-21T06:17:54.331132\"},\"purchaseOrder\":{\"id\":11,\"poNumber\":\"p122\",\"vendor\":{\"id\":7,\"name\":\"prashanth\",\"gstNumber\":\"g121\",\"contactPerson\":\"ss\",\"phone\":\"6305497759\",\"email\":\"prashanth@gmail.com\",\"address\":\"assdfd\",\"createdAt\":\"2025-08-21T06:17:54.331132\"},\"orderDate\":\"2025-08-21\",\"status\":\"RECEIVED\",\"totalAmount\":45450.00,\"remarks\":\"121sd\",\"createdAt\":\"2025-08-21T06:31:58.161901\",\"items\":[{\"id\":7,\"productName\":\"glod ring\",\"purity\":\"22k\",\"weight\":1.00,\"ratePerUnit\":45000.00,\"taxPercent\":1.00,\"totalPrice\":45450.00}]},\"invoiceDate\":\"2025-08-22\",\"totalAmount\":45450.00,\"gstAmount\":1000.00,\"grandTotal\":46450.00},\"debitNoteDate\":\"2025-08-21\",\"reason\":\"sd\",\"totalAmount\":1000.00,\"totalGstAmount\":30.00,\"totalAmountWithGst\":1030.00,\"status\":\"Approved\",\"createdBy\":\"admin\",\"approvedBy\":\"manager\",\"createdAt\":\"2025-08-26T08:13:47.259979\",\"updatedAt\":\"2025-08-26T08:13:59.014286\",\"items\":[{\"id\":6,\"item\":{\"id\":5,\"name\":\"diamond ring\",\"purity\":\"22k\",\"defaultRate\":\"55000\"},\"hsnCode\":\"1011\",\"purity\":null,\"weight\":null,\"qty\":1,\"unitRate\":1000.00,\"gstRate\":3.00,\"gstAmount\":30.00,\"lineTotal\":1000.00,\"totalWithGst\":1030.00}],\"taxes\":[]}',4),(6,'UPDATED','2025-08-28 04:47:21.875823','admin','Status changed from \'Settled\' to \'Approved\'',NULL,4),(7,'UPDATED','2025-08-28 04:48:40.317893','admin','\'Approved\' to \'Settled\'',NULL,4),(8,'UPDATED','2025-08-28 04:49:08.475399','admin','\'Settled\' to \'Draft\'',NULL,4),(9,'UPDATED','2025-08-28 04:49:40.612921','admin','No fields were changed.',NULL,4),(10,'UPDATED','2025-08-28 04:53:04.577667','admin','Status: \'Approved\'','Status: \'Draft\'',4),(11,'UPDATED','2025-08-28 04:56:09.725272','prashanth','Approved By: \'prashanth\'','Approved By: \'manager\'',4),(12,'CREATED','2025-08-28 07:06:58.368287','ss','Debit Note dn001 was created.',NULL,16),(13,'CREATED','2025-08-28 07:14:56.392684','sd','Debit Note dn11011 was created.',NULL,17),(14,'CREATED','2025-08-28 07:18:22.665375','sd','Debit Note DN01111 was created.',NULL,18),(15,'CREATED','2025-08-28 10:47:04.780343','ss','Debit Note db was created.',NULL,19),(16,'CREATED','2025-08-28 10:52:37.227084','as','Debit Note dn1011 was created.',NULL,20),(17,'CREATED','2025-08-28 11:13:36.680708','sdf','Debit Note dnc11 was created.',NULL,21);
/*!40000 ALTER TABLE `debit_note_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `debit_note_files`
--

DROP TABLE IF EXISTS `debit_note_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `debit_note_files` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `file_path` varchar(255) NOT NULL,
  `file_type` varchar(255) DEFAULT NULL,
  `uploaded_at` datetime(6) DEFAULT NULL,
  `uploaded_by` varchar(255) DEFAULT NULL,
  `debit_note_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK8nlb5e3xsgrxuwm8kghy7r83` (`debit_note_id`),
  CONSTRAINT `FK8nlb5e3xsgrxuwm8kghy7r83` FOREIGN KEY (`debit_note_id`) REFERENCES `debit_notes` (`debit_note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `debit_note_files`
--

LOCK TABLES `debit_note_files` WRITE;
/*!40000 ALTER TABLE `debit_note_files` DISABLE KEYS */;
INSERT INTO `debit_note_files` VALUES (1,'d067ce5d-e01d-4e48-9a05-4efa4a6f4197.png','image/png','2025-08-26 07:17:59.265908','admin',4),(2,'0f8d0655-6e7e-48af-b6cb-9140d69beffa.jpeg','image/jpeg','2025-08-26 07:18:53.869517','admin',6),(3,'ecf11251-b289-4d1c-8dc9-781c5ec822cb.png','image/png','2025-08-29 07:56:26.247060','admin',17),(4,'6f43899e-bb2a-4f1e-ad6b-bcc3f68860a4.jpeg','image/jpeg','2025-09-01 09:36:30.405143','admin',17),(5,'e0c9dec0-a3bc-476f-8c99-9a295192e341.jpeg','image/jpeg','2025-09-02 06:00:35.442984','admin',18),(6,'12d1df39-3ad5-4788-a29e-9b4bb363043d.jpeg','image/jpeg','2025-09-02 06:00:50.587139','admin',4);
/*!40000 ALTER TABLE `debit_note_files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `debit_note_items`
--

DROP TABLE IF EXISTS `debit_note_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `debit_note_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `gst_amount` decimal(38,2) DEFAULT NULL,
  `gst_rate` decimal(38,2) DEFAULT NULL,
  `hsn_code` varchar(255) DEFAULT NULL,
  `line_total` decimal(38,2) DEFAULT NULL,
  `purity` varchar(255) DEFAULT NULL,
  `qty` int DEFAULT NULL,
  `total_with_gst` decimal(38,2) DEFAULT NULL,
  `unit_rate` decimal(38,2) DEFAULT NULL,
  `weight` decimal(38,2) DEFAULT NULL,
  `debit_note_id` bigint NOT NULL,
  `item_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKe2pe24v0t1mu5u0nl2k47uw4i` (`debit_note_id`),
  KEY `FK5fyo3ywv5oqyt1y9fe8gjgd6` (`item_id`),
  CONSTRAINT `FK5fyo3ywv5oqyt1y9fe8gjgd6` FOREIGN KEY (`item_id`) REFERENCES `product_catalog` (`id`),
  CONSTRAINT `FKe2pe24v0t1mu5u0nl2k47uw4i` FOREIGN KEY (`debit_note_id`) REFERENCES `debit_notes` (`debit_note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `debit_note_items`
--

LOCK TABLES `debit_note_items` WRITE;
/*!40000 ALTER TABLE `debit_note_items` DISABLE KEYS */;
INSERT INTO `debit_note_items` VALUES (19,1.11,1.00,'1w2',111.00,'11',1,112.11,111.00,1.00,14,3),(20,150.00,3.00,'1',5000.00,'22',1,5150.00,5000.00,1.00,6,4),(21,11.11,1.00,'11',1111.00,'22',1,1122.11,1111.00,111.00,15,3),(30,30.00,3.00,'1011',1000.00,NULL,1,1030.00,1000.00,NULL,4,5),(31,11.11,1.00,'1d2',1111.00,'22',1,1122.11,1111.00,111.00,16,3),(32,11.11,1.00,'f12',1111.00,'22',1,1122.11,1111.00,11.00,17,2),(33,30000.00,3.00,'111',1000000.00,'22',2,1030000.00,500000.00,22.00,18,4),(35,1.11,1.00,'hsn123',111.00,'11',1,112.11,111.00,1.00,20,2),(36,111.11,1.00,'112',11111.00,'11',1,11222.11,11111.00,11.00,21,3),(37,111.11,1.00,'111',11111.00,'11',1,11222.11,11111.00,11.00,19,2);
/*!40000 ALTER TABLE `debit_note_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `debit_note_taxes`
--

DROP TABLE IF EXISTS `debit_note_taxes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `debit_note_taxes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tax_amount` decimal(38,2) DEFAULT NULL,
  `tax_rate` decimal(38,2) DEFAULT NULL,
  `tax_type` enum('CGST','SGST','IGST') DEFAULT NULL,
  `debit_note_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKfoaih3i5ay9ew5fhf0ww77ace` (`debit_note_id`),
  CONSTRAINT `FKfoaih3i5ay9ew5fhf0ww77ace` FOREIGN KEY (`debit_note_id`) REFERENCES `debit_notes` (`debit_note_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `debit_note_taxes`
--

LOCK TABLES `debit_note_taxes` WRITE;
/*!40000 ALTER TABLE `debit_note_taxes` DISABLE KEYS */;
INSERT INTO `debit_note_taxes` VALUES (15,15.00,1.50,'CGST',4),(16,15.00,1.50,'SGST',4),(17,5.56,0.50,'CGST',16),(18,5.55,0.50,'SGST',16),(19,5.56,0.50,'CGST',17),(20,5.55,0.50,'SGST',17),(21,15000.00,1.50,'CGST',18),(22,15000.00,1.50,'SGST',18),(25,1.11,1.00,'IGST',20),(26,111.11,1.00,'IGST',21),(27,55.56,0.50,'CGST',19),(28,55.55,0.50,'SGST',19);
/*!40000 ALTER TABLE `debit_note_taxes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `debit_notes`
--

DROP TABLE IF EXISTS `debit_notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `debit_notes` (
  `debit_note_id` bigint NOT NULL AUTO_INCREMENT,
  `approved_by` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `debit_note_date` date NOT NULL,
  `debit_note_no` varchar(255) NOT NULL,
  `reason` varchar(255) NOT NULL,
  `status` enum('Draft','Approved','Settled') DEFAULT NULL,
  `total_amount` decimal(38,2) DEFAULT NULL,
  `total_amount_with_gst` decimal(38,2) DEFAULT NULL,
  `total_gst_amount` decimal(38,2) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `purchase_invoice_id` bigint DEFAULT NULL,
  `vendor_id` bigint NOT NULL,
  PRIMARY KEY (`debit_note_id`),
  UNIQUE KEY `UK_a4fiblran4phcej6n55tn5x6p` (`debit_note_no`),
  KEY `FKb8rbht56ke9r3f3woh61i82m7` (`purchase_invoice_id`),
  KEY `FKog1w5s6k54pnmppick3c9gw4u` (`vendor_id`),
  CONSTRAINT `FKb8rbht56ke9r3f3woh61i82m7` FOREIGN KEY (`purchase_invoice_id`) REFERENCES `purchase_invoices` (`id`),
  CONSTRAINT `FKog1w5s6k54pnmppick3c9gw4u` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `debit_notes`
--

LOCK TABLES `debit_notes` WRITE;
/*!40000 ALTER TABLE `debit_notes` DISABLE KEYS */;
INSERT INTO `debit_notes` VALUES (4,'prashanth','2025-08-26 06:13:47.259979','prashanth','2025-08-22','dn1111','sd','Approved',1000.00,1030.00,30.00,'2025-08-28 04:56:09.731914',2,4),(6,'director','2025-08-26 06:55:31.149887','manager','2025-08-26','dn22','cs','Settled',5000.00,5150.00,150.00,'2025-08-28 04:18:05.879384',3,8),(14,'asd','2025-08-28 04:13:50.604827','sd','2025-08-28','dn10212','aa','Approved',111.00,112.11,1.11,'2025-08-28 04:15:05.207755',2,2),(15,'sd','2025-08-28 04:20:02.687866','sd','2025-08-28','nds','sd','Draft',1111.00,1122.11,11.11,'2025-08-28 04:20:02.687920',2,2),(16,'ss','2025-08-28 07:06:58.313828','ss','2025-08-14','dn001','ss','Draft',1111.00,1122.11,11.11,'2025-08-28 07:06:58.313955',NULL,8),(17,'asd','2025-08-28 07:14:56.375854','sd','2025-08-28','dn11011','sd','Draft',1111.00,1122.11,11.11,'2025-08-28 07:14:56.375903',1,2),(18,'asd','2025-08-28 07:18:22.641389','sd','2025-08-28','DN01111','ss','Draft',1000000.00,1030000.00,30000.00,'2025-08-28 07:18:22.641439',1,3),(19,'ss','2025-08-28 10:47:04.698814','ss','2025-08-07','db','ss','Approved',11111.00,11222.11,111.11,'2025-08-28 10:47:04.698920',3,2),(20,'a','2025-08-28 10:52:37.215432','as','2025-08-28','dn1011','asd','Approved',111.00,112.11,1.11,'2025-08-28 10:52:37.215471',3,9),(21,'sdf','2025-08-28 11:13:36.661252','sdf','2025-08-28','dnc11','sdf','Approved',11111.00,11222.11,111.11,'2025-08-28 11:13:36.661365',1,10);
/*!40000 ALTER TABLE `debit_notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discounts`
--

DROP TABLE IF EXISTS `discounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discounts` (
  `discount_id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `value_description` text,
  `value_type` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`discount_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discounts`
--

LOCK TABLES `discounts` WRITE;
/*!40000 ALTER TABLE `discounts` DISABLE KEYS */;
INSERT INTO `discounts` VALUES (1,'fixed discount','sdf','percent'),(2,'CV','DSF','percent'),(3,'diwali','diwali saless','percent');
/*!40000 ALTER TABLE `discounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document_sequences`
--

DROP TABLE IF EXISTS `document_sequences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `document_sequences` (
  `name` varchar(255) NOT NULL,
  `next_value` bigint DEFAULT NULL,
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_sequences`
--

LOCK TABLES `document_sequences` WRITE;
/*!40000 ALTER TABLE `document_sequences` DISABLE KEYS */;
INSERT INTO `document_sequences` VALUES ('credit_note',7);
/*!40000 ALTER TABLE `document_sequences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_logs`
--

DROP TABLE IF EXISTS `email_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_logs` (
  `email_id` bigint NOT NULL AUTO_INCREMENT,
  `email_address` varchar(255) DEFAULT NULL,
  `error_message` text,
  `sent_time` datetime(6) DEFAULT NULL,
  `status` enum('SENT','FAILED','PENDING') DEFAULT NULL,
  `customer_id` bigint DEFAULT NULL,
  `invoice_id` bigint DEFAULT NULL,
  PRIMARY KEY (`email_id`),
  KEY `FKodmychnnsho4xp9e81n9c464s` (`customer_id`),
  KEY `FKh01sgckk0uvccft53ruwerna7` (`invoice_id`),
  CONSTRAINT `FKh01sgckk0uvccft53ruwerna7` FOREIGN KEY (`invoice_id`) REFERENCES `sales_invoices` (`invoice_id`),
  CONSTRAINT `FKodmychnnsho4xp9e81n9c464s` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_logs`
--

LOCK TABLES `email_logs` WRITE;
/*!40000 ALTER TABLE `email_logs` DISABLE KEYS */;
INSERT INTO `email_logs` VALUES (17,'','Could not parse mail','2025-09-19 09:31:20.207805','FAILED',89,108),(18,'','Could not parse mail','2025-09-19 09:33:15.034633','FAILED',87,109),(19,'','Could not parse mail','2025-09-19 09:34:48.084635','FAILED',90,110),(20,'','Could not parse mail','2025-09-19 09:45:51.683985','FAILED',91,111),(21,'','Could not parse mail','2025-09-19 10:50:14.950004','FAILED',92,112),(22,'','Could not parse mail','2025-09-19 11:12:05.390910','FAILED',93,113),(23,'','Could not parse mail','2025-09-19 11:27:49.670923','FAILED',94,114),(24,'420121@student.nitandhra.ac.in',NULL,'2025-09-19 11:46:59.118183','SENT',95,115),(25,'','Could not parse mail','2025-09-20 06:55:45.573186','FAILED',87,116),(26,'prashanthlumarcheguri@gmail.com',NULL,'2025-09-20 09:04:08.885206','SENT',96,117),(27,'','Could not parse mail','2025-09-20 09:32:53.027669','FAILED',97,118),(28,'','Could not parse mail','2025-09-20 09:35:10.881252','FAILED',98,119),(29,'','Could not parse mail','2025-09-20 09:41:57.474396','FAILED',99,120),(30,'','Could not parse mail','2025-09-20 12:53:41.745489','FAILED',100,121);
/*!40000 ALTER TABLE `email_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_exit`
--

DROP TABLE IF EXISTS `employee_exit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_exit` (
  `exit_id` int NOT NULL AUTO_INCREMENT,
  `clearance_status` varchar(255) DEFAULT NULL,
  `exit_date` date DEFAULT NULL,
  `exit_reason` text,
  `feedback_notes` text,
  `final_settlement` decimal(38,2) DEFAULT NULL,
  `employee_code` varchar(255) NOT NULL,
  PRIMARY KEY (`exit_id`),
  KEY `FKruix2buv6yn78huwq6fmhhw7x` (`employee_code`),
  CONSTRAINT `FKruix2buv6yn78huwq6fmhhw7x` FOREIGN KEY (`employee_code`) REFERENCES `employee_master` (`employee_code`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_exit`
--

LOCK TABLES `employee_exit` WRITE;
/*!40000 ALTER TABLE `employee_exit` DISABLE KEYS */;
INSERT INTO `employee_exit` VALUES (1,'Cleared','2025-08-15','sdf','asd',1212.00,'Emp-01'),(2,'Cleared','2025-09-20','sdf','asd',1231.00,'Emp-05');
/*!40000 ALTER TABLE `employee_exit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_master`
--

DROP TABLE IF EXISTS `employee_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_master` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `aadhaar_card_document` varchar(255) DEFAULT NULL,
  `aadhaar_number` bigint DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `dob` date NOT NULL,
  `doj` date NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `employee_code` varchar(255) DEFAULT NULL,
  `finger_print` varchar(255) DEFAULT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `mobile_number1` bigint NOT NULL,
  `mobile_number2` bigint DEFAULT NULL,
  `pan_card_document` varchar(255) DEFAULT NULL,
  `pan_card_number` varchar(255) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `salary` decimal(38,2) DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  UNIQUE KEY `UK_snb7wm706c4hjxv9t6vh06bnv` (`employee_code`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_master`
--

LOCK TABLES `employee_master` WRITE;
/*!40000 ALTER TABLE `employee_master` DISABLE KEYS */;
INSERT INTO `employee_master` VALUES (4,'aadhaar.pdf',123412341234,'123 Street, City','IT','Developer','1990-01-01','2023-06-01','john@example.com','Emp-01','fp.png','John Doe','Male',9948956042,6305497759,'pan.pdf','ABCDE1234F','john.png','Active',NULL),(5,'aadhaar.pdf',123412341234,'123 Street, City','IT','Developer','1990-01-01','2023-06-01','john@example.com','Emp-02','fp.png','John Doe','Male',9876543210,9876500000,'pan.pdf','ABCDE1234F','john.png','Active',NULL),(6,'',123456789012,'zxc','ss','sde','2025-07-30','2025-08-07','pras@n.com','Emp-03','','cheguri prashanth kumar','Male',6305497759,9948956042,'','GQJPP6365L','','Active',NULL),(7,'/home/dev1/IdeaProjects/Core/frontend/src/main/resources/user.png',123456789012,'SDAF','sd','sd','2025-08-07','2025-07-28','pras@gmail.com','Emp-04','/home/dev1/IdeaProjects/Core/frontend/src/main/resources/password.png','aruna','Male',1234567890,1234567890,'/home/dev1/IdeaProjects/Core/frontend/src/main/resources/welcome.png','GQJPP6765L','/home/dev1/IdeaProjects/Core/frontend/src/main/resources/welcome.png','Active',NULL),(8,'/home/dev1/Pictures/Screenshot_2025-07-23_11-00-29.png',123456789012,'zdv','sde','sde','2025-09-20','2025-09-20','pras@gamil.com','Emp-05','/home/dev1/Downloads/calender.jpg','prashanht','Female',1234098763,981209381,'/home/dev1/Downloads/calender.jpg','GQJPP6365L','/home/dev1/Downloads/calender.jpg','Active',NULL),(9,'/home/dev1/Pictures/Screenshot_2025-07-23_11-00-29.png',123456789012,'zdv','sde','sde','2025-09-20','2025-09-20','pras@gamil.com','Emp-06','/home/dev1/Downloads/calender.jpg','prashanht','Female',1234098763,981209381,'/home/dev1/Downloads/calender.jpg','GQJPP6365L','/home/dev1/Downloads/calender.jpg','Active',NULL),(10,'/home/dev1/Downloads/calender.jpg',123456789012,'asdf','sd','asdf','2025-09-20','2025-09-20','rta@gmail.com','Emp-07','/home/dev1/Downloads/calender.jpg','pras','Female',1234432111,2112112121,'/home/dev1/Downloads/calender.jpg','GQJPP6365L','/home/dev1/Downloads/calender.jpg','Active',NULL),(11,'/home/dev1/Downloads/calender.jpg',123456789012,'SDF','sdf','asd','2025-09-20','2025-09-20','g@gmail.com','Emp-08','/home/dev1/Downloads/calender.jpg','pk','Male',1234112341,1234134211,'/home/dev1/Downloads/calender.jpg','GQJPP6365L','/home/dev1/Downloads/calender.jpg','Active',NULL),(12,'/home/dev1/Downloads/calender.jpg',123456789012,'wer','sda','sdf','2025-09-20','2025-09-20','sd@gmail.com','Emp-09','/home/dev1/Downloads/calender.jpg','asdf','Female',1234567890,1234567890,'/home/dev1/Downloads/calender.jpg','GQJPP6365L','/home/dev1/Downloads/calender.jpg','Active',NULL);
/*!40000 ALTER TABLE `employee_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gift_vouchers`
--

DROP TABLE IF EXISTS `gift_vouchers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gift_vouchers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `used_status` varchar(255) DEFAULT NULL,
  `value` decimal(10,2) NOT NULL,
  `voucher_code` varchar(255) NOT NULL,
  `customer_id` bigint DEFAULT NULL,
  `status` enum('USED','UNUSED') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_111tb5gocwvc0chxxg6dhj4ni` (`voucher_code`),
  KEY `FKhwplf6oj657e2yx6ns4q390dg` (`customer_id`),
  CONSTRAINT `FKhwplf6oj657e2yx6ns4q390dg` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gift_vouchers`
--

LOCK TABLES `gift_vouchers` WRITE;
/*!40000 ALTER TABLE `gift_vouchers` DISABLE KEYS */;
INSERT INTO `gift_vouchers` VALUES (1,'Unused',100.00,'64356610',1,'USED'),(2,'Unused',100.00,'96948066',1,'USED'),(4,'Unused',100.00,'67283441',1,'USED'),(5,'Unused',123.00,'21977740',4,'USED'),(6,'Unused',123.00,'84241735',4,'USED'),(16,NULL,123.00,'GV-53AB927E',4,'USED');
/*!40000 ALTER TABLE `gift_vouchers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gold_rates`
--

DROP TABLE IF EXISTS `gold_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gold_rates` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `coin_silver` double DEFAULT NULL,
  `date` datetime(6) DEFAULT NULL,
  `fine_silver` double DEFAULT NULL,
  `rate09k` double DEFAULT NULL,
  `rate10k` double DEFAULT NULL,
  `rate12k` double DEFAULT NULL,
  `rate14k` double DEFAULT NULL,
  `rate18k` double DEFAULT NULL,
  `rate22k` double DEFAULT NULL,
  `rate24k` double DEFAULT NULL,
  `sterling_silver` double DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gold_rates`
--

LOCK TABLES `gold_rates` WRITE;
/*!40000 ALTER TABLE `gold_rates` DISABLE KEYS */;
INSERT INTO `gold_rates` VALUES (1,NULL,'2025-08-12 05:08:25.679948',NULL,NULL,NULL,NULL,NULL,NULL,6620,7150,NULL);
/*!40000 ALTER TABLE `gold_rates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grn`
--

DROP TABLE IF EXISTS `grn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grn` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `grn_number` varchar(255) NOT NULL,
  `received_by` varchar(255) DEFAULT NULL,
  `received_date` date DEFAULT NULL,
  `remarks` tinytext,
  `purchase_order_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_quwh93a0fikxibs2rr56yy9bw` (`grn_number`),
  UNIQUE KEY `UK_mubo1cs91cijjy39d4wya7n60` (`purchase_order_id`),
  CONSTRAINT `FK51ykv9ivy7y70l5jdtiddecfk` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grn`
--

LOCK TABLES `grn` WRITE;
/*!40000 ALTER TABLE `grn` DISABLE KEYS */;
INSERT INTO `grn` VALUES (4,'grn01','ravi','2025-08-19','s',8),(5,'grn02','ravi','2025-08-19','as',5),(6,'grn03','ravi','2025-08-19','as',4),(7,'grn0011','ravi','2025-08-22','as',10);
/*!40000 ALTER TABLE `grn` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gst_exports`
--

DROP TABLE IF EXISTS `gst_exports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gst_exports` (
  `gst_export_id` bigint NOT NULL AUTO_INCREMENT,
  `file_path` varchar(255) DEFAULT NULL,
  `generated_on` datetime(6) DEFAULT NULL,
  `month_year` varchar(255) DEFAULT NULL,
  `status` enum('PENDING','GENERATED','SUBMITTED') DEFAULT NULL,
  `submitted_on` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`gst_export_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gst_exports`
--

LOCK TABLES `gst_exports` WRITE;
/*!40000 ALTER TABLE `gst_exports` DISABLE KEYS */;
INSERT INTO `gst_exports` VALUES (1,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202508.csv','2025-08-13 08:40:46.076360','2025-08','GENERATED',NULL),(2,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202507.csv','2025-08-13 08:43:27.302392','2025-07','GENERATED',NULL),(3,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202501.csv','2025-08-13 08:43:41.116682','2025-01','GENERATED',NULL),(4,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202509.csv','2025-09-19 07:18:48.865557','2025-09','GENERATED',NULL),(5,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202509.csv','2025-09-19 07:22:13.190069','2025-09','GENERATED',NULL),(6,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202509_1758271293416.csv','2025-09-19 08:41:33.428963','2025-09','GENERATED',NULL),(7,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202509_1758271375913.csv','2025-09-19 08:42:55.915983','2025-09','GENERATED',NULL),(8,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202509_1758271532029.csv','2025-09-19 08:45:32.032676','2025-09','GENERATED',NULL),(9,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202509_1758272274839.csv','2025-09-19 08:57:54.850506','2025-09','GENERATED',NULL),(10,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202509.csv','2025-09-19 10:36:57.294098','2025-09','GENERATED',NULL),(11,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202509.csv','2025-09-19 11:49:06.609125','2025-09','GENERATED',NULL),(12,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202509.csv','2025-09-20 13:08:12.281643','2025-09','GENERATED',NULL);
/*!40000 ALTER TABLE `gst_exports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gstr1_items`
--

DROP TABLE IF EXISTS `gstr1_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gstr1_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cgst_amount` double DEFAULT NULL,
  `customer_gstin` varchar(255) DEFAULT NULL,
  `export_month` varchar(255) DEFAULT NULL,
  `gst_rate` double DEFAULT NULL,
  `igst_amount` double DEFAULT NULL,
  `invoice_date` date DEFAULT NULL,
  `item_hsn` varchar(255) DEFAULT NULL,
  `sgst_amount` double DEFAULT NULL,
  `taxable_value` double DEFAULT NULL,
  `invoice_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKisr2cnki8jawmv0jufakoepro` (`invoice_id`),
  CONSTRAINT `FKisr2cnki8jawmv0jufakoepro` FOREIGN KEY (`invoice_id`) REFERENCES `sales_invoices` (`invoice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gstr1_items`
--

LOCK TABLES `gstr1_items` WRITE;
/*!40000 ALTER TABLE `gstr1_items` DISABLE KEYS */;
INSERT INTO `gstr1_items` VALUES (1,1800,'36XYZAB5678C1Z2','2025-08',3,0,'2025-08-05','71131930',1800,116400,17),(2,450,'36XYZAB5678C1Z2','2025-08',3,0,'2025-08-05','71131920',450,29100,17),(3,1800,'36XYZAB5678C1Z2','2025-08',3,0,'2025-08-05','71131930',1800,116400,18),(4,450,'36XYZAB5678C1Z2','2025-08',3,0,'2025-08-05','71131920',450,29100,18),(5,1800,'36XYZAB5678C1Z2','2025-08',3,0,'2025-08-05','71131930',1800,116400,19),(6,450,'36XYZAB5678C1Z2','2025-08',3,0,'2025-08-05','71131920',450,29100,19),(7,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,20),(8,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,21),(9,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,22),(10,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,23),(11,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,24),(12,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,25),(13,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,26),(14,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,27),(16,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,29),(17,55.5,'s11','2025-08',1,0,'2025-08-18','f11',55.5,9889,30),(18,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,31),(19,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,32),(20,5.5,'gst1221','2025-08',12,0,'2025-08-30','sd',5.5,100,33),(21,0.5,'sdf','2025-10',1,0,'2025-10-07','12',0.5,0,35),(22,5611672,'GSTIN01','2025-09',1,0,'2025-09-04','hsn1',5611672,-11111111,36),(23,6,'GSTIN01','2025-09',1,0,'2025-09-04','gld123',6,0,36),(24,0.5,'df','2025-09',1,0,'2025-09-04','HSN11',0.5,0,37),(25,6,'df','2025-09',1,0,'2025-09-04','hsn122',6,0,37),(26,555.5,'gstin123','2025-09',1,0,'2025-09-13','hsn1234',555.5,11110000,38),(27,6166.5,'gst1234','2025-09',3,0,'2025-09-13','hsn1234',6166.5,1667,39),(28,6,'gstin0011','2025-09',2,0,'2025-09-13','hsn1234',6,0,40),(29,6,'gst1234','2025-09',341,0,'2025-09-13','asd',6,-1,41),(30,0,'','2025-09',3,30.3,'2025-09-19','7113',0,1010,108),(31,0,'','2025-09',3,30.3,'2025-09-19','7113',0,1010,109),(32,0,'GSTIN12345','2025-09',3,30.3,'2025-09-19','7113',0,1010,110),(33,303.03,'GSTIN1234','2025-09',3,0,'2025-09-19','1234',303.03,20202.02,111),(34,15.15,'','2025-09',3,0,'2025-09-19','7113',15.15,1010,112),(35,151.504899,'GSTIN001','2025-09',3,0,'2025-09-19','63054',151.494798,10100,113),(36,15.15,'GSTIN001','2025-09',3,0,'2025-09-19','9948',15.15,1010,114),(37,15.1515,'','2025-09',3,0,'2025-09-19','213',15.1515,1010,115),(38,151.5,'','2025-09',3,0,'2025-09-20','7113',151.5,10100,116),(39,15.1515,'','2025-09',3,0,'2025-09-20','4444',15.1515,1010,117),(40,15.148485,'','2025-09',3,0,'2025-09-20','7113',15.148485,1010,118),(41,151.501515,'','2025-09',3,0,'2025-09-20','7113',151.501515,10100,118),(42,15.15,'','2025-09',3,0,'2025-09-20','1212',15.15,1010,119),(43,15.15,'','2025-09',3,0,'2025-09-20','9090',15.15,1010,120),(44,15.15645,'','2025-09',3,0,'2025-09-20','7713',15.15645,1010,121),(45,149.9949,'','2025-09',3,0,'2025-09-20','1111',149.9949,10000,121);
/*!40000 ALTER TABLE `gstr1_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gstr3b_summary`
--

DROP TABLE IF EXISTS `gstr3b_summary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gstr3b_summary` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cgst` double DEFAULT NULL,
  `filed_date` datetime(6) DEFAULT NULL,
  `filed_status` enum('PENDING','SUBMITTED','PAID') DEFAULT NULL,
  `igst` double DEFAULT NULL,
  `inward_supplies` double DEFAULT NULL,
  `month_year` varchar(255) NOT NULL,
  `outward_taxable_supplies` double DEFAULT NULL,
  `sgst` double DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_boxqlmkd5ln435wfihq6e6lrs` (`month_year`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gstr3b_summary`
--

LOCK TABLES `gstr3b_summary` WRITE;
/*!40000 ALTER TABLE `gstr3b_summary` DISABLE KEYS */;
INSERT INTO `gstr3b_summary` VALUES (1,7980,NULL,'PENDING',0,0,'2025-08',518500,7980),(2,0,NULL,'PENDING',0,0,'2025-09',0,0),(5,0.5,NULL,'PENDING',0,0,'2025-10',0,0.5),(7,0,NULL,'PENDING',0,0,'2025-11',0,0);
/*!40000 ALTER TABLE `gstr3b_summary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hsn_summary`
--

DROP TABLE IF EXISTS `hsn_summary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hsn_summary` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `gst_amount` double DEFAULT NULL,
  `hsn_code` varchar(255) DEFAULT NULL,
  `month` varchar(255) DEFAULT NULL,
  `taxable_value` double DEFAULT NULL,
  `total_qty` double DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=148 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hsn_summary`
--

LOCK TABLES `hsn_summary` WRITE;
/*!40000 ALTER TABLE `hsn_summary` DISABLE KEYS */;
INSERT INTO `hsn_summary` VALUES (1,NULL,'7113',NULL,NULL,NULL),(2,0,'7113','2025-09',765856.77,901),(3,0,'916','2025-09',422300,12),(4,0,'9162','2025-09',753500,15),(5,0,'hsn123','2025-09',1631770,48),(6,0,'212','2025-09',2,1),(7,0,'211','2025-09',132,11),(8,0,'12','2025-09',3,1),(9,0,'299','2025-09',1234,1),(10,0,'7111','2025-09',56158.99,12),(11,0,'711','2025-09',656650,23),(12,0,'744','2025-09',55150,11),(13,0,'7112','2025-09',57510,12),(14,0,'123','2025-09',1008.99,1),(15,0,'555555','2025-09',11222.11,1),(16,0,'777777','2025-09',1010,1),(17,0,'2288','2025-09',11098.89,11),(18,0,'22','2025-09',2020,2),(19,0,'1133','2025-09',2020,1),(20,0,'hsn121','2025-09',1010,1),(21,0,'1111','2025-09',1010,1),(22,0,'ds','2025-09',1010,1),(23,0,'2222','2025-09',1010,1),(24,0,'2121','2025-09',2020,2),(25,0,'999','2025-09',2020,2),(26,0,'7122','2025-09',1010,1),(27,0,'222','2025-09',1010,1),(28,0,'121','2025-09',1010,1),(29,0,'777','2025-09',1008.99,1),(30,0,'77113','2025-09',1010,1),(31,0,'71103','2025-09',1010,1),(32,0,'11','2025-09',2010,2),(33,0,'111','2025-09',2020,2),(34,0,'1232','2025-09',1010,1),(35,0,'21312','2025-09',1000,1),(36,0,'1211','2025-09',1010,1),(37,0,'1234','2025-09',20202.02,2),(38,0,'7113','2025-09',765856.77,901),(39,0,'916','2025-09',422300,12),(40,0,'9162','2025-09',753500,15),(41,0,'hsn123','2025-09',1631770,48),(42,0,'212','2025-09',2,1),(43,0,'211','2025-09',132,11),(44,0,'12','2025-09',3,1),(45,0,'299','2025-09',1234,1),(46,0,'7111','2025-09',56158.99,12),(47,0,'711','2025-09',656650,23),(48,0,'744','2025-09',55150,11),(49,0,'7112','2025-09',57510,12),(50,0,'123','2025-09',1008.99,1),(51,0,'555555','2025-09',11222.11,1),(52,0,'777777','2025-09',1010,1),(53,0,'2288','2025-09',11098.89,11),(54,0,'22','2025-09',2020,2),(55,0,'1133','2025-09',2020,1),(56,0,'hsn121','2025-09',1010,1),(57,0,'1111','2025-09',1010,1),(58,0,'ds','2025-09',1010,1),(59,0,'2222','2025-09',1010,1),(60,0,'2121','2025-09',2020,2),(61,0,'999','2025-09',2020,2),(62,0,'7122','2025-09',1010,1),(63,0,'222','2025-09',1010,1),(64,0,'121','2025-09',1010,1),(65,0,'777','2025-09',1008.99,1),(66,0,'77113','2025-09',1010,1),(67,0,'71103','2025-09',1010,1),(68,0,'11','2025-09',2010,2),(69,0,'111','2025-09',2020,2),(70,0,'1232','2025-09',1010,1),(71,0,'21312','2025-09',1000,1),(72,0,'1211','2025-09',1010,1),(73,0,'1234','2025-09',20202.02,2),(74,21642.2334,'7113','2025-09',766866.77,902),(75,12669,'916','2025-09',422300,12),(76,22605,'9162','2025-09',753500,15),(77,0,'hsn123','2025-09',1631770,48),(78,0.06,'212','2025-09',2,1),(79,3.96,'211','2025-09',132,11),(80,0,'12','2025-09',3,1),(81,0,'299','2025-09',1234,1),(82,30.2697,'7111','2025-09',56158.99,12),(83,18045,'711','2025-09',656650,23),(84,1654.5,'744','2025-09',55150,11),(85,1725.3,'7112','2025-09',57510,12),(86,30.2697,'123','2025-09',1008.99,1),(87,336.6633,'555555','2025-09',11222.11,1),(88,0,'777777','2025-09',1010,1),(89,0,'2288','2025-09',11098.89,11),(90,60.6,'22','2025-09',2020,2),(91,0,'1133','2025-09',2020,1),(92,0,'hsn121','2025-09',1010,1),(93,0,'1111','2025-09',1010,1),(94,0,'ds','2025-09',1010,1),(95,0,'2222','2025-09',1010,1),(96,30.3,'2121','2025-09',2020,2),(97,0,'999','2025-09',2020,2),(98,0,'7122','2025-09',1010,1),(99,0,'222','2025-09',1010,1),(100,30.3,'121','2025-09',1010,1),(101,30.2697,'777','2025-09',1008.99,1),(102,30.3,'77113','2025-09',1010,1),(103,30.3,'71103','2025-09',1010,1),(104,60.3,'11','2025-09',2010,2),(105,60.6,'111','2025-09',2020,2),(106,30.3,'1232','2025-09',1010,1),(107,30,'21312','2025-09',1000,1),(108,30.3,'1211','2025-09',1010,1),(109,606.0606,'1234','2025-09',20202.02,2),(110,21642.2334,'7113','2025-09',766866.77,902),(111,12669,'916','2025-09',422300,12),(112,22605,'9162','2025-09',753500,15),(113,0,'hsn123','2025-09',1631770,48),(114,0.06,'212','2025-09',2,1),(115,3.96,'211','2025-09',132,11),(116,0,'12','2025-09',3,1),(117,0,'299','2025-09',1234,1),(118,30.2697,'7111','2025-09',56158.99,12),(119,18045,'711','2025-09',656650,23),(120,1654.5,'744','2025-09',55150,11),(121,1725.3,'7112','2025-09',57510,12),(122,30.2697,'123','2025-09',1008.99,1),(123,336.6633,'555555','2025-09',11222.11,1),(124,0,'777777','2025-09',1010,1),(125,0,'2288','2025-09',11098.89,11),(126,60.6,'22','2025-09',2020,2),(127,0,'1133','2025-09',2020,1),(128,0,'hsn121','2025-09',1010,1),(129,0,'1111','2025-09',1010,1),(130,0,'ds','2025-09',1010,1),(131,0,'2222','2025-09',1010,1),(132,30.3,'2121','2025-09',2020,2),(133,0,'999','2025-09',2020,2),(134,0,'7122','2025-09',1010,1),(135,0,'222','2025-09',1010,1),(136,30.3,'121','2025-09',1010,1),(137,30.2697,'777','2025-09',1008.99,1),(138,30.3,'77113','2025-09',1010,1),(139,30.3,'71103','2025-09',1010,1),(140,60.3,'11','2025-09',2010,2),(141,60.6,'111','2025-09',2020,2),(142,30.3,'1232','2025-09',1010,1),(143,30,'21312','2025-09',1000,1),(144,30.3,'1211','2025-09',1010,1),(145,606.0606,'1234','2025-09',20202.02,2),(146,303,'63054','2025-09',10100,1),(147,30.3,'9948','2025-09',1010,1);
/*!40000 ALTER TABLE `hsn_summary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leave_requests`
--

DROP TABLE IF EXISTS `leave_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leave_requests` (
  `leave_id` int NOT NULL AUTO_INCREMENT,
  `applied_on` date DEFAULT NULL,
  `approved_by` varchar(255) DEFAULT NULL,
  `from_date` date DEFAULT NULL,
  `holiday_name` varchar(255) DEFAULT NULL,
  `leave_payment_type` varchar(255) DEFAULT NULL,
  `leave_type` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `to_date` date DEFAULT NULL,
  `total_days` int DEFAULT NULL,
  `employee_code` varchar(255) NOT NULL,
  PRIMARY KEY (`leave_id`),
  KEY `FKsg88rss65evi8hhfwigokl7xq` (`employee_code`),
  CONSTRAINT `FKsg88rss65evi8hhfwigokl7xq` FOREIGN KEY (`employee_code`) REFERENCES `employee_master` (`employee_code`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leave_requests`
--

LOCK TABLES `leave_requests` WRITE;
/*!40000 ALTER TABLE `leave_requests` DISABLE KEYS */;
INSERT INTO `leave_requests` VALUES (1,'2025-09-20','jsd','2025-09-20','nott','Paid','sick','Pending','2025-09-20',1,'Emp-05');
/*!40000 ALTER TABLE `leave_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `license_data`
--

DROP TABLE IF EXISTS `license_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `license_data` (
  `unique_id` varchar(255) NOT NULL,
  `client_details_completed` bit(1) DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `email_address` varchar(255) DEFAULT NULL,
  `end_date` varchar(255) DEFAULT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `license_key` varchar(255) DEFAULT NULL,
  `redirect_url` varchar(255) DEFAULT NULL,
  `setup_completed` bit(1) DEFAULT NULL,
  `start_date` varchar(255) DEFAULT NULL,
  `system_id` varchar(255) DEFAULT NULL,
  `valid` bit(1) DEFAULT NULL,
  PRIMARY KEY (`unique_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `license_data`
--

LOCK TABLES `license_data` WRITE;
/*!40000 ALTER TABLE `license_data` DISABLE KEYS */;
INSERT INTO `license_data` VALUES ('9b601921-6081-4faf-9475-e9d9cf2b6bd0',_binary '\0','NishGrid Pvt Ltd','john.doe@nishgrid.com','2027-08-01','John Doe','DUMMY-1234-VALID',NULL,_binary '\0','2024-08-01','vmi2707586',_binary ''),('d78c8274-3c3d-44d4-bd3e-6bce8a32ccd9',_binary '\0','NishGrid Pvt Ltd','john.doe@nishgrid.com','2027-08-01','John Doe','DUMMY-1234-VALID',NULL,_binary '\0','2024-08-01','vmi2707586',_binary ''),('e86d7b0b-c199-43ef-bd77-85c3a5a3f26b',_binary '\0','Rameshwar Prasad Gupta & Sons','rameshwarprasad@gmail.com','2027-08-01','Rameshwar Prasad','DUMMY-1234-VALID',NULL,_binary '\0','2024-08-01','vmi2707586',_binary '');
/*!40000 ALTER TABLE `license_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `license_details`
--

DROP TABLE IF EXISTS `license_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `license_details` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `end_date` date NOT NULL,
  `license_key` varchar(255) DEFAULT NULL,
  `start_date` date NOT NULL,
  `client_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_6dobyeeh5u1l5tkt3iv4ji4x3` (`client_id`),
  CONSTRAINT `FKa28tttpx1hasxn68rdtqk4sdj` FOREIGN KEY (`client_id`) REFERENCES `client_details_form` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `license_details`
--

LOCK TABLES `license_details` WRITE;
/*!40000 ALTER TABLE `license_details` DISABLE KEYS */;
INSERT INTO `license_details` VALUES (13,'2025-08-01','DUMMY-1234-VALID','2024-08-01',NULL),(14,'2025-08-01','DUMMY-1234-VALID','2024-08-01',NULL),(15,'2025-08-01','DUMMY-1234-VALID','2024-08-01',NULL);
/*!40000 ALTER TABLE `license_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `other_expense_exchanges`
--

DROP TABLE IF EXISTS `other_expense_exchanges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `other_expense_exchanges` (
  `exchange_id` bigint NOT NULL AUTO_INCREMENT,
  `adjusted_amount` decimal(38,2) DEFAULT NULL,
  `approved_by` varchar(255) DEFAULT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `exchange_date` date DEFAULT NULL,
  `reason` tinytext,
  `remarks` tinytext,
  `new_expense_id` bigint NOT NULL,
  `old_expense_id` bigint NOT NULL,
  `vendor_id` bigint DEFAULT NULL,
  PRIMARY KEY (`exchange_id`),
  KEY `FK1mrtlm2h4w0o4r83pfcokr9d` (`new_expense_id`),
  KEY `FK9tvc9g5j38ihx89yl9teaigst` (`old_expense_id`),
  KEY `FKpfxb4cidqc51tmn7g88ep7ohv` (`vendor_id`),
  CONSTRAINT `FK1mrtlm2h4w0o4r83pfcokr9d` FOREIGN KEY (`new_expense_id`) REFERENCES `other_expenses` (`expense_id`),
  CONSTRAINT `FK9tvc9g5j38ihx89yl9teaigst` FOREIGN KEY (`old_expense_id`) REFERENCES `other_expenses` (`expense_id`),
  CONSTRAINT `FKpfxb4cidqc51tmn7g88ep7ohv` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `other_expense_exchanges`
--

LOCK TABLES `other_expense_exchanges` WRITE;
/*!40000 ALTER TABLE `other_expense_exchanges` DISABLE KEYS */;
INSERT INTO `other_expense_exchanges` VALUES (2,1111.00,'manager','admin','2025-08-25','dsf',NULL,8,11,1);
/*!40000 ALTER TABLE `other_expense_exchanges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `other_expense_returns`
--

DROP TABLE IF EXISTS `other_expense_returns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `other_expense_returns` (
  `return_id` bigint NOT NULL AUTO_INCREMENT,
  `approved_by` varchar(255) DEFAULT NULL,
  `attachment_path` varchar(255) DEFAULT NULL,
  `created_on` datetime(6) DEFAULT NULL,
  `received_by` varchar(255) DEFAULT NULL,
  `refund_mode` varchar(255) DEFAULT NULL,
  `refund_reference_no` varchar(255) DEFAULT NULL,
  `remarks` tinytext,
  `return_date` date DEFAULT NULL,
  `return_reason` tinytext,
  `returned_amount` decimal(38,2) DEFAULT NULL,
  `returned_by` varchar(255) DEFAULT NULL,
  `expense_id` bigint NOT NULL,
  PRIMARY KEY (`return_id`),
  KEY `FK2fi7r2euha7rju7lj4utmc2hf` (`expense_id`),
  CONSTRAINT `FK2fi7r2euha7rju7lj4utmc2hf` FOREIGN KEY (`expense_id`) REFERENCES `other_expenses` (`expense_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `other_expense_returns`
--

LOCK TABLES `other_expense_returns` WRITE;
/*!40000 ALTER TABLE `other_expense_returns` DISABLE KEYS */;
INSERT INTO `other_expense_returns` VALUES (1,NULL,NULL,'2025-08-23 09:35:05.162491','admin','CASH',NULL,NULL,'2025-08-23','Cancelled: normal',1000.00,'govt',8),(5,NULL,NULL,'2025-08-23 09:58:35.559704','admin','CASH',NULL,NULL,'2025-08-23','Cancelled: rejected',1000.00,'govt',8),(7,NULL,NULL,'2025-08-25 12:23:38.852177','admin','BANK_TRANSFER',NULL,NULL,'2025-08-25','Cancelled: money isse',11111111.00,'dfd',10);
/*!40000 ALTER TABLE `other_expense_returns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `other_expenses`
--

DROP TABLE IF EXISTS `other_expenses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `other_expenses` (
  `expense_id` bigint NOT NULL AUTO_INCREMENT,
  `amount` decimal(38,2) DEFAULT NULL,
  `approval_status` enum('PENDING','APPROVED','REJECTED') DEFAULT NULL,
  `approved_by` varchar(255) DEFAULT NULL,
  `bill_attachment` varchar(255) DEFAULT NULL,
  `bill_number` varchar(255) DEFAULT NULL,
  `branch_location` varchar(255) DEFAULT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `expense_category` varchar(255) DEFAULT NULL,
  `expense_date` date DEFAULT NULL,
  `expense_description` tinytext,
  `expense_type` enum('ONE_TIME','RECURRING') DEFAULT NULL,
  `gst_amount` decimal(38,2) DEFAULT NULL,
  `gst_percent` decimal(38,2) DEFAULT NULL,
  `is_gst_claimable` bit(1) DEFAULT NULL,
  `next_due_date` date DEFAULT NULL,
  `paid_to` varchar(255) DEFAULT NULL,
  `payment_mode` enum('CASH','UPI','BANK_TRANSFER','CHEQUE','CARD') DEFAULT NULL,
  `reference_number` varchar(255) DEFAULT NULL,
  `remarks` tinytext,
  PRIMARY KEY (`expense_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `other_expenses`
--

LOCK TABLES `other_expenses` WRITE;
/*!40000 ALTER TABLE `other_expenses` DISABLE KEYS */;
INSERT INTO `other_expenses` VALUES (8,1000.00,'REJECTED','prashanth','80de5362-79e0-46ec-b8ed-ad9a8b47cbaf.png','22','fff','admin','rent','2025-08-23','asd','ONE_TIME',30.00,7.00,_binary '','2025-08-23','govt','CASH','wee','ads'),(10,11111111.00,'REJECTED','manager','dc530ec3-fe77-41a5-b603-cac54d895e05.png','sss','ss','prashanth','rrreeennnt','2025-08-30','sds','RECURRING',34.00,7.00,_binary '','2025-08-23','dfd','BANK_TRANSFER','ssss','zx'),(11,5000.00,'REJECTED','ravii','f4ac9087-1104-4be9-b002-d977a03c6915.png','1212','ass','admin','a','2025-08-23','zd','ONE_TIME',10.00,9.00,_binary '','2025-08-23','ravi','CASH','as','asd'),(12,12900.00,'APPROVED','CEO','eb66d354-5b04-4e75-b925-5c6196b74cb5.png','X','OFFICE','MANAGER','RENT FOR SHOWROOM','2025-08-31','SD','ONE_TIME',3900.00,10.00,_binary '','2025-08-28','SHOP OWNER','CASH','SSS','SS');
/*!40000 ALTER TABLE `other_expenses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_transaction`
--

DROP TABLE IF EXISTS `payment_transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_transaction` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount` decimal(38,2) DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `payment_mode` varchar(255) DEFAULT NULL,
  `received_by` varchar(255) DEFAULT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `sales_invoice_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKmebeg7xqwuvpe2nopx0wxgjbp` (`sales_invoice_id`),
  CONSTRAINT `FKmebeg7xqwuvpe2nopx0wxgjbp` FOREIGN KEY (`sales_invoice_id`) REFERENCES `sales_invoices` (`invoice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_transaction`
--

LOCK TABLES `payment_transaction` WRITE;
/*!40000 ALTER TABLE `payment_transaction` DISABLE KEYS */;
INSERT INTO `payment_transaction` VALUES (1,100.00,'2025-09-18','UPI','Admin','UPI-REF-98765',96),(2,100.00,'2025-09-18','UPI','Admin','UPI-REF-98765',97),(3,100.00,'2025-09-18','UPI','Admin','UPI-REF-98765',97),(4,100.00,'2025-09-18','UPI','Admin','UPI-REF-98765',99),(5,100.00,'2025-09-18','Bank','asdf','sdf',100),(6,840.00,'2025-09-18','Cash','123','12',97),(7,30.00,'2025-09-18','Cash','asd','fd',100),(8,900.00,'2025-09-18','Cash','asdf','asdf',100);
/*!40000 ALTER TABLE `payment_transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments_received`
--

DROP TABLE IF EXISTS `payments_received`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments_received` (
  `payment_id` bigint NOT NULL AUTO_INCREMENT,
  `amount` decimal(38,2) DEFAULT NULL,
  `mode` varchar(255) DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `received_by` varchar(255) DEFAULT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `invoice_id` bigint DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `FK8cmbykkh3nd5krifpcr895s7c` (`invoice_id`),
  CONSTRAINT `FK8cmbykkh3nd5krifpcr895s7c` FOREIGN KEY (`invoice_id`) REFERENCES `sales_invoices` (`invoice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=136 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments_received`
--

LOCK TABLES `payments_received` WRITE;
/*!40000 ALTER TABLE `payments_received` DISABLE KEYS */;
INSERT INTO `payments_received` VALUES (45,1232113.00,'Cash','2025-09-15','asd','sd',35),(46,331199.00,'UPI','2025-09-15','ravi','123',65),(47,110300.00,'Cash','2025-09-16','ravi','12',66),(48,677740.00,'UPI','2025-09-16','ravi','dsji',72),(49,1039.00,'Cash','2025-09-16','df','sdf',76),(50,123.00,'Cash','2025-09-16','ewr','wer',77),(51,1039.00,'Cash','2025-09-16','sdf','sdfsadf',75),(52,1040.00,'Cash','2025-09-16','asdf','sdf',78),(53,1039.00,'Card','2025-09-17','123','1234',79),(54,1010.00,'UPI','2025-09-17','asd','sd',77),(55,1010.00,'UPI','2025-09-17','asdf','sdf',78),(56,11432.00,'UPI','2025-09-17','sdf','sdfasd',80),(57,-9172.00,'bycash','2025-09-17','sdf','sdf',79),(58,1030.00,'cash','2025-09-17','prashanth','1234',81),(59,2060.00,'Card','2025-09-17','1232','ref1234',82),(60,1019.00,'Cash','2025-09-17','sdf','df',83),(61,806.00,'Cash','2025-09-17','sef','231',83),(62,1010.00,'Cash','2025-09-17','dsf','er',83),(63,1030.00,'Card','2025-09-17','asdf','sdf',84),(64,1030.00,'Card','2025-09-17','sdf','sdf',84),(65,11099.00,'Cash','2025-09-17','sdf','sdf',80),(66,1009.00,'Cash','2025-09-17','asdf','sdf',79),(67,1030.00,'Cash','2025-09-17','sdf','sd',85),(68,1030.00,'Cash','2025-09-17','raasd','ref1',86),(69,1030.00,'Cash','2025-09-17','ads','sdf',87),(70,1010.00,'Cash','2025-09-17','sd','sd',87),(71,1030.00,'Card','2025-09-17','sd','dd',87),(72,321212.00,'Cash','2025-09-17','sdf','1ds',74),(73,1.00,'Cash','2025-09-17','df','dsf',88),(74,2080.00,'UPI','2025-09-17','dsf','ds',88),(75,1.00,'Cash','2025-09-17','sdf','fdg',87),(76,1.00,'Cash','2025-09-17','asd','sd',89),(77,10.00,'Card','2025-09-17','asdf','sdf',89),(78,10.00,'Card','2025-09-17','sdf','123',89),(79,1040.00,'Cash','2025-09-17','asd','sd',89),(80,1039.00,'by hand 100 rupes','2025-09-17','asd','sdf',73),(81,1010.00,'by hand 10','2025-09-17','asd','sd',89),(82,1030.00,'Bank','2025-09-17','qe','er',90),(83,1010.00,'Cash','2025-09-17','sadf','sd',90),(84,1030.00,'Cash','2025-09-17','asdf','sd',91),(85,1030.00,'byhand','2025-09-17','asdf','asd',91),(86,1030.00,'Bank','2025-09-17','sdf','sdf',91),(87,1029.00,'Cash','2025-09-17','prashanth','124',93),(88,1040.00,'ggh','2025-09-17','sdf','ade',92),(89,1030.00,'Cash','2025-09-17','sadf','sdf',91),(90,1030.00,'Cash','2025-09-18','asd','sd',94),(91,1030.00,'byhand csh','2025-09-18','sadf','sd',94),(92,1030.00,'Cash','2025-09-18','sdf','dfg',94),(93,1030.00,'Cash','2025-09-18','sadf','asdf',94),(94,1030.00,'Cash','2025-09-18','asdf','sdf',94),(95,1040.00,'Card','2025-09-18','asdf','sad',95),(96,1040.00,'Cash','2025-09-18','asdf','sdf',96),(97,1040.00,'Cash','2025-09-18','sdf','123',98),(98,130.00,'Cash','2025-09-18','sdf','sdf',99),(99,40.00,'Cash','2025-09-18','sadf','sadf',99),(100,40.00,'Cash','2025-09-18','dsfsd','123',99),(101,940.00,'UPI','2025-09-18','sdf','sdf',99),(102,40.00,'Cash','2025-09-18','sadf','sad',101),(103,40.00,'Cash','2025-09-18','sdf','sd',101),(104,1040.00,'Cash','2025-09-18','sdf','asdf',101),(105,30.00,'Cash','2025-09-18','wert','efg',102),(106,30.00,'Cash','2025-09-18','wer','wer',102),(107,30.00,'Cash','2025-09-18','asdf','sdf',102),(108,40.00,'Cash','2025-09-18','ert','werw',102),(109,800.00,'Cash','2025-09-18','sdf','sdf',102),(110,100.00,'Cash','2025-09-18','sdf','dsf',102),(111,30.00,'Cash','2025-09-18','sdf','sdfs',102),(112,6000.00,'notes','2025-09-18','asdf','ref1234',103),(113,117.00,'creditcard','2025-09-18','dfas','sdf',103),(114,40.00,'Cash','2025-09-19','asd','a',104),(115,1000.00,'Cash','2025-09-19','asdf','sdf',104),(116,1040.00,'Cash','2025-09-19','asdf','asdf',106),(117,1040.00,'Cash','2025-09-19','asdf','asd',105),(118,40.00,'Cash','2025-09-19','sadf','asd',108),(119,1000.00,'Cash','2025-09-19','asdf','sdf',108),(120,1040.00,'Cash','2025-09-19','sdf','sadf',110),(121,10299.00,'Cash','2025-09-19','asdf','asdf',113),(122,104.00,'Cash','2025-09-19','asdf','sd',114),(123,936.00,'Cash','2025-09-19','asdf','asd',114),(124,11.00,'Cash','2025-09-20','asdf','sdasdf',115),(125,10403.00,'Cash','2025-09-20','sadf','asd',116),(126,10403.00,'Cash','2025-09-20','asdf','asdf',116),(127,1030.00,'Cash','2025-09-20','aser','ra',117),(128,1030.00,'Cash','2025-09-20','asdf','asdf',117),(129,1019.00,'Cash','2025-09-20','sfdsd','qwe',115),(130,11443.00,'Cash','2025-09-20','sdf','asd',118),(131,1040.00,'Cash','2025-09-20','sadfdas','sdf',119),(132,1000.00,'Cash','2025-09-20','sadf','sadf',120),(133,40.00,'Cash','2025-09-20','asdf','asdf',120),(134,10000.00,'Cash','2025-09-20','asdf','asdf',121),(135,1227.00,'Cash','2025-09-20','adsf','asd',121);
/*!40000 ALTER TABLE `payments_received` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments_to_vendors`
--

DROP TABLE IF EXISTS `payments_to_vendors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments_to_vendors` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount_paid` decimal(38,2) DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `payment_mode` enum('CASH','BANK','UPI','CHEQUE') DEFAULT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `remarks` tinytext,
  `vendor_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKr8yqwe9bwxijvf0et7t3bi8f6` (`vendor_id`),
  CONSTRAINT `FKr8yqwe9bwxijvf0et7t3bi8f6` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments_to_vendors`
--

LOCK TABLES `payments_to_vendors` WRITE;
/*!40000 ALTER TABLE `payments_to_vendors` DISABLE KEYS */;
INSERT INTO `payments_to_vendors` VALUES (1,10000.00,'2025-08-19','BANK','TXN12345678','Advance payment for PO-2025-001',1),(3,999999.00,'2025-08-22','CASH','sd','sss',1);
/*!40000 ALTER TABLE `payments_to_vendors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payslips`
--

DROP TABLE IF EXISTS `payslips`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payslips` (
  `payslip_id` int NOT NULL AUTO_INCREMENT,
  `days_present` int DEFAULT NULL,
  `generated_on` date DEFAULT NULL,
  `month_name` varchar(255) DEFAULT NULL,
  `net_salary` decimal(38,2) DEFAULT NULL,
  `payment_status` varchar(255) DEFAULT NULL,
  `total_deductions` decimal(38,2) DEFAULT NULL,
  `total_salary` decimal(38,2) DEFAULT NULL,
  `total_working_days` int DEFAULT NULL,
  `employee_code` varchar(255) NOT NULL,
  PRIMARY KEY (`payslip_id`),
  KEY `FKielhj4xbqigrh0bxqbq1d6o8l` (`employee_code`),
  CONSTRAINT `FKielhj4xbqigrh0bxqbq1d6o8l` FOREIGN KEY (`employee_code`) REFERENCES `employee_master` (`employee_code`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payslips`
--

LOCK TABLES `payslips` WRITE;
/*!40000 ALTER TABLE `payslips` DISABLE KEYS */;
INSERT INTO `payslips` VALUES (1,20,'2025-08-08','2025-06',37409.10,'Unpaid',7590.90,45000.00,22,'Emp-01'),(2,20,'2025-08-08','2024-12',7909.10,'Unpaid',4090.90,12000.00,22,'Emp-03'),(3,29,'2025-08-08','2025-08',90777.90,'Unpaid',9444.10,100222.00,29,'Emp-04'),(4,20,'2025-08-08','2025-08',32909.10,'Unpaid',12090.90,45000.00,22,'Emp-01'),(5,20,'2025-09-20','2025-09',24794.90,'Unpaid',2640.10,27435.00,22,'Emp-06');
/*!40000 ALTER TABLE `payslips` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_catalog`
--

DROP TABLE IF EXISTS `product_catalog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_catalog` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `default_rate` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `purity` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_catalog`
--

LOCK TABLES `product_catalog` WRITE;
/*!40000 ALTER TABLE `product_catalog` DISABLE KEYS */;
INSERT INTO `product_catalog` VALUES (1,'45000','glod ring','22k'),(2,'30000','gold chain','22'),(3,'50000','bangales','22'),(4,'50000','dimond ring','18k'),(5,'55000','diamond ring','22k');
/*!40000 ALTER TABLE `product_catalog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_audit_logs`
--

DROP TABLE IF EXISTS `purchase_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_audit_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `action_type` varchar(255) DEFAULT NULL,
  `details` varchar(255) DEFAULT NULL,
  `module` varchar(255) DEFAULT NULL,
  `timestamp` datetime(6) DEFAULT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_audit_logs`
--

LOCK TABLES `purchase_audit_logs` WRITE;
/*!40000 ALTER TABLE `purchase_audit_logs` DISABLE KEYS */;
INSERT INTO `purchase_audit_logs` VALUES (1,'CREATE','Created Purchase Order: p11','Purchase Order','2025-08-21 04:27:46.091414','admin'),(2,'CREATE','Created Purchase Order: p122','Purchase Order','2025-08-21 04:31:58.192227','admin');
/*!40000 ALTER TABLE `purchase_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_documents`
--

DROP TABLE IF EXISTS `purchase_documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_documents` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `file_name` varchar(255) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `file_type` varchar(255) DEFAULT NULL,
  `uploaded_at` datetime(6) DEFAULT NULL,
  `uploaded_by` varchar(255) DEFAULT NULL,
  `purchase_invoice_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKegjxc1ihsi2ce1rawc3l9uvua` (`purchase_invoice_id`),
  CONSTRAINT `FKegjxc1ihsi2ce1rawc3l9uvua` FOREIGN KEY (`purchase_invoice_id`) REFERENCES `purchase_invoices` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_documents`
--

LOCK TABLES `purchase_documents` WRITE;
/*!40000 ALTER TABLE `purchase_documents` DISABLE KEYS */;
INSERT INTO `purchase_documents` VALUES (1,'75d848fe-727b-460c-9179-e950ea19799f.png','URL [file:///home/dev1/IdeaProjects/Core/uploads/75d848fe-727b-460c-9179-e950ea19799f.png]','image/png','2025-08-20 04:57:25.717277','admin',1),(2,'59a2e7df-3563-46f4-ba37-06ecf4fc4539.pdf','URL [file:///home/dev1/IdeaProjects/Core/uploads/59a2e7df-3563-46f4-ba37-06ecf4fc4539.pdf]','application/pdf','2025-08-20 04:57:47.485623','admin',1),(5,'2e4160b3-74e5-46cd-a8dc-b8d1bc567eb9.png','URL [file:///home/dev1/IdeaProjects/Core/uploads/2e4160b3-74e5-46cd-a8dc-b8d1bc567eb9.png]','image/png','2025-08-21 04:18:30.620818','admin',2),(6,'b9f5d66b-fa97-41a6-b419-57d34d17031d.png','URL [file:///home/dev1/IdeaProjects/Core/uploads/b9f5d66b-fa97-41a6-b419-57d34d17031d.png]','image/png','2025-08-22 13:14:23.773754','admin',3);
/*!40000 ALTER TABLE `purchase_documents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_invoices`
--

DROP TABLE IF EXISTS `purchase_invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_invoices` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `grand_total` decimal(38,2) DEFAULT NULL,
  `gst_amount` decimal(38,2) DEFAULT NULL,
  `invoice_date` date DEFAULT NULL,
  `invoice_number` varchar(255) NOT NULL,
  `total_amount` decimal(38,2) DEFAULT NULL,
  `purchase_order_id` bigint DEFAULT NULL,
  `vendor_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_5liy2dbo5i8bfli5lcyoafg87` (`invoice_number`),
  KEY `FK4rsbcp6ows95jtaabdspmml4q` (`purchase_order_id`),
  KEY `FKjaqp1cnf7ggxium3hvb3yq84d` (`vendor_id`),
  CONSTRAINT `FK4rsbcp6ows95jtaabdspmml4q` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`),
  CONSTRAINT `FKjaqp1cnf7ggxium3hvb3yq84d` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_invoices`
--

LOCK TABLES `purchase_invoices` WRITE;
/*!40000 ALTER TABLE `purchase_invoices` DISABLE KEYS */;
INSERT INTO `purchase_invoices` VALUES (1,19550.00,525.00,'2025-08-20','110',19025.00,4,1),(2,557311.00,1111.00,'2025-08-20','1',556200.00,7,2),(3,46450.00,1000.00,'2025-08-22','inv123',45450.00,11,7);
/*!40000 ALTER TABLE `purchase_invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_order_items`
--

DROP TABLE IF EXISTS `purchase_order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_order_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_name` varchar(255) DEFAULT NULL,
  `purity` varchar(255) DEFAULT NULL,
  `rate_per_unit` decimal(38,2) DEFAULT NULL,
  `tax_percent` decimal(38,2) DEFAULT NULL,
  `total_price` decimal(38,2) DEFAULT NULL,
  `weight` decimal(38,2) DEFAULT NULL,
  `purchase_order_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKo3yj8ocbw2kav38548t22hgh8` (`purchase_order_id`),
  CONSTRAINT `FKo3yj8ocbw2kav38548t22hgh8` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_order_items`
--

LOCK TABLES `purchase_order_items` WRITE;
/*!40000 ALTER TABLE `purchase_order_items` DISABLE KEYS */;
INSERT INTO `purchase_order_items` VALUES (1,'Gold Ring','22K',5500.00,3.00,14162.50,2.50,5),(2,'Silver Coin','999',90.00,3.00,4635.00,50.00,5),(3,'glod ring','22k',45000.00,2.00,367200.00,8.00,6),(4,'glod ring','22k',45000.00,3.00,556200.00,12.00,7),(5,'gold chain','22',30000.00,2.00,367200.00,12.00,8),(6,'glod ring','22k',45000.00,1.00,45450.00,1.00,10),(7,'glod ring','22k',45000.00,1.00,45450.00,1.00,11);
/*!40000 ALTER TABLE `purchase_order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_orders`
--

DROP TABLE IF EXISTS `purchase_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_orders` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `order_date` date DEFAULT NULL,
  `po_number` varchar(255) NOT NULL,
  `remarks` tinytext,
  `status` enum('PENDING','RECEIVED','CANCELLED') DEFAULT NULL,
  `total_amount` decimal(38,2) DEFAULT NULL,
  `vendor_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_pbiykvcpyg0jslne4gviyeuc2` (`po_number`),
  KEY `FKn3rssy7613r6x49ax30e2nbay` (`vendor_id`),
  CONSTRAINT `FKn3rssy7613r6x49ax30e2nbay` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_orders`
--

LOCK TABLES `purchase_orders` WRITE;
/*!40000 ALTER TABLE `purchase_orders` DISABLE KEYS */;
INSERT INTO `purchase_orders` VALUES (4,'2025-08-18 07:01:40.640553','2025-08-18','PO-2025-003','Urgent delivery requested.','PENDING',19025.00,1),(5,'2025-08-18 07:04:31.275013','2025-08-18','PO-2025-004','Urgent delivery requested.','RECEIVED',19025.00,1),(6,'2025-08-18 07:27:54.511028','2025-08-18','PO-001',NULL,'RECEIVED',367200.00,4),(7,'2025-08-18 10:22:44.392584','2025-08-07','p0011','sd','RECEIVED',556200.00,2),(8,'2025-08-19 04:41:48.495975','2025-08-01','p01','1','RECEIVED',367200.00,3),(10,'2025-08-21 04:27:46.051506','2025-08-21','p11','no','RECEIVED',45450.00,7),(11,'2025-08-21 04:31:58.161901','2025-08-21','p122','121sd','RECEIVED',45450.00,7);
/*!40000 ALTER TABLE `purchase_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_returns`
--

DROP TABLE IF EXISTS `purchase_returns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_returns` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `amount_returned` decimal(38,2) DEFAULT NULL,
  `reason` tinytext,
  `return_date` date DEFAULT NULL,
  `return_number` varchar(255) NOT NULL,
  `purchase_invoice_id` bigint DEFAULT NULL,
  `vendor_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_dgl4xfqh6swnjwtaew79wrxh0` (`return_number`),
  KEY `FK8u3gv7xsteyosglf22eladhig` (`purchase_invoice_id`),
  KEY `FKec4tg42wqegj6vdpvc74i2pjn` (`vendor_id`),
  CONSTRAINT `FK8u3gv7xsteyosglf22eladhig` FOREIGN KEY (`purchase_invoice_id`) REFERENCES `purchase_invoices` (`id`),
  CONSTRAINT `FKec4tg42wqegj6vdpvc74i2pjn` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_returns`
--

LOCK TABLES `purchase_returns` WRITE;
/*!40000 ALTER TABLE `purchase_returns` DISABLE KEYS */;
INSERT INTO `purchase_returns` VALUES (2,550.00,'Damaged items in shipment.','2025-08-21','RET-2025-001',1,1),(3,100000.00,'bad','2025-08-22','prt',1,1);
/*!40000 ALTER TABLE `purchase_returns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase_status_logs`
--

DROP TABLE IF EXISTS `purchase_status_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase_status_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `changed_at` datetime(6) DEFAULT NULL,
  `changed_by` varchar(255) DEFAULT NULL,
  `new_status` varchar(255) DEFAULT NULL,
  `old_status` varchar(255) DEFAULT NULL,
  `purchase_order_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK9ioerxglt0dl2881757uywph9` (`purchase_order_id`),
  CONSTRAINT `FK9ioerxglt0dl2881757uywph9` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_status_logs`
--

LOCK TABLES `purchase_status_logs` WRITE;
/*!40000 ALTER TABLE `purchase_status_logs` DISABLE KEYS */;
INSERT INTO `purchase_status_logs` VALUES (1,'2025-08-21 04:27:46.097478','admin','PENDING','N/A',10),(2,'2025-08-21 04:31:58.198731','admin','PENDING','N/A',11),(3,'2025-08-21 04:32:47.676743','admin','RECEIVED','PENDING',11),(4,'2025-08-22 13:12:07.050252','admin','PENDING','RECEIVED',4);
/*!40000 ALTER TABLE `purchase_status_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salary_structure`
--

DROP TABLE IF EXISTS `salary_structure`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `salary_structure` (
  `id` int NOT NULL AUTO_INCREMENT,
  `basic_salary` decimal(38,2) DEFAULT NULL,
  `esi_deduction` decimal(38,2) DEFAULT NULL,
  `hra` decimal(38,2) DEFAULT NULL,
  `other_allowances` decimal(38,2) DEFAULT NULL,
  `pf_deduction` decimal(38,2) DEFAULT NULL,
  `tds_deduction` decimal(38,2) DEFAULT NULL,
  `total_salary` decimal(38,2) DEFAULT NULL,
  `year_salary` decimal(38,2) DEFAULT NULL,
  `employee_code` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_81mngh6hjd7bn3cht2i91cjmv` (`employee_code`),
  CONSTRAINT `FKniiiboe00ek942utci8tux2i` FOREIGN KEY (`employee_code`) REFERENCES `employee_master` (`employee_code`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salary_structure`
--

LOCK TABLES `salary_structure` WRITE;
/*!40000 ALTER TABLE `salary_structure` DISABLE KEYS */;
INSERT INTO `salary_structure` VALUES (4,30000.00,1000.00,10000.00,5000.00,2000.00,5000.00,37000.00,444000.00,'Emp-01'),(5,30000.00,1000.00,10000.00,5000.00,2000.00,500.00,41500.00,498000.00,'Emp-02'),(6,10000.00,1000.00,1000.00,1000.00,1000.00,1000.00,9000.00,108000.00,'Emp-03'),(7,10.00,1.00,111.00,111.00,1.00,1.00,229.00,2748.00,'Emp-04'),(8,15000.00,12.00,123.00,12312.00,11.00,123.00,27289.00,327468.00,'Emp-05'),(9,15000.00,12.00,123.00,12312.00,11.00,123.00,27289.00,327468.00,'Emp-06'),(10,12312.00,123.00,123.00,123.00,123.00,123.00,12189.00,146268.00,'Emp-07'),(11,12333.00,12.00,122.00,123.00,123.00,12.00,12431.00,149172.00,'Emp-08'),(12,1234511.00,12.00,12.00,12.00,12.00,123.00,1234388.00,14812656.00,'Emp-09');
/*!40000 ALTER TABLE `salary_structure` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_audit_logs`
--

DROP TABLE IF EXISTS `sales_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_audit_logs` (
  `log_id` bigint NOT NULL AUTO_INCREMENT,
  `action` varchar(255) DEFAULT NULL,
  `new_data` text,
  `old_data` text,
  `performed_by` varchar(255) DEFAULT NULL,
  `timestamp` datetime(6) DEFAULT NULL,
  `invoice_id` bigint NOT NULL,
  PRIMARY KEY (`log_id`),
  KEY `FKb0xa8d12kedkv5bx3ymekvmux` (`invoice_id`),
  CONSTRAINT `FKb0xa8d12kedkv5bx3ymekvmux` FOREIGN KEY (`invoice_id`) REFERENCES `sales_invoices` (`invoice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_audit_logs`
--

LOCK TABLES `sales_audit_logs` WRITE;
/*!40000 ALTER TABLE `sales_audit_logs` DISABLE KEYS */;
INSERT INTO `sales_audit_logs` VALUES (6,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":12,\"invoiceNo\":\"INV20250805-004\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-12 06:04:58.335415',12),(7,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":13,\"invoiceNo\":\"INV20250805-004\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-12 06:14:56.789571',13),(8,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":14,\"invoiceNo\":\"INV20250805-004\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-12 06:25:32.420687',14),(9,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":15,\"invoiceNo\":\"INV20250805-004\",\"remarks\":\"Wedding season offer\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-12 06:46:39.282505',15),(10,'UPDATED','{\"netAmount\":145000.0,\"invoiceId\":15,\"invoiceNo\":\"INV20250805-004\",\"remarks\":\"Payment received in full.\",\"status\":\"Completed\"}','{\"remarks\":\"Wedding season offer\",\"status\":\"Pending\"}','Sales Executive','2025-08-12 06:58:52.069108',15),(11,'CREATED','{\"netAmount\":100.0,\"invoiceId\":16,\"invoiceNo\":\"100\",\"remarks\":\"no\",\"status\":\"Completed\"}','{}','ab','2025-08-13 05:19:19.379791',16),(12,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":17,\"invoiceNo\":\"INV20250805-004\",\"remarks\":\"Wedding season offer\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-13 06:20:04.961315',17),(13,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":18,\"invoiceNo\":\"INV20250805-004\",\"remarks\":\"Wedding season offer\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-13 06:20:59.003882',18),(14,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":19,\"invoiceNo\":\"INV20250805-005\",\"remarks\":\"Wedding season offer\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-13 06:23:47.763356',19),(15,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":20,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 06:26:59.100268',20),(16,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":21,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 06:48:58.969003',21),(17,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":22,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 10:08:16.634604',22),(18,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":23,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 10:22:35.920943',23),(19,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":24,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 10:29:45.710750',24),(20,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":25,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 10:30:13.543682',25),(21,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":26,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 10:31:28.321203',26),(22,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":27,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 10:32:39.368274',27),(23,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":29,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 11:08:50.987226',29),(24,'CREATED','{\"netAmount\":2000.0,\"invoiceId\":30,\"invoiceNo\":\"110\",\"remarks\":\"qwe\",\"status\":\"Completed\"}','{}','ra','2025-08-18 12:33:13.228066',30),(25,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":31,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-21 04:11:18.612230',31),(26,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":32,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-21 04:23:53.982577',32),(27,'CREATED','{\"netAmount\":12222.0,\"invoiceId\":33,\"invoiceNo\":\"123\",\"remarks\":\"sd\",\"status\":\"Completed\"}','{}','sd','2025-08-30 02:48:30.434102',33),(28,'CREATED','{\"netAmount\":1.0,\"invoiceId\":35,\"invoiceNo\":\"11222\",\"remarks\":\"sef\",\"status\":\"Returned\"}','{}','df','2025-09-03 07:16:35.035003',35),(29,'CREATED','{\"netAmount\":1500000.0,\"invoiceId\":36,\"invoiceNo\":\"1000\",\"remarks\":\"customer pending\",\"status\":\"Pending\"}','{}','ravi','2025-09-04 04:26:44.288508',36),(30,'CREATED','{\"netAmount\":112211.0,\"invoiceId\":37,\"invoiceNo\":\"111\",\"remarks\":\"SDF\",\"status\":\"Completed\"}','{}','A','2025-09-04 05:05:21.118149',37),(31,'CREATED','{\"netAmount\":1111.0,\"invoiceId\":38,\"invoiceNo\":\"9900\",\"remarks\":\"sdf\",\"status\":\"Completed\"}','{}','prashanth','2025-09-13 10:08:40.356509',38),(32,'CREATED','{\"netAmount\":1200.0,\"invoiceId\":39,\"invoiceNo\":\"inc1234\",\"remarks\":\"sdf\",\"status\":\"Completed\"}','{}','prashanthkumar','2025-09-13 10:19:32.290735',39),(33,'CREATED','{\"netAmount\":10000.0,\"invoiceId\":40,\"invoiceNo\":\"inc4321\",\"remarks\":\"sdf\",\"status\":\"Completed\"}','{}','prashanth','2025-09-13 10:27:16.860353',40),(34,'CREATED','{\"netAmount\":12.0,\"invoiceId\":41,\"invoiceNo\":\"inc4312\",\"remarks\":\"123\",\"status\":\"Completed\"}','{}','we','2025-09-13 10:50:58.019353',41),(35,'CREATED','{\"netAmount\":1040.00,\"invoiceId\":108,\"invoiceNo\":\"INV-2025-000052\",\"remarks\":\"sdf\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-19 09:31:20.165454',108),(36,'CREATED','{\"netAmount\":1040.00,\"invoiceId\":109,\"invoiceNo\":\"INV-2025-000053\",\"remarks\":\"\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-19 09:33:15.016320',109),(37,'CREATED','{\"netAmount\":1040.00,\"invoiceId\":110,\"invoiceNo\":\"INV-2025-000054\",\"remarks\":\"\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-19 09:34:48.066946',110),(38,'CREATED','{\"netAmount\":20600.00,\"invoiceId\":111,\"invoiceNo\":\"INV-2025-000055\",\"remarks\":\"\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-19 09:45:51.645567',111),(39,'UPDATED','{\"netAmount\":1040.00,\"invoiceId\":110,\"invoiceNo\":\"INV-2025-000054\",\"remarks\":\"\",\"status\":\"CANCELLED\"}','{\"remarks\":\"\",\"status\":\"PAID\"}',NULL,'2025-09-19 10:44:26.786559',110),(40,'UPDATED','{\"netAmount\":1040.00,\"invoiceId\":108,\"invoiceNo\":\"INV-2025-000052\",\"remarks\":\"sdf\",\"status\":\"CANCELLED\"}','{\"remarks\":\"sdf\",\"status\":\"PAID\"}',NULL,'2025-09-19 10:44:31.321733',108),(41,'UPDATED','{\"netAmount\":1040.00,\"invoiceId\":106,\"invoiceNo\":\"INV-2025-000050\",\"remarks\":\"\",\"status\":\"CANCELLED\"}','{\"remarks\":\"\",\"status\":\"PAID\"}',NULL,'2025-09-19 10:44:34.923870',106),(42,'UPDATED','{\"netAmount\":1040.00,\"invoiceId\":105,\"invoiceNo\":\"INV-2025-000049\",\"remarks\":\"asdf\",\"status\":\"CANCELLED\"}','{\"remarks\":\"asdf\",\"status\":\"PAID\"}',NULL,'2025-09-19 10:44:38.328149',105),(43,'CREATED','{\"netAmount\":1040.00,\"invoiceId\":112,\"invoiceNo\":\"INV-2025-000056\",\"remarks\":\"\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-19 10:50:14.893760',112),(44,'CREATED','{\"netAmount\":10299.00,\"invoiceId\":113,\"invoiceNo\":\"INV-2025-000057\",\"remarks\":\"\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-19 11:12:05.374448',113),(45,'CREATED','{\"netAmount\":1040.00,\"invoiceId\":114,\"invoiceNo\":\"INV-2025-000058\",\"remarks\":\"ASDF\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-19 11:27:49.638578',114),(46,'CREATED','{\"netAmount\":1030.00,\"invoiceId\":115,\"invoiceNo\":\"INV-2025-000059\",\"remarks\":\"asdf\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-19 11:46:59.097645',115),(47,'CREATED','{\"netAmount\":10403.00,\"invoiceId\":116,\"invoiceNo\":\"INV-2025-000060\",\"remarks\":\"\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-20 06:55:45.528613',116),(48,'UPDATED','{\"netAmount\":10403.00,\"invoiceId\":116,\"invoiceNo\":\"INV-2025-000060\",\"remarks\":\"\",\"status\":\"CANCELLED\"}','{\"remarks\":\"\",\"status\":\"PAID\"}',NULL,'2025-09-20 06:57:33.805379',116),(49,'CREATED','{\"netAmount\":1030.00,\"invoiceId\":117,\"invoiceNo\":\"INV-2025-000061\",\"remarks\":\"\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-20 09:04:08.849479',117),(50,'UPDATED','{\"netAmount\":1030.00,\"invoiceId\":117,\"invoiceNo\":\"INV-2025-000061\",\"remarks\":\"\",\"status\":\"CANCELLED\"}','{\"remarks\":\"\",\"status\":\"PAID\"}',NULL,'2025-09-20 09:19:48.116724',117),(51,'CREATED','{\"netAmount\":11443.00,\"invoiceId\":118,\"invoiceNo\":\"INV-2025-000062\",\"remarks\":\"\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-20 09:32:53.000060',118),(52,'CREATED','{\"netAmount\":1040.00,\"invoiceId\":119,\"invoiceNo\":\"INV-2025-000063\",\"remarks\":\"\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-20 09:35:10.868186',119),(53,'CREATED','{\"netAmount\":1040.00,\"invoiceId\":120,\"invoiceNo\":\"INV-2025-000064\",\"remarks\":\"\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-20 09:41:57.429562',120),(54,'UPDATED','{\"netAmount\":10403.00,\"invoiceId\":116,\"invoiceNo\":\"INV-2025-000060\",\"remarks\":\"\",\"status\":\"CANCELLED\"}','{\"remarks\":\"\",\"status\":\"PAID\"}',NULL,'2025-09-20 09:43:58.035502',116),(55,'UPDATED','{\"netAmount\":1030.00,\"invoiceId\":117,\"invoiceNo\":\"INV-2025-000061\",\"remarks\":\"\",\"status\":\"CANCELLED\"}','{\"remarks\":\"\",\"status\":\"PAID\"}',NULL,'2025-09-20 09:44:02.659134',117),(56,'UPDATED','{\"netAmount\":1040.00,\"invoiceId\":120,\"invoiceNo\":\"INV-2025-000064\",\"remarks\":\"\",\"status\":\"CANCELLED\"}','{\"remarks\":\"\",\"status\":\"PAID\"}',NULL,'2025-09-20 09:44:07.989576',120),(57,'CREATED','{\"netAmount\":11227.00,\"invoiceId\":121,\"invoiceNo\":\"INV-2025-000065\",\"remarks\":\"sdf\",\"status\":\"PENDING\"}','{}',NULL,'2025-09-20 12:53:41.692713',121);
/*!40000 ALTER TABLE `sales_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_commissions`
--

DROP TABLE IF EXISTS `sales_commissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_commissions` (
  `commission_id` bigint NOT NULL AUTO_INCREMENT,
  `amount_total` double DEFAULT NULL,
  `commission_rate` varchar(255) DEFAULT NULL,
  `employee_id` int NOT NULL,
  `invoice_id` bigint NOT NULL,
  PRIMARY KEY (`commission_id`),
  KEY `FKoc3euq1tergod04ghawas4aia` (`employee_id`),
  KEY `FKskh2gjj4q9hymr1cmcfb2isip` (`invoice_id`),
  CONSTRAINT `FKoc3euq1tergod04ghawas4aia` FOREIGN KEY (`employee_id`) REFERENCES `employee_master` (`employee_id`),
  CONSTRAINT `FKskh2gjj4q9hymr1cmcfb2isip` FOREIGN KEY (`invoice_id`) REFERENCES `sales_invoices` (`invoice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_commissions`
--

LOCK TABLES `sales_commissions` WRITE;
/*!40000 ALTER TABLE `sales_commissions` DISABLE KEYS */;
INSERT INTO `sales_commissions` VALUES (6,12130,'3',4,3),(7,1200,'2',4,103),(9,1300,'1',6,103);
/*!40000 ALTER TABLE `sales_commissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_exchanges`
--

DROP TABLE IF EXISTS `sales_exchanges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_exchanges` (
  `exchange_id` bigint NOT NULL AUTO_INCREMENT,
  `difference_amount` double DEFAULT NULL,
  `exchange_date` datetime(6) DEFAULT NULL,
  `handled_by` varchar(255) DEFAULT NULL,
  `new_item_id` bigint NOT NULL,
  `remarks` text,
  `customer_id` bigint NOT NULL,
  `original_invoice_id` bigint NOT NULL,
  `return_item_id` bigint NOT NULL,
  PRIMARY KEY (`exchange_id`),
  UNIQUE KEY `UK_tqm88berqc9ooyr9smnvntp1i` (`return_item_id`),
  KEY `FKacmuumm1y3c88x3d1vvhy6jqk` (`customer_id`),
  KEY `FK1j0t0rvob8jobqnq9p8cxcysw` (`original_invoice_id`),
  CONSTRAINT `FK1j0t0rvob8jobqnq9p8cxcysw` FOREIGN KEY (`original_invoice_id`) REFERENCES `sales_invoices` (`invoice_id`),
  CONSTRAINT `FKacmuumm1y3c88x3d1vvhy6jqk` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `FKrkuv627wtfm1puykcg2a2a99t` FOREIGN KEY (`return_item_id`) REFERENCES `sales_items` (`sales_item_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_exchanges`
--

LOCK TABLES `sales_exchanges` WRITE;
/*!40000 ALTER TABLE `sales_exchanges` DISABLE KEYS */;
INSERT INTO `sales_exchanges` VALUES (4,12,'2025-09-18 22:00:00.000000','sa',136,'sad',86,102,136),(5,1000,'2025-09-18 22:00:00.000000','asd',92,'sadf',94,114,150),(7,0,'2025-09-19 22:00:00.000000','asdf',54,'dfsg',98,119,156),(8,0,'2025-09-19 22:00:00.000000','asdf',72,'asdf',12,115,151),(9,1000,'2025-09-19 22:00:00.000000','asdf',156,'sd',46,94,128);
/*!40000 ALTER TABLE `sales_exchanges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_invoices`
--

DROP TABLE IF EXISTS `sales_invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_invoices` (
  `invoice_id` bigint NOT NULL AUTO_INCREMENT,
  `cgst` decimal(38,2) DEFAULT NULL,
  `created_at` date DEFAULT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `discount` decimal(38,2) DEFAULT NULL,
  `gst_amount` decimal(38,2) DEFAULT NULL,
  `gst_percent` decimal(38,2) DEFAULT NULL,
  `invoice_date` date DEFAULT NULL,
  `invoice_no` varchar(255) DEFAULT NULL,
  `net_amount` decimal(38,2) DEFAULT NULL,
  `payment_mode` varchar(255) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `sales_type` varchar(255) DEFAULT NULL,
  `sgst` decimal(38,2) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `total_amount` decimal(38,2) DEFAULT NULL,
  `customer_id` bigint DEFAULT NULL,
  `balance_amount` decimal(38,2) DEFAULT NULL,
  `paid_amount` decimal(38,2) DEFAULT NULL,
  `round_off` decimal(38,2) DEFAULT NULL,
  `igst` decimal(38,2) DEFAULT NULL,
  `due_amount` decimal(38,2) DEFAULT NULL,
  PRIMARY KEY (`invoice_id`),
  KEY `FK6boqj01yqbp2q3q30w7lh1ijf` (`customer_id`),
  CONSTRAINT `FK6boqj01yqbp2q3q30w7lh1ijf` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=122 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_invoices`
--

LOCK TABLES `sales_invoices` WRITE;
/*!40000 ALTER TABLE `sales_invoices` DISABLE KEYS */;
INSERT INTO `sales_invoices` VALUES (3,11.00,'2025-08-05','sda',11.00,11.00,11.00,'2025-08-11','1',11.00,'Cash','111','Cash',111111.00,'Completed',11.00,3,NULL,NULL,NULL,NULL,NULL),(4,0.00,NULL,'',0.00,0.00,0.00,NULL,'',0.00,NULL,'',NULL,0.00,NULL,0.00,4,NULL,NULL,NULL,NULL,NULL),(5,0.00,NULL,'',0.00,0.00,0.00,NULL,'',0.00,NULL,'',NULL,0.00,NULL,0.00,5,NULL,NULL,NULL,NULL,NULL),(6,1470.00,'2025-08-01','Admin',2000.00,2940.00,3.00,'2025-08-01','INV20250801-001',98000.00,'UPI','New year sale','Cash',1470.00,'Completed',100000.00,6,NULL,NULL,NULL,NULL,NULL),(7,1470.00,'2025-08-01','Admin',2000.00,2940.00,3.00,'2025-08-01','INV20250801-001',98000.00,'UPI','New year sale','Cash',1470.00,'Completed',100000.00,7,NULL,NULL,NULL,NULL,NULL),(12,2175.00,'2025-08-05','Sales Executive',5000.00,4350.00,3.00,'2025-08-05','INV20250805-004',145000.00,'Bank Transfer','Wedding season offer','Credit',2175.00,'Pending',150000.00,12,NULL,NULL,NULL,NULL,NULL),(13,2175.00,'2025-08-05','Sales Executive',5000.00,4350.00,3.00,'2025-08-05','INV20250805-004',145000.00,'Bank Transfer','Wedding season offer','Credit',2175.00,'Pending',150000.00,13,NULL,NULL,NULL,NULL,NULL),(14,2175.00,'2025-08-05','Sales Executive',5000.00,4350.00,3.00,'2025-08-05','INV20250805-004',145000.00,'Bank Transfer','Wedding season offer','Credit',2175.00,'Pending',150000.00,14,NULL,NULL,NULL,NULL,NULL),(15,2175.00,'2025-08-05','Sales Executive',5000.00,4350.00,3.00,'2025-08-05','INV20250805-004',145000.00,'Bank Transfer','Payment received in full.','Credit',2175.00,'Completed',150000.00,15,NULL,NULL,NULL,NULL,NULL),(16,100.00,'2025-08-14','ab',100.00,1001.00,100.00,'2025-08-14','100',100.00,'Card','no','Credit',100.00,'Completed',55000.00,16,NULL,NULL,NULL,NULL,NULL),(17,2175.00,'2025-08-05','Sales Executive',5000.00,4350.00,3.00,'2025-08-05','INV20250805-004',145000.00,'Bank Transfer','Wedding season offer','Credit',2175.00,'Pending',150000.00,17,NULL,NULL,NULL,NULL,NULL),(18,2175.00,'2025-08-05','Sales Executive',5000.00,4350.00,3.00,'2025-08-05','INV20250805-004',145000.00,'Bank Transfer','Wedding season offer','Credit',2175.00,'Pending',150000.00,18,NULL,NULL,NULL,NULL,NULL),(19,2175.00,'2025-08-05','Sales Executive',5000.00,4350.00,3.00,'2025-08-05','INV20250805-005',145000.00,'Bank Transfer','Wedding season offer','Credit',2175.00,'Pending',150000.00,19,NULL,NULL,NULL,NULL,NULL),(20,600.00,'2025-08-13','Admin',1000.00,1200.00,3.00,'2025-08-13','INV20250813-001',41200.00,'Card','Birthday gift purchase.','Cash',600.00,'Completed',41000.00,20,NULL,NULL,NULL,NULL,NULL),(21,600.00,'2025-08-13','Admin',1000.00,1200.00,3.00,'2025-08-13','INV20250813-001',41200.00,'Card','Birthday gift purchase.','Cash',600.00,'Completed',41000.00,21,NULL,NULL,NULL,NULL,NULL),(22,600.00,'2025-08-13','Admin',1000.00,1200.00,3.00,'2025-08-13','INV20250813-001',41200.00,'Card','Birthday gift purchase.','Cash',600.00,'Completed',41000.00,22,NULL,NULL,NULL,NULL,NULL),(23,600.00,'2025-08-13','Admin',1000.00,1200.00,3.00,'2025-08-13','INV20250813-001',41200.00,'Card','Birthday gift purchase.','Cash',600.00,'Completed',41000.00,23,NULL,NULL,NULL,NULL,NULL),(24,600.00,'2025-08-13','Admin',1000.00,1200.00,3.00,'2025-08-13','INV20250813-001',41200.00,'Card','Birthday gift purchase.','Cash',600.00,'Completed',41000.00,24,NULL,NULL,NULL,NULL,NULL),(25,600.00,'2025-08-13','Admin',1000.00,1200.00,3.00,'2025-08-13','INV20250813-001',41200.00,'Card','Birthday gift purchase.','Cash',600.00,'Completed',41000.00,25,NULL,NULL,NULL,NULL,NULL),(26,600.00,'2025-08-13','Admin',1000.00,1200.00,3.00,'2025-08-13','INV20250813-001',41200.00,'Card','Birthday gift purchase.','Cash',600.00,'Completed',41000.00,26,NULL,NULL,NULL,NULL,NULL),(27,600.00,'2025-08-13','Admin',1000.00,1200.00,3.00,'2025-08-13','INV20250813-001',41200.00,'Card','Birthday gift purchase.','Cash',600.00,'Completed',41000.00,27,NULL,NULL,NULL,NULL,NULL),(29,600.00,'2025-08-13','Admin',1000.00,1200.00,3.00,'2025-08-13','INV20250813-001',41200.00,'Card','Birthday gift purchase.','Cash',600.00,'Completed',41000.00,28,NULL,NULL,NULL,NULL,NULL),(30,1.00,'2025-08-18','ra',11.00,1.00,1.00,'2025-08-18','110',2000.00,'Cash','qwe','Cash',1.00,'Completed',1000.00,29,NULL,NULL,NULL,NULL,NULL),(31,600.00,'2025-08-13','Admin',1000.00,1200.00,3.00,'2025-08-13','INV20250813-001',41200.00,'Card','Birthday gift purchase.','Cash',600.00,'Completed',41000.00,30,NULL,NULL,NULL,NULL,NULL),(32,600.00,'2025-08-13','Admin',1000.00,1200.00,3.00,'2025-08-13','INV20250813-001',41200.00,'Card','Birthday gift purchase.','Cash',600.00,'Completed',41000.00,31,NULL,NULL,NULL,NULL,NULL),(33,1.00,'2025-08-30','sd',1.00,1.00,12.00,'2025-08-30','123',12222.00,'Cash','sd','Cash',2.00,'Completed',12.00,32,NULL,NULL,NULL,NULL,NULL),(35,1.00,'2025-09-30','df',1.00,1.00,1.00,'2025-10-07','11222',1.00,'Cash','sef','Cash',1.00,'PAID',1232113.00,34,-1232112.00,1232113.00,NULL,NULL,NULL),(36,100.00,'2025-09-04','ravi',3.00,100.00,1.00,'2025-09-04','1000',1500000.00,'UPI','customer pending','Credit',120.00,'Pending',199999.00,35,NULL,NULL,NULL,NULL,NULL),(37,1.00,'2025-09-04','A',1.00,1.00,1.00,'2025-09-04','111',112211.00,'Cash','SDF','Cash',1.00,'Completed',123121.00,36,NULL,NULL,NULL,NULL,NULL),(38,1.00,'2025-09-13','prashanth',1.00,1.00,1.00,'2025-09-13','9900',1111.00,'Cash','sdf','Cash',1.00,'Completed',1200.00,37,NULL,NULL,NULL,NULL,NULL),(39,2.00,'2025-09-13','prashanthkumar',2.00,350.00,3.00,'2025-09-13','inc1234',1200.00,'UPI','sdf','Cash',3.00,'Completed',19090.00,38,NULL,NULL,NULL,NULL,NULL),(40,123.00,'2025-09-13','prashanth',2.00,120.00,2.00,'2025-09-13','inc4321',10000.00,'UPI','sdf','Credit',12.00,'Completed',190901.00,39,NULL,NULL,NULL,NULL,NULL),(41,12.00,'2025-09-13','we',4.00,12.00,341.00,'2025-09-13','inc4312',12.00,'Cash','123','Cash',12.00,'Completed',12301.00,40,NULL,NULL,NULL,NULL,NULL),(42,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-0001',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,43,NULL,NULL,NULL,NULL,NULL),(43,6334.50,'2025-09-15',NULL,12.00,12669.00,3.00,'2025-09-15','INV-2025-0001',434957.00,'Cash','df',NULL,6334.50,'Completed',422300.00,44,NULL,NULL,NULL,NULL,NULL),(44,11302.50,'2025-09-15',NULL,3.00,22605.00,3.00,'2025-09-15','INV-2025-0001',776102.00,'by hand','sd',NULL,11302.50,'Completed',753500.00,45,NULL,NULL,NULL,NULL,NULL),(45,0.00,'2025-09-15',NULL,1.00,0.00,0.00,'2025-09-15','INV-2025-0001',1300569.00,'by na','df',NULL,0.00,'Pending',1300570.00,46,NULL,NULL,NULL,NULL,NULL),(46,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-000001',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,43,NULL,NULL,NULL,NULL,NULL),(47,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-000001',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,43,NULL,NULL,NULL,NULL,NULL),(48,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-000001',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,43,NULL,NULL,NULL,NULL,NULL),(49,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-000001',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,43,NULL,NULL,NULL,NULL,NULL),(50,0.00,'2025-09-15',NULL,450.00,0.00,0.00,'2025-09-15','INV-2025-000001',44000.00,'UPI','Customer requested gift wrapping.',NULL,0.00,'Pending',44450.00,43,NULL,NULL,NULL,NULL,NULL),(51,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-000001',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,43,NULL,NULL,NULL,NULL,NULL),(52,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-000001',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,43,NULL,NULL,NULL,NULL,NULL),(53,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-000001',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,47,NULL,NULL,NULL,NULL,NULL),(54,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-000001',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,47,NULL,NULL,NULL,NULL,NULL),(55,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-000001',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,47,NULL,NULL,NULL,NULL,NULL),(56,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-000001',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,47,NULL,NULL,NULL,NULL,NULL),(57,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-000001',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,47,NULL,NULL,NULL,NULL,NULL),(58,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-000002',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,47,NULL,NULL,NULL,NULL,NULL),(59,666.75,'2025-09-15',NULL,450.00,1333.50,3.00,'2025-09-15','INV-2025-000003',45333.50,'UPI','Customer requested gift wrapping.',NULL,666.75,'Completed',44450.00,47,NULL,NULL,NULL,NULL,NULL),(60,1801.83,'2025-09-15',NULL,0.00,3603.66,3.00,'2025-09-15','INV-2025-000004',123725.66,NULL,'sd',NULL,1801.83,'Completed',120122.00,48,NULL,NULL,NULL,NULL,NULL),(61,0.03,'2025-09-15',NULL,0.00,0.06,3.00,'2025-09-15','INV-2025-00005',2.06,NULL,'sdf',NULL,0.03,'Completed',2.00,49,NULL,NULL,NULL,NULL,NULL),(62,1.98,'2025-09-15',NULL,0.00,3.96,3.00,'2025-09-15','INV-2025-00006',135.96,NULL,'sad',NULL,1.98,'Completed',132.00,50,NULL,NULL,NULL,NULL,NULL),(63,0.00,'2025-09-15',NULL,0.00,0.00,0.00,'2025-09-15','INV-2025-000007',3.00,NULL,'sdf',NULL,0.00,'Pending',3.00,51,NULL,NULL,NULL,NULL,NULL),(64,0.00,'2025-09-15',NULL,0.00,0.00,0.00,'2025-09-15','INV-2025-000008',1234.00,NULL,'sdf',NULL,0.00,'Pending',1234.00,53,NULL,NULL,NULL,NULL,NULL),(65,0.00,'2025-09-15',NULL,1.00,0.00,0.00,'2025-09-15','INV-2025-000009',331199.00,NULL,'sddf',NULL,0.00,'PAID',331200.00,54,0.00,331199.00,NULL,NULL,NULL),(66,0.00,'2025-09-16',NULL,0.00,0.00,0.00,'2025-09-16','INV-2025-000010',110300.00,NULL,'no',NULL,0.00,'PAID',110300.00,55,0.00,110300.00,NULL,NULL,NULL),(67,0.00,'2025-09-16',NULL,450.00,1333.50,3.00,'2025-09-16','INV-2025-000011',45334.00,'UPI','Customer requested gift wrapping.',NULL,0.00,'Completed',44450.00,47,0.00,0.00,0.50,1333.50,NULL),(68,0.00,'2025-09-16',NULL,0.00,1654.50,3.00,'2025-09-16','INV-2025-000012',56805.00,'Cash','sd',NULL,0.00,'Completed',55150.00,56,0.00,0.00,0.50,1654.50,NULL),(69,0.00,'2025-09-16',NULL,450.00,1333.50,3.00,'2025-09-16','INV-2025-000013',45334.00,'UPI','Customer requested gift wrapping.',NULL,0.00,'Completed',44450.00,47,0.00,0.00,0.50,1333.50,NULL),(70,0.00,'2025-09-16',NULL,450.00,1333.50,3.00,'2025-09-16','INV-2025-000014',45334.00,'UPI','Customer requested gift wrapping.',NULL,0.00,'Completed',44450.00,47,0.00,0.00,0.50,1333.50,NULL),(71,0.00,'2025-09-16',NULL,450.00,1333.50,3.00,'2025-09-16','INV-2025-000015',45334.00,'UPI','Customer requested gift wrapping.',NULL,0.00,'Completed',44450.00,47,0.00,0.00,0.50,1333.50,NULL),(72,0.00,'2025-09-16',NULL,0.00,19740.00,3.00,'2025-09-16','INV-2025-000016',677740.00,NULL,'',NULL,0.00,'PAID',658000.00,57,0.00,677740.00,0.00,19740.00,NULL),(73,0.00,'2025-09-16',NULL,0.00,30.27,3.00,'2025-09-16','INV-2025-000017',1039.00,NULL,'sd',NULL,0.00,'PAID',1008.99,58,0.00,1039.00,-0.26,30.27,NULL),(74,0.00,'2025-09-16',NULL,0.00,90.86,3.00,'2025-09-16','INV-2025-000018',3120.00,'Card','sadf',NULL,0.00,'PAID',3028.79,59,-318092.00,321212.00,0.35,90.86,NULL),(75,0.00,'2025-09-16',NULL,0.00,30.27,3.00,'2025-09-16','INV-2025-000019',1039.00,NULL,'',NULL,0.00,'PAID',1008.99,60,0.00,1039.00,-0.26,30.27,NULL),(76,0.00,'2025-09-16',NULL,0.00,30.27,3.00,'2025-09-16','INV-2025-000020',1039.00,'UPI','asdf',NULL,0.00,'PAID',1008.99,61,0.00,1039.00,-0.26,30.27,NULL),(77,0.00,'2025-09-16',NULL,0.00,336.66,3.00,'2025-09-16','INV-2025-000021',11559.00,'UPI','sdf',NULL,0.00,'PAID',11222.11,62,-1133.00,12692.00,0.23,336.66,NULL),(78,0.00,'2025-09-16',NULL,0.00,0.00,0.00,'2025-09-16','INV-2025-000022',1010.00,'UPI','sdf',NULL,0.00,'PAID',1010.00,63,-1040.00,1010.00,0.00,0.00,NULL),(79,0.00,'2025-09-17',NULL,0.00,0.00,0.00,'2025-09-17','INV-2025-000023',1009.00,'notes','',NULL,0.00,'PAID',1008.99,64,-1009.00,2018.00,0.01,0.00,NULL),(80,0.00,'2025-09-17',NULL,110.99,0.00,0.00,'2025-09-17','INV-2025-000024',10988.00,'cash','sdf',NULL,0.00,'PAID',11098.89,65,-11043.00,10988.00,0.10,0.00,NULL),(81,0.00,'2025-09-17',NULL,10.10,30.00,3.00,'2025-09-17','INV-2025-000025',1030.00,'Card','sd',NULL,0.00,'PAID',1010.00,66,0.00,1030.00,0.10,30.00,NULL),(82,0.00,'2025-09-17',NULL,40.40,0.00,0.00,'2025-09-17','INV-2025-000026',1980.00,'Card','',NULL,0.00,'PAID',2020.00,67,0.00,1980.00,0.40,0.00,NULL),(83,0.00,'2025-09-17',NULL,0.00,0.00,0.00,'2025-09-17','INV-2025-000027',1010.00,'Card','',NULL,0.00,'PAID',1010.00,68,-1825.00,2835.00,0.00,0.00,NULL),(84,0.00,'2025-09-17',NULL,0.00,0.00,0.00,'2025-09-17','INV-2025-000028',1010.00,'cash','',NULL,0.00,'PAID',1010.00,69,-1152.00,1010.00,0.00,0.00,NULL),(85,0.00,'2025-09-17',NULL,0.00,0.00,0.00,'2025-09-17','INV-2025-000029',1010.00,'UPI','asd',NULL,0.00,'Cancelled',1010.00,70,0.00,1030.00,0.00,0.00,NULL),(86,0.00,'2025-09-17',NULL,0.00,0.00,0.00,'2025-09-17','INV-2025-000030',1010.00,'Card','sdf',NULL,0.00,'PAID',1010.00,71,0.00,1010.00,0.00,0.00,NULL),(87,0.00,'2025-09-17',NULL,0.00,0.00,0.00,'2025-09-17','INV-2025-000031',1010.00,'UPI','df',NULL,0.00,'PAID',1010.00,72,-1031.00,2041.00,0.00,0.00,NULL),(88,0.00,'2025-09-17',NULL,0.00,0.00,0.00,'2025-09-17','INV-2025-000032',2020.00,'Card','sdf',NULL,0.00,'Cancelled',2020.00,73,-21.00,2000.00,0.00,0.00,NULL),(89,0.00,'2025-09-17',NULL,0.00,0.00,0.00,'2025-09-17','INV-2025-000033',1010.00,'Card','sdf',NULL,0.00,'Cancelled',1010.00,74,-1061.00,2071.00,0.00,0.00,NULL),(90,0.00,'2025-09-17',NULL,0.00,0.00,0.00,'2025-09-17','INV-2025-000034',1010.00,'Bank Transfer','asd',NULL,0.00,'Cancelled',1010.00,75,-1030.00,2040.00,0.00,0.00,NULL),(91,0.00,'2025-09-17',NULL,10.10,30.00,3.00,'2025-09-17','INV-2025-000035',1030.00,'by hand','asdf',NULL,0.00,'PAID',1010.00,76,-3090.00,4120.00,0.10,30.00,NULL),(92,0.00,'2025-09-17',NULL,0.00,30.30,3.00,'2025-09-17','INV-2025-000036',1040.00,'Card','',NULL,0.00,'PAID',1010.00,77,0.00,1040.00,-0.30,30.30,NULL),(93,0.00,'2025-09-17',NULL,10.09,29.97,3.00,'2025-09-17','INV-2025-000037',1029.00,'Card','',NULL,0.00,'PAID',1008.99,78,0.00,1029.00,0.13,29.97,NULL),(94,0.00,'2025-09-18',NULL,10.10,30.00,3.00,'2025-09-18','INV-2025-000038',1030.00,'ihdf','sdf',NULL,0.00,'Partially Exchanged',1010.00,79,0.00,1030.00,0.10,30.00,NULL),(95,0.00,'2025-09-18',NULL,0.00,30.30,3.00,'2025-09-18','INV-2025-000039',1040.00,'UPI','',NULL,0.00,'CANCELLED',1010.00,48,0.00,0.00,-0.30,30.30,1040.00),(96,0.00,'2025-09-18',NULL,0.00,30.30,3.00,'2025-09-18','INV-2025-000040',1040.00,'UPI','sdf',NULL,0.00,'CANCELLED',1010.00,80,-100.00,0.00,-0.30,30.30,1040.00),(97,0.00,'2025-09-18',NULL,0.00,30.30,3.00,'2025-09-18','INV-2025-000041',1040.00,'UPI','',NULL,0.00,'CANCELLED',1010.00,73,0.00,0.00,-0.30,30.30,1040.00),(98,0.00,'2025-09-18',NULL,0.00,30.30,3.00,'2025-09-18','INV-2025-000042',1040.00,'UPI','',NULL,0.00,'CANCELLED',1010.00,81,0.00,0.00,-0.30,30.30,1040.00),(99,0.00,'2025-09-18',NULL,0.00,30.30,3.00,'2025-09-18','INV-2025-000043',1040.00,'Card','dxfa',NULL,0.00,'CANCELLED',1010.00,82,-210.00,0.00,-0.30,30.30,1040.00),(100,0.00,'2025-09-18',NULL,0.00,30.00,3.00,'2025-09-18','INV-2025-000044',1030.00,'UPI','',NULL,0.00,'CANCELLED',1000.00,83,0.00,0.00,0.00,30.00,1030.00),(101,0.00,'2025-09-18',NULL,0.00,30.30,3.00,'2025-09-18','INV-2025-000045',1040.00,'UPI','',NULL,0.00,'CANCELLED',1010.00,84,-80.00,0.00,-0.30,30.30,1040.00),(102,0.00,'2025-09-18',NULL,0.00,30.00,3.00,'2025-09-18','INV-2025-000046',1030.00,'UPI','wer',NULL,0.00,'Partially Exchanged',1000.00,85,1000.00,30.00,0.00,30.00,1030.00),(103,0.00,'2025-09-18',NULL,121.20,178.16,3.00,'2025-09-18','INV-2025-000047',6117.00,'notes','',NULL,0.00,'Partially Returned',6060.00,86,0.00,0.00,0.04,178.16,6117.00),(104,0.00,'2025-09-19',NULL,0.00,30.30,3.00,'2025-09-19','INV-2025-000048',1040.00,'Card','',NULL,0.00,'CANCELLED',1010.00,87,0.00,0.00,-0.30,30.30,1040.00),(105,0.00,'2025-09-19',NULL,0.00,30.30,3.00,'2025-09-19','INV-2025-000049',1040.00,'UPI','asdf',NULL,0.00,'CANCELLED',1010.00,87,0.00,0.00,-0.30,30.30,1040.00),(106,0.00,'2025-09-19',NULL,0.00,30.30,3.00,'2025-09-19','INV-2025-000050',1040.00,'Card','',NULL,0.00,'CANCELLED',1010.00,88,0.00,0.00,-0.30,30.30,1040.00),(107,0.00,'2025-09-19',NULL,0.00,30.30,3.00,'2025-09-19','INV-2025-000051',1040.00,'UPI','',NULL,0.00,'PENDING',1010.00,48,0.00,0.00,-0.30,30.30,1040.00),(108,0.00,'2025-09-19',NULL,0.00,30.30,3.00,'2025-09-19','INV-2025-000052',1040.00,'UPI','sdf',NULL,0.00,'CANCELLED',1010.00,89,0.00,0.00,-0.30,30.30,1040.00),(109,0.00,'2025-09-19',NULL,0.00,30.30,3.00,'2025-09-19','INV-2025-000053',1040.00,'Card','',NULL,0.00,'PENDING',1010.00,87,0.00,0.00,-0.30,30.30,1040.00),(110,0.00,'2025-09-19',NULL,0.00,30.30,3.00,'2025-09-19','INV-2025-000054',1040.00,'UPI','',NULL,0.00,'CANCELLED',1010.00,90,0.00,0.00,-0.30,30.30,1040.00),(111,300.00,'2025-09-19',NULL,202.02,600.00,3.00,'2025-09-19','INV-2025-000055',20600.00,'Card','',NULL,300.00,'Partially Returned',20202.02,91,0.00,0.00,0.00,0.00,20600.00),(112,15.15,'2025-09-19',NULL,0.00,30.30,3.00,'2025-09-19','INV-2025-000056',1040.00,'UPI','',NULL,15.15,'PENDING',1010.00,92,0.00,0.00,-0.30,0.00,1040.00),(113,149.99,'2025-09-19',NULL,101.00,299.97,3.00,'2025-09-19','INV-2025-000057',10299.00,'UPI','',NULL,149.98,'Refunded',10100.00,93,0.00,0.00,0.03,0.00,10299.00),(114,15.15,'2025-09-19',NULL,0.00,30.30,3.00,'2025-09-19','INV-2025-000058',1040.00,'Card','ASDF',NULL,15.15,'Partially Returned',1010.00,94,0.00,1040.00,-0.30,0.00,1040.00),(115,15.00,'2025-09-19',NULL,10.10,30.00,3.00,'2025-09-19','INV-2025-000059',1030.00,'UPI','asdf',NULL,15.00,'Partially Exchanged',1010.00,95,0.00,1030.00,0.10,0.00,1030.00),(116,151.50,'2025-09-20',NULL,0.00,303.00,3.00,'2025-09-20','INV-2025-000060',10403.00,'UPI','',NULL,151.50,'CANCELLED',10100.00,87,0.00,0.00,0.00,0.00,10403.00),(117,15.00,'2025-09-20',NULL,10.10,30.00,3.00,'2025-09-20','INV-2025-000061',1030.00,'Card','',NULL,15.00,'CANCELLED',1010.00,96,0.00,0.00,0.10,0.00,1030.00),(118,166.65,'2025-09-20',NULL,0.00,333.30,3.00,'2025-09-20','INV-2025-000062',11443.00,'UPI','',NULL,166.65,'Partially Paid',11110.00,97,0.00,10212.00,-0.30,0.00,1231.00),(119,15.15,'2025-09-20',NULL,0.00,30.30,3.00,'2025-09-20','INV-2025-000063',1040.00,'Card','',NULL,15.15,'Partially Exchanged',1010.00,98,0.00,0.00,-0.30,0.00,1040.00),(120,15.15,'2025-09-20',NULL,0.00,30.30,3.00,'2025-09-20','INV-2025-000064',1040.00,'UPI','',NULL,15.15,'CANCELLED',1010.00,99,0.00,0.00,-0.30,0.00,1040.00),(121,163.50,'2025-09-20',NULL,110.10,327.00,3.00,'2025-09-20','INV-2025-000065',11227.00,'Card','sdf',NULL,163.50,'Refunded',11010.00,100,0.00,0.00,0.10,0.00,11227.00);
/*!40000 ALTER TABLE `sales_invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_items`
--

DROP TABLE IF EXISTS `sales_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_items` (
  `sales_item_id` bigint NOT NULL AUTO_INCREMENT,
  `gross_weight` double DEFAULT NULL,
  `hsn_code` varchar(255) DEFAULT NULL,
  `item_id` varchar(255) DEFAULT NULL,
  `item_name` varchar(255) DEFAULT NULL,
  `making_charge` decimal(38,2) DEFAULT NULL,
  `net_weight` double DEFAULT NULL,
  `purity` varchar(255) DEFAULT NULL,
  `rate_per_gram` decimal(38,2) DEFAULT NULL,
  `tax_amount` double DEFAULT NULL,
  `total_price` decimal(38,2) DEFAULT NULL,
  `wastage_percent` double DEFAULT NULL,
  `invoice_id` bigint DEFAULT NULL,
  `discount_percent` decimal(38,2) DEFAULT NULL,
  `sub_total` decimal(38,2) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`sales_item_id`),
  KEY `FKhru2t526xaq7mdlav6qr0cy8r` (`invoice_id`),
  CONSTRAINT `FKhru2t526xaq7mdlav6qr0cy8r` FOREIGN KEY (`invoice_id`) REFERENCES `sales_invoices` (`invoice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=160 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_items`
--

LOCK TABLES `sales_items` WRITE;
/*!40000 ALTER TABLE `sales_items` DISABLE KEYS */;
INSERT INTO `sales_items` VALUES (53,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,42,NULL,NULL,NULL),(54,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,42,NULL,NULL,NULL),(55,11,'916',NULL,'gold ring',2300.00,12,'22',35000.00,NULL,422300.00,NULL,43,NULL,NULL,NULL),(56,12,'9162',NULL,'gold ring',3500.00,15,'22',50000.00,NULL,753500.00,NULL,44,NULL,NULL,NULL),(57,12,'hsn123',NULL,'gold ring',320.00,14,'22',50000.00,NULL,700320.00,NULL,45,NULL,NULL,NULL),(58,12,'hsn123',NULL,'gold bangale',250.00,12,'22',50000.00,NULL,600250.00,NULL,45,NULL,NULL,NULL),(59,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,46,NULL,NULL,NULL),(60,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,46,NULL,NULL,NULL),(61,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,47,NULL,NULL,NULL),(62,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,47,NULL,NULL,NULL),(63,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,48,NULL,NULL,NULL),(64,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,48,NULL,NULL,NULL),(65,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,49,NULL,NULL,NULL),(66,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,49,NULL,NULL,NULL),(67,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,50,NULL,NULL,NULL),(68,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,50,NULL,NULL,NULL),(69,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,51,NULL,NULL,NULL),(70,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,51,NULL,NULL,NULL),(71,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,52,NULL,NULL,NULL),(72,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,52,NULL,NULL,NULL),(73,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,53,NULL,NULL,NULL),(74,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,53,NULL,NULL,NULL),(75,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,54,NULL,NULL,NULL),(76,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,54,NULL,NULL,NULL),(77,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,55,NULL,NULL,NULL),(78,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,55,NULL,NULL,NULL),(79,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,56,NULL,NULL,NULL),(80,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,56,NULL,NULL,NULL),(81,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,57,NULL,NULL,NULL),(88,1,'212',NULL,'df',1.00,1,'122',1.00,NULL,2.00,NULL,61,NULL,NULL,NULL),(89,11,'211',NULL,'sd',11.00,11,'11',11.00,NULL,132.00,NULL,62,NULL,NULL,NULL),(90,1,'12',NULL,'og',1.00,1,'1',2.00,NULL,3.00,NULL,63,NULL,NULL,NULL),(91,12,'299',NULL,'gold rignuu',1222.00,1,'22',12.00,NULL,1234.00,NULL,64,NULL,NULL,NULL),(92,20,'hsn123',NULL,'gold chainnn',1200.00,22,'22',15000.00,NULL,331200.00,NULL,65,NULL,NULL,NULL),(93,10,'7111',NULL,'gold coin1',150.00,11,'22',5000.00,NULL,55150.00,NULL,66,NULL,NULL,NULL),(94,10,'711',NULL,'gold coin2',150.00,11,'22',5000.00,NULL,55150.00,NULL,66,NULL,NULL,NULL),(95,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,67,NULL,NULL,NULL),(96,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,67,NULL,NULL,NULL),(97,10,'744',NULL,'gold coin 3',150.00,11,'22',5000.00,NULL,55150.00,NULL,68,NULL,NULL,NULL),(98,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,69,NULL,NULL,NULL),(99,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,69,NULL,NULL,NULL),(100,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,70,NULL,NULL,NULL),(101,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,70,NULL,NULL,NULL),(102,5.2,'7113',NULL,'22K Gold Ring',4500.00,5,'22K',6800.00,NULL,38500.00,NULL,71,NULL,NULL,NULL),(103,50,'7113',NULL,'Silver Anklet',1200.00,50,'92.5%',95.00,NULL,5950.00,NULL,71,NULL,NULL,NULL),(104,10,'7112',NULL,'gold coin4',1500.00,11,'22',5000.00,NULL,56500.00,NULL,72,NULL,NULL,NULL),(105,11,'711',NULL,'gold coin2',1500.00,12,'22',50000.00,NULL,601500.00,NULL,72,NULL,NULL,NULL),(106,1,'7113',NULL,'gold',9.99,1,'22',999.00,NULL,1008.99,NULL,73,NULL,NULL,NULL),(107,2,'7113',NULL,'gold',20.00,2,'22',999.90,NULL,2019.80,NULL,74,NULL,NULL,NULL),(108,1,'123',NULL,'gold',9.99,1,'22',999.00,NULL,1008.99,NULL,74,NULL,NULL,NULL),(109,1,'7111',NULL,'gold',9.99,1,'',999.00,NULL,1008.99,NULL,75,NULL,NULL,NULL),(110,1,'7113',NULL,'gold',9.99,1,'22',999.00,NULL,1008.99,NULL,76,NULL,NULL,NULL),(111,1,'555555',NULL,'gold',111.11,1,'22',11111.00,NULL,11222.11,NULL,77,NULL,NULL,NULL),(112,1,'777777',NULL,'gold',10.00,1,'22',1000.00,NULL,1010.00,NULL,78,NULL,NULL,NULL),(113,1,'7113',NULL,'gold1',9.99,1,'22',999.00,NULL,1008.99,NULL,79,NULL,NULL,NULL),(114,11,'2288',NULL,'gold ring1',109.89,11,'22',999.00,NULL,11098.89,NULL,80,NULL,NULL,NULL),(115,1,'22',NULL,'gold1',10.00,1,'22',1000.00,NULL,1010.00,NULL,81,NULL,NULL,NULL),(116,1,'1133',NULL,'gold44',20.00,1,'22',2000.00,NULL,2020.00,NULL,82,NULL,NULL,NULL),(117,1,'hsn121',NULL,'gold5',10.00,1,'22',1000.00,NULL,1010.00,NULL,83,NULL,NULL,NULL),(118,1,'1111',NULL,'gold6',10.00,1,'22',1000.00,NULL,1010.00,NULL,84,NULL,NULL,NULL),(119,1,'ds',NULL,'gold7',10.00,1,'22',1000.00,NULL,1010.00,NULL,85,NULL,NULL,NULL),(120,1,'2222',NULL,'gold1',10.00,1,'22',1000.00,NULL,1010.00,NULL,86,NULL,NULL,NULL),(121,1,'2121',NULL,'gold coin1',10.00,1,'22',1000.00,NULL,1010.00,NULL,87,NULL,NULL,NULL),(122,2,'999',NULL,'goldcoin 2',20.00,2,'22',1000.00,NULL,2020.00,NULL,88,NULL,NULL,NULL),(123,1,'7122',NULL,'gold ring',10.00,1,'22',1000.00,NULL,1010.00,NULL,89,NULL,NULL,NULL),(124,1,'222',NULL,'gold ring 1',10.00,1,'22',1000.00,NULL,1010.00,NULL,90,NULL,NULL,NULL),(125,1,'2121',NULL,'gold ring12',10.00,1,'22',1000.00,NULL,1010.00,NULL,91,NULL,NULL,NULL),(126,1,'121',NULL,'gold',10.00,1,'22',1000.00,NULL,1010.00,NULL,92,NULL,NULL,NULL),(127,1,'777',NULL,'gold coin',9.99,1,'22',999.00,NULL,1008.99,NULL,93,NULL,NULL,NULL),(128,1,'7113',NULL,'gold coin1',10.00,1,'22',1000.00,NULL,1010.00,NULL,94,NULL,NULL,NULL),(129,1,'77113',NULL,'gold ring1',10.00,1,'22',1000.00,NULL,1010.00,NULL,95,NULL,NULL,NULL),(130,1,'71103',NULL,'gold 2',10.00,1,'22',1000.00,NULL,1010.00,NULL,96,NULL,NULL,NULL),(131,1,'11',NULL,'gold coin3',10.00,1,'22',1000.00,NULL,1010.00,NULL,97,NULL,NULL,NULL),(132,1,'111',NULL,'gold1',10.00,1,'1',1000.00,NULL,1010.00,NULL,98,NULL,NULL,NULL),(133,1,'22',NULL,'gold ring11',10.00,1,'22',1000.00,NULL,1010.00,NULL,99,NULL,NULL,NULL),(134,1,'11',NULL,'gold12',0.00,1,'22',1000.00,NULL,1000.00,NULL,100,NULL,NULL,NULL),(135,1,'1232',NULL,'sdf',10.00,1,'22',1000.00,NULL,1010.00,NULL,101,NULL,NULL,NULL),(136,1,'21312',NULL,'er',0.00,1,'22',1000.00,NULL,1000.00,NULL,102,NULL,NULL,NULL),(137,1,'7113',NULL,'gold ring 1',10.00,1,'22',1000.00,NULL,1010.00,NULL,103,NULL,NULL,NULL),(138,2,'7113',NULL,'gold bangale',20.00,2,'22',1000.00,NULL,2020.00,NULL,103,NULL,NULL,NULL),(139,3,'7113',NULL,'gold coin1',30.00,3,'22',1000.00,NULL,3030.00,NULL,103,NULL,NULL,NULL),(140,1,'1211',NULL,'goldring',10.00,1,'22',1000.00,NULL,1010.00,NULL,104,NULL,NULL,NULL),(141,1,'7112',NULL,'goldcoin1',10.00,1,'22',1000.00,NULL,1010.00,NULL,105,NULL,NULL,NULL),(142,1,'111',NULL,'gold coin1',10.00,1,'22',1000.00,NULL,1010.00,NULL,106,NULL,NULL,NULL),(143,1,'7113',NULL,'sdf',10.00,1,'22',1000.00,NULL,1010.00,NULL,107,NULL,NULL,NULL),(144,1,'7113',NULL,'gold1',10.00,1,'22',1000.00,NULL,1010.00,NULL,108,NULL,NULL,NULL),(145,1,'7113',NULL,'goldring',10.00,1,'22',1000.00,NULL,1010.00,NULL,109,NULL,NULL,NULL),(146,1,'7113',NULL,'GOLDRING',10.00,1,'22',1000.00,NULL,1010.00,NULL,110,NULL,NULL,NULL),(147,2,'1234',NULL,'goldin',200.02,2,'22',10001.00,NULL,20202.02,NULL,111,NULL,NULL,NULL),(148,1,'7113',NULL,'sd',10.00,1,'22',1000.00,NULL,1010.00,NULL,112,NULL,NULL,NULL),(149,1,'63054',NULL,'gold cain',100.00,1,'22',10000.00,NULL,10100.00,NULL,113,NULL,NULL,NULL),(150,1,'9948',NULL,'GOLD123',10.00,1,'22',1000.00,NULL,1010.00,NULL,114,NULL,NULL,NULL),(151,1,'213',NULL,'gold ring',10.00,1,'22',1000.00,NULL,1010.00,NULL,115,NULL,NULL,'Returned'),(152,1,'7113',NULL,'gold ring',100.00,1,'22',10000.00,NULL,10100.00,NULL,116,NULL,NULL,NULL),(153,1,'4444',NULL,'test1 gold',10.00,1,'22',1000.00,NULL,1010.00,NULL,117,NULL,NULL,NULL),(154,1,'7113',NULL,'gold12',10.00,1,'22',1000.00,NULL,1010.00,NULL,118,NULL,NULL,NULL),(155,1,'7113',NULL,'gold t',100.00,1,'22',10000.00,NULL,10100.00,NULL,118,NULL,NULL,NULL),(156,1,'1212',NULL,'gold coiin1',10.00,1,'22',1000.00,NULL,1010.00,NULL,119,NULL,NULL,NULL),(157,1,'9090',NULL,'gold ring1',10.00,1,'22',1000.00,NULL,1010.00,NULL,120,NULL,NULL,NULL),(158,1,'7713',NULL,'gold coin1',10.00,1,'22',1000.00,NULL,1010.00,NULL,121,NULL,NULL,NULL),(159,1,'1111',NULL,'gold coin2',0.00,1,'22',10000.00,NULL,10000.00,NULL,121,NULL,NULL,NULL);
/*!40000 ALTER TABLE `sales_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_returns`
--

DROP TABLE IF EXISTS `sales_returns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_returns` (
  `return_id` bigint NOT NULL AUTO_INCREMENT,
  `handled_by` varchar(255) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `refund_mode` varchar(255) DEFAULT NULL,
  `return_amount` decimal(15,2) DEFAULT NULL,
  `return_date` date DEFAULT NULL,
  `return_reason` text,
  `invoice_id` bigint NOT NULL,
  `item_id` bigint NOT NULL,
  PRIMARY KEY (`return_id`),
  KEY `FK2049kdwikg7eurihgq3ltmkij` (`invoice_id`),
  KEY `FKkhdxdaylp178e3fi80k3jmnf1` (`item_id`),
  CONSTRAINT `FK2049kdwikg7eurihgq3ltmkij` FOREIGN KEY (`invoice_id`) REFERENCES `sales_invoices` (`invoice_id`),
  CONSTRAINT `FKkhdxdaylp178e3fi80k3jmnf1` FOREIGN KEY (`item_id`) REFERENCES `sales_items` (`sales_item_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_returns`
--

LOCK TABLES `sales_returns` WRITE;
/*!40000 ALTER TABLE `sales_returns` DISABLE KEYS */;
INSERT INTO `sales_returns` VALUES (7,'sdf',1,'Cash',1200.00,'2025-09-19','asd',103,137),(8,'dsfasd',1,'Credit Note',1040.00,'2025-09-19','sdfasd',114,150),(9,'asdf',1,'Bank',1.00,'2025-09-19','asdf',114,150),(10,'asdf',1,'Cash',12312.00,'2025-09-19','sdf',114,150),(11,'sdf',1,'Cash',1234.00,'2025-09-20','zxc',115,151),(12,'12321sadf',1,'Cash',123124.00,'2025-09-20','zdf',114,150),(13,'sdf',1,'Cash',1234.00,'2025-09-20','sadf',114,150),(14,'sdf',1,'Cash',123123.00,'2025-09-20','dsfasd',114,150),(15,'sdfasdf',1,'Cash',1221.00,'2025-09-20','sadf',116,152),(16,'sdf',1,'Cash',12122.00,'2025-09-20','zxdc',115,151),(17,'asdf',1,'Cash',1234.00,'2025-09-20','sdf',115,151),(18,'sdf',1,'Cash',1231.00,'2025-09-20','dfas',115,151),(19,'asdf',1,'Cash',1234.00,'2025-09-20','sadf',111,147),(20,'sdf',1,'Cash',1234.00,'2025-09-20','ksdg',117,153),(21,'sdfsad',1,'Cash',1223.00,'2025-09-20','asd',94,128),(22,'sdf',1,'Cash',1231.00,'2025-09-20','',118,154),(23,'asdf',1,'Cash',1040.00,'2025-09-20','',119,156),(24,'asdf',1,'Cash',10299.00,'2025-09-20','asdf',113,149),(25,'sadf',1,'Cash',11227.00,'2025-09-20','sd',121,158);
/*!40000 ALTER TABLE `sales_returns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_summary_report`
--

DROP TABLE IF EXISTS `sales_summary_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_summary_report` (
  `report_id` bigint NOT NULL AUTO_INCREMENT,
  `generated_on` datetime(6) DEFAULT NULL,
  `report_date` date DEFAULT NULL,
  `report_type` enum('DAILY','MONTHLY','YEARLY','FINANCIAL_YEAR','CUSTOM') DEFAULT NULL,
  `total_customers` int NOT NULL,
  `total_discount` decimal(19,4) DEFAULT NULL,
  `total_items_sold` int NOT NULL,
  `total_sales` decimal(19,4) DEFAULT NULL,
  `total_tax` decimal(19,4) DEFAULT NULL,
  PRIMARY KEY (`report_id`)
) ENGINE=InnoDB AUTO_INCREMENT=457 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_summary_report`
--

LOCK TABLES `sales_summary_report` WRITE;
/*!40000 ALTER TABLE `sales_summary_report` DISABLE KEYS */;
INSERT INTO `sales_summary_report` VALUES (1,'2025-09-18 12:43:09.795027','2025-09-18','DAILY',1,10.1000,1,1030.0000,30.0000),(2,'2025-09-18 12:43:20.546109','2025-09-01','MONTHLY',21,192.7800,24,1487401.0000,20408.6000),(3,'2025-09-18 12:43:30.637541','2025-01-01','YEARLY',22,193.7800,24,2719514.0000,20409.6000),(4,'2025-09-18 12:43:47.059968','2025-09-17','CUSTOM',12,191.7800,12,30131.0000,150.2700),(5,'2025-09-18 12:44:25.006737','2025-09-16','CUSTOM',19,181.6800,22,1155172.0000,20378.6000),(6,'2025-09-19 03:53:54.691835','2025-09-19','DAILY',0,0.0000,0,0.0000,0.0000),(7,'2025-09-19 03:53:54.689333','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(8,'2025-09-19 03:53:54.697578','2025-04-01','FINANCIAL_YEAR',22,193.7800,24,2719514.0000,20409.6000),(9,'2025-09-19 03:53:54.696484','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(10,'2025-09-19 03:53:54.696497','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(11,'2025-09-19 03:53:54.693076','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(12,'2025-09-19 03:53:54.692254','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(13,'2025-09-19 03:53:54.698819','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(14,'2025-09-19 03:53:54.690120','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(15,'2025-09-19 03:53:54.692954','2025-09-01','MONTHLY',21,192.7800,24,1487401.0000,20408.6000),(16,'2025-09-19 03:53:54.766195','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(17,'2025-09-19 03:53:54.768400','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(18,'2025-09-19 03:53:54.767548','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(19,'2025-09-19 03:53:54.770973','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(20,'2025-09-19 05:05:23.861680','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(21,'2025-09-19 05:05:23.858338','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(22,'2025-09-19 05:05:23.861432','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(23,'2025-09-19 05:05:23.870121','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(24,'2025-09-19 05:05:23.864156','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(25,'2025-09-19 05:05:23.863632','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(26,'2025-09-19 05:05:23.870560','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(27,'2025-09-19 05:05:23.865591','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(28,'2025-09-19 05:05:23.866604','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(29,'2025-09-19 05:05:23.865371','2025-09-19','DAILY',0,0.0000,0,0.0000,0.0000),(30,'2025-09-19 05:05:23.890823','2025-09-01','MONTHLY',21,192.7800,24,1487401.0000,20408.6000),(31,'2025-09-19 05:05:23.900585','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(32,'2025-09-19 05:05:23.908500','2025-04-01','FINANCIAL_YEAR',22,193.7800,24,2719514.0000,20409.6000),(33,'2025-09-19 05:05:23.897610','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(34,'2025-09-19 05:05:25.575779','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(35,'2025-09-19 05:05:25.576888','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(36,'2025-09-19 05:05:25.581250','2025-09-19','DAILY',0,0.0000,0,0.0000,0.0000),(37,'2025-09-19 05:05:25.596268','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(38,'2025-09-19 05:05:25.586120','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(39,'2025-09-19 05:05:25.607942','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(40,'2025-09-19 05:05:25.608591','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(41,'2025-09-19 05:05:25.609485','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(42,'2025-09-19 05:05:25.612564','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(43,'2025-09-19 05:05:25.618434','2025-09-01','MONTHLY',21,192.7800,24,1487401.0000,20408.6000),(44,'2025-09-19 05:05:25.636558','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(45,'2025-09-19 05:05:25.628163','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(46,'2025-09-19 05:05:25.629007','2025-04-01','FINANCIAL_YEAR',22,193.7800,24,2719514.0000,20409.6000),(47,'2025-09-19 05:05:25.635782','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(48,'2025-09-19 05:05:51.729712','2025-09-19','DAILY',1,0.0000,1,1040.0000,30.3000),(49,'2025-09-19 05:05:51.733646','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(50,'2025-09-19 05:05:51.737445','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(51,'2025-09-19 05:05:51.743489','2025-09-01','MONTHLY',22,192.7800,25,1488441.0000,20438.9000),(52,'2025-09-19 05:05:51.767756','2025-04-01','FINANCIAL_YEAR',23,193.7800,25,2720554.0000,20439.9000),(53,'2025-09-19 05:05:51.770781','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(54,'2025-09-19 05:05:51.758246','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(55,'2025-09-19 05:05:51.762217','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(56,'2025-09-19 05:05:51.781324','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(57,'2025-09-19 05:05:51.747605','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(58,'2025-09-19 05:05:51.782158','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(59,'2025-09-19 05:05:51.778208','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(60,'2025-09-19 05:05:51.766414','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(61,'2025-09-19 05:05:51.796879','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(62,'2025-09-19 05:06:11.418926','2025-09-19','DAILY',0,0.0000,0,0.0000,0.0000),(63,'2025-09-19 05:06:11.434846','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(64,'2025-09-19 05:06:11.440830','2025-09-01','MONTHLY',21,192.7800,24,1487401.0000,20408.6000),(65,'2025-09-19 05:06:11.447738','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(66,'2025-09-19 05:06:11.439549','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(67,'2025-09-19 05:06:11.450602','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(68,'2025-09-19 05:06:11.450209','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(69,'2025-09-19 05:06:11.440789','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(70,'2025-09-19 05:06:11.453218','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(71,'2025-09-19 05:06:11.462515','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(72,'2025-09-19 05:06:11.445476','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(73,'2025-09-19 05:06:11.473349','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(74,'2025-09-19 05:06:11.474753','2025-04-01','FINANCIAL_YEAR',22,193.7800,24,2719514.0000,20409.6000),(75,'2025-09-19 05:06:11.476109','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(76,'2025-09-19 10:44:39.737145','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(77,'2025-09-19 10:44:39.739374','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(78,'2025-09-19 10:44:39.726993','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(79,'2025-09-19 10:44:39.726944','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(80,'2025-09-19 10:44:39.735478','2025-04-01','FINANCIAL_YEAR',22,193.7800,24,2719514.0000,20409.6000),(81,'2025-09-19 10:44:39.733623','2025-09-19','DAILY',0,0.0000,0,0.0000,0.0000),(82,'2025-09-19 10:44:39.739374','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(83,'2025-09-19 10:44:39.735965','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(84,'2025-09-19 10:44:39.750016','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(85,'2025-09-19 10:44:39.749072','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(86,'2025-09-19 10:44:39.777012','2025-09-01','MONTHLY',21,192.7800,24,1487401.0000,20408.6000),(87,'2025-09-19 10:44:39.787165','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(88,'2025-09-19 10:44:39.785350','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(89,'2025-09-19 10:44:39.786209','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(90,'2025-09-19 11:28:42.818785','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(91,'2025-09-19 11:28:42.819337','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(92,'2025-09-19 11:28:42.819436','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(93,'2025-09-19 11:28:42.819517','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(94,'2025-09-19 11:28:42.818820','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(95,'2025-09-19 11:28:42.819437','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(96,'2025-09-19 11:28:42.821353','2025-09-19','DAILY',2,101.0000,2,11339.0000,330.2700),(97,'2025-09-19 11:28:42.820055','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(98,'2025-09-19 11:28:42.818749','2025-04-01','FINANCIAL_YEAR',24,294.7800,26,2730853.0000,20739.8700),(99,'2025-09-19 11:28:42.818772','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(100,'2025-09-19 11:28:42.842916','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(101,'2025-09-19 11:28:42.847129','2025-09-01','MONTHLY',23,293.7800,26,1498740.0000,20738.8700),(102,'2025-09-19 11:28:42.847784','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(103,'2025-09-19 11:28:42.846383','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(104,'2025-09-19 11:30:54.176610','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(105,'2025-09-19 11:30:54.194318','2025-09-19','DAILY',2,101.0000,2,11339.0000,330.2700),(106,'2025-09-19 11:30:54.195804','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(107,'2025-09-19 11:30:54.196342','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(108,'2025-09-19 11:30:54.203003','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(109,'2025-09-19 11:30:54.212235','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(110,'2025-09-19 11:30:54.203987','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(111,'2025-09-19 11:30:54.202970','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(112,'2025-09-19 11:30:54.208649','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(113,'2025-09-19 11:30:54.215934','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(114,'2025-09-19 11:30:54.215965','2025-09-01','MONTHLY',23,293.7800,26,1498740.0000,20738.8700),(115,'2025-09-19 11:30:54.212867','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(116,'2025-09-19 11:30:54.221929','2025-04-01','FINANCIAL_YEAR',24,294.7800,26,2730853.0000,20739.8700),(117,'2025-09-19 11:30:54.224487','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(118,'2025-09-19 11:30:54.654682','2025-09-19','DAILY',2,101.0000,2,11339.0000,330.2700),(119,'2025-09-19 11:30:54.663475','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(120,'2025-09-19 11:30:54.659701','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(121,'2025-09-19 11:30:54.664683','2025-09-01','MONTHLY',23,293.7800,26,1498740.0000,20738.8700),(122,'2025-09-19 11:30:54.654682','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(123,'2025-09-19 11:30:54.651138','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(124,'2025-09-19 11:30:54.663391','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(125,'2025-09-19 11:30:54.672701','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(126,'2025-09-19 11:30:54.674189','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(127,'2025-09-19 11:30:54.676648','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(128,'2025-09-19 11:30:54.680429','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(129,'2025-09-19 11:30:54.679814','2025-04-01','FINANCIAL_YEAR',24,294.7800,26,2730853.0000,20739.8700),(130,'2025-09-19 11:30:54.683384','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(131,'2025-09-19 11:30:54.682810','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(132,'2025-09-19 11:30:55.142215','2025-09-19','DAILY',2,101.0000,2,11339.0000,330.2700),(133,'2025-09-19 11:30:55.149801','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(134,'2025-09-19 11:30:55.146042','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(135,'2025-09-19 11:30:55.149253','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(136,'2025-09-19 11:30:55.157253','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(137,'2025-09-19 11:30:55.159987','2025-04-01','FINANCIAL_YEAR',24,294.7800,26,2730853.0000,20739.8700),(138,'2025-09-19 11:30:55.159732','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(139,'2025-09-19 11:30:55.163602','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(140,'2025-09-19 11:30:55.170527','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(141,'2025-09-19 11:30:55.168376','2025-09-01','MONTHLY',23,293.7800,26,1498740.0000,20738.8700),(142,'2025-09-19 11:30:55.166173','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(143,'2025-09-19 11:30:55.175123','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(144,'2025-09-19 11:30:55.180016','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(145,'2025-09-19 11:30:55.188031','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(146,'2025-09-19 11:30:55.350064','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(147,'2025-09-19 11:30:55.351358','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(148,'2025-09-19 11:30:55.361033','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(149,'2025-09-19 11:30:55.376517','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(150,'2025-09-19 11:30:55.369351','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(151,'2025-09-19 11:30:55.373077','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(152,'2025-09-19 11:30:55.396453','2025-09-19','DAILY',2,101.0000,2,11339.0000,330.2700),(153,'2025-09-19 11:30:55.378751','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(154,'2025-09-19 11:30:55.372240','2025-09-01','MONTHLY',23,293.7800,26,1498740.0000,20738.8700),(155,'2025-09-19 11:30:55.400130','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(156,'2025-09-19 11:30:55.395473','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(157,'2025-09-19 11:30:55.400934','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(158,'2025-09-19 11:30:55.406656','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(159,'2025-09-19 11:30:55.420856','2025-04-01','FINANCIAL_YEAR',24,294.7800,26,2730853.0000,20739.8700),(160,'2025-09-19 11:31:34.970052','2025-09-19','DAILY',1,101.0000,1,10299.0000,299.9700),(161,'2025-09-19 11:31:34.970130','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(162,'2025-09-19 11:31:34.982121','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(163,'2025-09-19 11:31:34.994419','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(164,'2025-09-19 11:31:34.993832','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(165,'2025-09-19 11:31:35.000875','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(166,'2025-09-19 11:31:35.008533','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(167,'2025-09-19 11:31:35.009110','2025-04-01','FINANCIAL_YEAR',23,294.7800,25,2729813.0000,20709.5700),(168,'2025-09-19 11:31:35.021672','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(169,'2025-09-19 11:31:35.022611','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(170,'2025-09-19 11:31:35.019250','2025-09-01','MONTHLY',22,293.7800,25,1497700.0000,20708.5700),(171,'2025-09-19 11:31:35.036613','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(172,'2025-09-19 11:31:35.083111','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(173,'2025-09-19 11:31:35.083730','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(174,'2025-09-19 11:39:39.430989','2025-09-19','DAILY',1,101.0000,1,10299.0000,299.9700),(175,'2025-09-19 11:39:39.433922','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(176,'2025-09-19 11:39:39.438558','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(177,'2025-09-19 11:39:39.442911','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(178,'2025-09-19 11:39:39.433558','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(179,'2025-09-19 11:39:39.442673','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(180,'2025-09-19 11:39:39.449571','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(181,'2025-09-19 11:39:39.450415','2025-04-01','FINANCIAL_YEAR',23,294.7800,25,2729813.0000,20709.5700),(182,'2025-09-19 11:39:39.448844','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(183,'2025-09-19 11:39:39.465765','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(184,'2025-09-19 11:39:39.458628','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(185,'2025-09-19 11:39:39.464787','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(186,'2025-09-19 11:39:39.453379','2025-09-01','MONTHLY',22,293.7800,25,1497700.0000,20708.5700),(187,'2025-09-19 11:39:39.464033','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(188,'2025-09-19 11:39:40.216641','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(189,'2025-09-19 11:39:40.222463','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(190,'2025-09-19 11:39:40.224659','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(191,'2025-09-19 11:39:40.223809','2025-09-19','DAILY',1,101.0000,1,10299.0000,299.9700),(192,'2025-09-19 11:39:40.231702','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(193,'2025-09-19 11:39:40.231062','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(194,'2025-09-19 11:39:40.238361','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(195,'2025-09-19 11:39:40.237981','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(196,'2025-09-19 11:39:40.241435','2025-09-01','MONTHLY',22,293.7800,25,1497700.0000,20708.5700),(197,'2025-09-19 11:39:40.242931','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(198,'2025-09-19 11:39:40.241376','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(199,'2025-09-19 11:39:40.247894','2025-04-01','FINANCIAL_YEAR',23,294.7800,25,2729813.0000,20709.5700),(200,'2025-09-19 11:39:40.242006','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(201,'2025-09-19 11:39:40.255157','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(202,'2025-09-19 11:39:40.430701','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(203,'2025-09-19 11:39:40.432626','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(204,'2025-09-19 11:39:40.439712','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(205,'2025-09-19 11:39:40.433552','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(206,'2025-09-19 11:39:40.450561','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(207,'2025-09-19 11:39:40.453430','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(208,'2025-09-19 11:39:40.450157','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(209,'2025-09-19 11:39:40.453165','2025-09-19','DAILY',1,101.0000,1,10299.0000,299.9700),(210,'2025-09-19 11:39:40.461897','2025-09-01','MONTHLY',22,293.7800,25,1497700.0000,20708.5700),(211,'2025-09-19 11:39:40.456594','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(212,'2025-09-19 11:39:40.474785','2025-04-01','FINANCIAL_YEAR',23,294.7800,25,2729813.0000,20709.5700),(213,'2025-09-19 11:39:40.473949','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(214,'2025-09-19 11:39:40.477964','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(215,'2025-09-19 11:39:40.475499','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(216,'2025-09-19 11:39:40.611960','2025-09-19','DAILY',1,101.0000,1,10299.0000,299.9700),(217,'2025-09-19 11:39:40.612690','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(218,'2025-09-19 11:39:40.614583','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(219,'2025-09-19 11:39:40.612682','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(220,'2025-09-19 11:39:40.619875','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(221,'2025-09-19 11:39:40.648175','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(222,'2025-09-19 11:39:40.648634','2025-04-01','FINANCIAL_YEAR',23,294.7800,25,2729813.0000,20709.5700),(223,'2025-09-19 11:39:40.644224','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(224,'2025-09-19 11:39:40.653553','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(225,'2025-09-19 11:39:40.654579','2025-09-01','MONTHLY',22,293.7800,25,1497700.0000,20708.5700),(226,'2025-09-19 11:39:40.664208','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(227,'2025-09-19 11:39:40.664214','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(228,'2025-09-19 11:39:40.652331','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(229,'2025-09-19 11:39:40.659992','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(230,'2025-09-19 11:39:50.631882','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(231,'2025-09-19 11:39:50.631192','2025-09-01','MONTHLY',22,293.7800,25,1497700.0000,20708.5700),(232,'2025-09-19 11:39:50.633592','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(233,'2025-09-19 11:39:50.627185','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(234,'2025-09-19 11:39:50.642319','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(235,'2025-09-19 11:39:50.640005','2025-09-19','DAILY',1,101.0000,1,10299.0000,299.9700),(236,'2025-09-19 11:39:50.640160','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(237,'2025-09-19 11:39:50.642114','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(238,'2025-09-19 11:39:50.641704','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(239,'2025-09-19 11:39:50.645398','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(240,'2025-09-19 11:39:50.652743','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(241,'2025-09-19 11:39:50.653539','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(242,'2025-09-19 11:39:50.661909','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(243,'2025-09-19 11:39:50.658112','2025-04-01','FINANCIAL_YEAR',23,294.7800,25,2729813.0000,20709.5700),(244,'2025-09-20 06:57:20.214103','2025-09-20','DAILY',1,0.0000,1,10403.0000,303.0000),(245,'2025-09-20 06:57:20.212507','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(246,'2025-09-20 06:57:20.213404','2025-04-01','FINANCIAL_YEAR',24,294.7800,26,2740216.0000,21012.5700),(247,'2025-09-20 06:57:20.213874','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(248,'2025-09-20 06:57:20.213668','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(249,'2025-09-20 06:57:20.216595','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(250,'2025-09-20 06:57:20.217808','2025-09-01','MONTHLY',23,293.7800,26,1508103.0000,21011.5700),(251,'2025-09-20 06:57:20.213460','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(252,'2025-09-20 06:57:20.214659','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(253,'2025-09-20 06:57:20.229360','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(254,'2025-09-20 06:57:20.262652','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(255,'2025-09-20 06:57:20.262731','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(256,'2025-09-20 06:57:20.261014','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(257,'2025-09-20 06:57:20.270668','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(258,'2025-09-20 09:42:52.476241','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(259,'2025-09-20 09:42:52.473597','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(260,'2025-09-20 09:42:52.473815','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(261,'2025-09-20 09:42:52.474974','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(262,'2025-09-20 09:42:52.473587','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(263,'2025-09-20 09:42:52.473702','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(264,'2025-09-20 09:42:52.475489','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(265,'2025-09-20 09:42:52.474576','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(266,'2025-09-20 09:42:52.474231','2025-04-01','FINANCIAL_YEAR',27,314.9800,29,2743316.0000,21102.8700),(267,'2025-09-20 09:42:52.473672','2025-09-01','MONTHLY',26,313.9800,29,1511203.0000,21101.8700),(268,'2025-09-20 09:42:52.498513','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(269,'2025-09-20 09:42:52.498899','2025-09-20','DAILY',3,10.1000,3,12473.0000,363.3000),(270,'2025-09-20 09:42:52.496935','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(271,'2025-09-20 09:42:52.502151','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(272,'2025-09-20 09:44:10.227837','2025-09-20','DAILY',0,0.0000,0,0.0000,0.0000),(273,'2025-09-20 09:44:10.229737','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(274,'2025-09-20 09:44:10.228518','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(275,'2025-09-20 09:44:10.241248','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(276,'2025-09-20 09:44:10.248705','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(277,'2025-09-20 09:44:10.250079','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(278,'2025-09-20 09:44:10.240055','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(279,'2025-09-20 09:44:10.259977','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(280,'2025-09-20 09:44:10.260137','2025-04-01','FINANCIAL_YEAR',24,304.8800,26,2730843.0000,20739.5700),(281,'2025-09-20 09:44:10.235997','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(282,'2025-09-20 09:44:10.253662','2025-09-01','MONTHLY',23,303.8800,26,1498730.0000,20738.5700),(283,'2025-09-20 09:44:10.249272','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(284,'2025-09-20 09:44:10.267917','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(285,'2025-09-20 09:44:10.271386','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(286,'2025-09-20 09:44:44.158902','2025-09-20','DAILY',0,0.0000,0,0.0000,0.0000),(287,'2025-09-20 09:44:55.311025','2025-09-01','MONTHLY',23,303.8800,26,1498730.0000,20738.5700),(288,'2025-09-20 09:45:14.774634','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(289,'2025-09-20 09:45:14.778577','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(290,'2025-09-20 09:45:14.780171','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(291,'2025-09-20 09:45:14.781980','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(292,'2025-09-20 09:45:14.788999','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(293,'2025-09-20 09:45:14.785661','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(294,'2025-09-20 09:45:14.802921','2025-09-20','DAILY',0,0.0000,0,0.0000,0.0000),(295,'2025-09-20 09:45:14.816536','2025-09-01','MONTHLY',23,303.8800,26,1498730.0000,20738.5700),(296,'2025-09-20 09:45:14.826189','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(297,'2025-09-20 09:45:14.834672','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(298,'2025-09-20 09:45:14.828554','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(299,'2025-09-20 09:45:14.834201','2025-04-01','FINANCIAL_YEAR',24,304.8800,26,2730843.0000,20739.5700),(300,'2025-09-20 09:45:14.842199','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(301,'2025-09-20 09:45:14.839379','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(302,'2025-09-20 10:05:47.364693','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(303,'2025-09-20 10:05:47.362335','2025-09-01','MONTHLY',21,192.7800,24,1487401.0000,20408.6000),(304,'2025-09-20 10:05:47.364439','2025-09-20','DAILY',0,0.0000,0,0.0000,0.0000),(305,'2025-09-20 10:05:47.364547','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(306,'2025-09-20 10:05:47.365378','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(307,'2025-09-20 10:05:47.356245','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(308,'2025-09-20 10:05:47.357427','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(309,'2025-09-20 10:05:47.359935','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(310,'2025-09-20 10:05:47.366436','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(311,'2025-09-20 10:05:47.361224','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(312,'2025-09-20 10:05:47.526113','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(313,'2025-09-20 10:05:47.522164','2025-04-01','FINANCIAL_YEAR',22,193.7800,24,2719514.0000,20409.6000),(314,'2025-09-20 10:05:47.525913','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(315,'2025-09-20 10:05:47.527045','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(316,'2025-09-20 10:05:58.270862','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(317,'2025-09-20 10:05:58.277934','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(318,'2025-09-20 10:05:58.280221','2025-09-20','DAILY',0,0.0000,0,0.0000,0.0000),(319,'2025-09-20 10:05:58.281725','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(320,'2025-09-20 10:05:58.286168','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(321,'2025-09-20 10:05:58.282761','2025-09-01','MONTHLY',21,192.7800,24,1487401.0000,20408.6000),(322,'2025-09-20 10:05:58.277934','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(323,'2025-09-20 10:05:58.284668','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(324,'2025-09-20 10:05:58.300973','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(325,'2025-09-20 10:05:58.304281','2025-04-01','FINANCIAL_YEAR',22,193.7800,24,2719514.0000,20409.6000),(326,'2025-09-20 10:05:58.301431','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(327,'2025-09-20 10:05:58.289858','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(328,'2025-09-20 10:05:58.319115','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(329,'2025-09-20 10:05:58.322793','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(330,'2025-09-20 10:09:13.710372','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(331,'2025-09-20 10:09:13.715067','2025-09-20','DAILY',0,0.0000,0,0.0000,0.0000),(332,'2025-09-20 10:09:13.726787','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(333,'2025-09-20 10:09:13.719716','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(334,'2025-09-20 10:09:13.722610','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(335,'2025-09-20 10:09:13.732078','2025-09-01','MONTHLY',21,192.7800,24,1487401.0000,20408.6000),(336,'2025-09-20 10:09:13.728537','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(337,'2025-09-20 10:09:13.736586','2025-04-01','FINANCIAL_YEAR',22,193.7800,24,2719514.0000,20409.6000),(338,'2025-09-20 10:09:13.743758','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(339,'2025-09-20 10:09:13.746196','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(340,'2025-09-20 10:09:13.753744','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(341,'2025-09-20 10:09:13.753726','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(342,'2025-09-20 10:09:13.761268','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(343,'2025-09-20 10:09:13.769489','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(344,'2025-09-20 12:55:07.593669','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(345,'2025-09-20 12:55:07.595960','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(346,'2025-09-20 12:55:07.594141','2025-09-20','DAILY',1,110.1000,2,11227.0000,327.0000),(347,'2025-09-20 12:55:07.593675','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(348,'2025-09-20 12:55:07.601499','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(349,'2025-09-20 12:55:07.597655','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(350,'2025-09-20 12:55:07.616376','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(351,'2025-09-20 12:55:07.608450','2025-09-01','MONTHLY',22,302.8800,26,1498628.0000,20735.6000),(352,'2025-09-20 12:55:07.614068','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(353,'2025-09-20 12:55:07.617607','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(354,'2025-09-20 12:55:07.618670','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(355,'2025-09-20 12:55:07.607831','2025-04-01','FINANCIAL_YEAR',23,303.8800,26,2730741.0000,20736.6000),(356,'2025-09-20 12:55:07.632497','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(357,'2025-09-20 12:55:07.628524','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(358,'2025-09-20 12:55:21.099149','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(359,'2025-09-20 12:55:21.114251','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(360,'2025-09-20 12:55:21.129974','2025-09-20','DAILY',1,110.1000,2,11227.0000,327.0000),(361,'2025-09-20 12:55:21.127356','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(362,'2025-09-20 12:55:21.131762','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(363,'2025-09-20 12:55:21.132216','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(364,'2025-09-20 12:55:21.131762','2025-09-01','MONTHLY',22,302.8800,26,1498628.0000,20735.6000),(365,'2025-09-20 12:55:21.124647','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(366,'2025-09-20 12:55:21.140391','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(367,'2025-09-20 12:55:21.144893','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(368,'2025-09-20 12:55:21.138625','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(369,'2025-09-20 12:55:21.148622','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(370,'2025-09-20 12:55:21.153057','2025-04-01','FINANCIAL_YEAR',23,303.8800,26,2730741.0000,20736.6000),(371,'2025-09-20 12:55:21.162711','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(372,'2025-09-20 12:55:47.375029','2025-09-20','DAILY',1,110.1000,2,11227.0000,327.0000),(373,'2025-09-20 12:56:04.864093','2025-09-01','MONTHLY',22,302.8800,26,1498628.0000,20735.6000),(374,'2025-09-20 12:56:24.566766','2025-01-01','YEARLY',23,303.8800,26,2730741.0000,20736.6000),(375,'2025-09-20 13:01:24.948332','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(376,'2025-09-20 13:01:24.947797','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(377,'2025-09-20 13:01:24.950645','2025-09-01','MONTHLY',21,192.7800,24,1487401.0000,20408.6000),(378,'2025-09-20 13:01:24.950190','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(379,'2025-09-20 13:01:24.957759','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(380,'2025-09-20 13:01:24.953086','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(381,'2025-09-20 13:01:24.951272','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(382,'2025-09-20 13:01:24.953852','2025-09-20','DAILY',0,0.0000,0,0.0000,0.0000),(383,'2025-09-20 13:01:24.970172','2025-04-01','FINANCIAL_YEAR',22,193.7800,24,2719514.0000,20409.6000),(384,'2025-09-20 13:01:24.971532','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(385,'2025-09-20 13:01:24.977588','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(386,'2025-09-20 13:01:24.985346','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(387,'2025-09-20 13:01:24.992660','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(388,'2025-09-20 13:01:25.000452','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(389,'2025-09-20 13:10:49.269475','2025-09-01','MONTHLY',20,182.6800,23,1486371.0000,20378.6000),(390,'2025-09-20 13:10:49.277718','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(391,'2025-09-20 13:10:49.278745','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(392,'2025-09-20 13:10:49.280660','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(393,'2025-09-20 13:10:49.282650','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(394,'2025-09-20 13:10:49.284635','2025-09-20','DAILY',0,0.0000,0,0.0000,0.0000),(395,'2025-09-20 13:10:49.285888','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(396,'2025-09-20 13:10:49.293018','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(397,'2025-09-20 13:10:49.296664','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(398,'2025-09-20 13:10:49.289738','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(399,'2025-09-20 13:10:49.291322','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(400,'2025-09-20 13:10:49.301373','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(401,'2025-09-20 13:10:49.301787','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(402,'2025-09-20 13:10:49.305498','2025-04-01','FINANCIAL_YEAR',21,183.6800,23,2718484.0000,20379.6000),(403,'2025-09-20 13:11:05.511165','2024-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(404,'2025-09-20 13:11:05.511220','2025-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(405,'2025-09-20 13:11:05.514577','2024-10-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(406,'2025-09-20 13:11:05.516770','2024-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(407,'2025-09-20 13:11:05.526412','2024-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(408,'2025-09-20 13:11:05.530008','2024-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(409,'2025-09-20 13:11:05.525578','2024-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(410,'2025-09-20 13:11:05.554420','2024-09-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(411,'2025-09-20 13:11:05.536234','2024-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(412,'2025-09-20 13:11:05.547907','2024-04-01','FINANCIAL_YEAR',0,0.0000,0,0.0000,0.0000),(413,'2025-09-20 13:11:05.563101','2025-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(414,'2025-09-20 13:11:05.555840','2025-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(415,'2025-09-20 13:11:05.556166','2024-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(416,'2025-09-20 13:11:10.662541','2023-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(417,'2025-09-20 13:11:10.664702','2023-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(418,'2025-09-20 13:11:10.665964','2023-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(419,'2025-09-20 13:11:10.671653','2023-10-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(420,'2025-09-20 13:11:10.673662','2023-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(421,'2025-09-20 13:11:10.672306','2024-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(422,'2025-09-20 13:11:10.673818','2023-09-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(423,'2025-09-20 13:11:10.671319','2023-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(424,'2025-09-20 13:11:10.671134','2023-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(425,'2025-09-20 13:11:10.673726','2023-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(426,'2025-09-20 13:11:10.688415','2023-04-01','FINANCIAL_YEAR',0,0.0000,0,0.0000,0.0000),(427,'2025-09-20 13:11:10.689853','2024-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(428,'2025-09-20 13:11:10.692352','2024-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(429,'2025-09-20 13:11:14.811462','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(430,'2025-09-20 13:11:14.802666','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(431,'2025-09-20 13:11:14.811772','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(432,'2025-09-20 13:11:14.817715','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(433,'2025-09-20 13:11:14.803672','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(434,'2025-09-20 13:11:14.810926','2025-04-01','FINANCIAL_YEAR',21,183.6800,23,2718484.0000,20379.6000),(435,'2025-09-20 13:11:14.812619','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(436,'2025-09-20 13:11:14.819701','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(437,'2025-09-20 13:11:14.824693','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(438,'2025-09-20 13:11:14.828001','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(439,'2025-09-20 13:11:14.838063','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(440,'2025-09-20 13:11:14.824863','2025-09-01','MONTHLY',20,182.6800,23,1486371.0000,20378.6000),(441,'2025-09-20 13:11:14.835565','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(442,'2025-09-20 13:19:23.144341','2025-09-01','MONTHLY',20,182.6800,23,1486371.0000,20378.6000),(443,'2025-09-20 13:47:10.341547','2025-09-20','DAILY',0,0.0000,0,0.0000,0.0000),(444,'2025-09-20 13:47:10.340457','2025-10-01','MONTHLY',1,1.0000,0,1232113.0000,1.0000),(445,'2025-09-20 13:47:10.336422','2025-09-01','MONTHLY',20,182.6800,23,1486371.0000,20378.6000),(446,'2025-09-20 13:47:10.337579','2025-08-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(447,'2025-09-20 13:47:10.342773','2025-05-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(448,'2025-09-20 13:47:10.337598','2026-03-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(449,'2025-09-20 13:47:10.336749','2025-04-01','FINANCIAL_YEAR',21,183.6800,23,2718484.0000,20379.6000),(450,'2025-09-20 13:47:10.339163','2025-06-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(451,'2025-09-20 13:47:10.337579','2026-02-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(452,'2025-09-20 13:47:10.337263','2025-04-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(453,'2025-09-20 13:47:10.423701','2025-12-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(454,'2025-09-20 13:47:10.425685','2025-07-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(455,'2025-09-20 13:47:10.423633','2026-01-01','MONTHLY',0,0.0000,0,0.0000,0.0000),(456,'2025-09-20 13:47:10.420938','2025-11-01','MONTHLY',0,0.0000,0,0.0000,0.0000);
/*!40000 ALTER TABLE `sales_summary_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms_notifications`
--

DROP TABLE IF EXISTS `sms_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sms_notifications` (
  `message_id` bigint NOT NULL AUTO_INCREMENT,
  `message_type` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `timestamp` datetime(6) DEFAULT NULL,
  `customer_id` bigint DEFAULT NULL,
  PRIMARY KEY (`message_id`),
  KEY `FKqajqp22h8o9dlincn03bua9x5` (`customer_id`),
  CONSTRAINT `FKqajqp22h8o9dlincn03bua9x5` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms_notifications`
--

LOCK TABLES `sms_notifications` WRITE;
/*!40000 ALTER TABLE `sms_notifications` DISABLE KEYS */;
INSERT INTO `sms_notifications` VALUES (1,'Invoice','FAILED','2025-08-18 12:33:13.259226',29),(2,'Invoice','FAILED','2025-08-21 04:11:18.659316',30),(3,'Invoice','FAILED','2025-08-21 04:23:54.083095',31),(4,'Invoice','FAILED','2025-08-30 02:48:30.463632',32),(5,'Invoice','FAILED','2025-09-03 07:16:35.078399',34),(6,'Invoice','FAILED','2025-09-04 04:26:44.299485',35),(7,'Invoice','FAILED','2025-09-04 05:05:21.129032',36),(8,'Invoice','FAILED','2025-09-13 10:08:40.390522',37),(9,'Invoice','FAILED','2025-09-13 10:19:32.298028',38),(10,'Invoice','FAILED','2025-09-13 10:27:16.882346',39),(11,'Invoice','FAILED','2025-09-13 10:50:58.031267',40),(12,'Invoice','FAILED','2025-09-19 09:31:20.196682',89),(13,'Invoice','FAILED','2025-09-19 09:33:15.029623',87),(14,'Invoice','FAILED','2025-09-19 09:34:48.081381',90),(15,'Invoice','FAILED','2025-09-19 09:45:51.667551',91),(16,'Invoice','FAILED','2025-09-19 10:50:14.928798',92),(17,'Invoice','FAILED','2025-09-19 11:12:05.387272',93),(18,'Invoice','FAILED','2025-09-19 11:27:49.666143',94),(19,'Invoice','FAILED','2025-09-19 11:46:59.111027',95),(20,'Invoice','FAILED','2025-09-20 06:55:45.554540',87),(21,'Invoice','FAILED','2025-09-20 09:04:08.877595',96),(22,'Invoice','FAILED','2025-09-20 09:32:53.023257',97),(23,'Invoice','FAILED','2025-09-20 09:35:10.878639',98),(24,'Invoice','FAILED','2025-09-20 09:41:57.457773',99),(25,'Invoice','FAILED','2025-09-20 12:53:41.724524',100);
/*!40000 ALTER TABLE `sms_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendors`
--

DROP TABLE IF EXISTS `vendors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendors` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `address` tinytext,
  `contact_person` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `gst_number` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_8xmc0rpdougqaftbgr1s2tolo` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendors`
--

LOCK TABLES `vendors` WRITE;
/*!40000 ALTER TABLE `vendors` DISABLE KEYS */;
INSERT INTO `vendors` VALUES (1,NULL,NULL,'2025-08-18 05:19:46.635584','prashanth@nishgrid.com',NULL,'prashanth','1234567890',NULL),(2,NULL,NULL,'2025-08-18 05:45:22.341629','prashanth@ni.com',NULL,'prashanth','1232123',NULL),(3,NULL,NULL,'2025-08-18 05:55:18.494468','binnu@nishgrid.com',NULL,'binnu','11',NULL),(4,'sdf','sdf','2025-08-18 06:05:24.627034','aruna@gmail.com','12321','aruna','1232',NULL),(5,'','','2025-08-18 06:06:10.126275','','','','',NULL),(7,'assdfd','ss','2025-08-21 04:17:54.331132','prashanth@gmail.com','g121','prashanth','6305497759',NULL),(8,'sss','prashanth','2025-08-22 13:11:05.930085','ravi@gmail.com','g122','ravi','1234567890',NULL),(9,'aa a1d','aa','2025-08-28 10:51:38.442981','chprashanth@gmail.com','gst111','ch prashanth','6305497759','Maharastra'),(10,'as','aa','2025-08-28 11:12:42.920345','ven@gmail.com','vgh1122','venu','1234567890','telangana');
/*!40000 ALTER TABLE `vendors` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-21 10:33:50
