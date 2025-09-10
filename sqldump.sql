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
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client_details_form`
--

LOCK TABLES `client_details_form` WRITE;
/*!40000 ALTER TABLE `client_details_form` DISABLE KEYS */;
INSERT INTO `client_details_form` VALUES (11,'ADS',_binary '\0',0,'$2a$10$l9IlDRDkGZgGwoapJMVNnur9Gf7tGQYFx5BxsZl9V7hX7UL365w0i','Arasarlapadu','NishGrid Pvt Ltd','SERVICE','India','john.doe@nishgrid.com','John Doe','H1111',NULL,'favicon.png',1234567890,507164,'Telangana');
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_kyc`
--

LOCK TABLES `customer_kyc` WRITE;
/*!40000 ALTER TABLE `customer_kyc` DISABLE KEYS */;
INSERT INTO `customer_kyc` VALUES (1,'1234 5678 9012ss','ABCDE1234Fss','/uploads/kyc/photo_1.jpg','Initial verification complete.','Admin Userddd','2025-08-12 09:21:23.278415',1);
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
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'KL University','2025-08-01','prashanth@example.com','29ABCDE1234F1Z5','9876543210','Prashanth Kumar'),(2,'asdf','2025-08-11','pra@nishgrid.com','d12','1234567890','prashanth '),(3,'asdf','2025-08-11','pra@nishgrid.com','d12','1234567890','prashanth '),(4,'',NULL,'','','','binu'),(5,'',NULL,'','','',''),(6,'KL University','2025-08-01','prashanth@example.com','29ABCDE1234F1Z5','9876543210','Prashanth Kumar'),(7,'KL University','2025-08-01','prashanth@example.com','29ABCDE1234F1Z5','9876543210','Prashanth Kumar'),(12,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma'),(13,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma'),(14,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma'),(15,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma'),(16,'as','2025-08-14','pras@gmail.com','d12','6305497759','prashanth'),(17,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma'),(18,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma'),(19,'Hyderabad, Telangana','2025-08-05','anjali.sharma@example.com','36XYZAB5678C1Z2','9123456789','Anjali Sharma'),(20,'Pune, Maharashtra','2025-08-13','rohan.mehra@example.com','27BBBCM1234A1Z5','9876554321','Rohan Mehra'),(21,'Pune, Maharashtra','2025-08-13','rohan.mehra@example.com','27BBBCM1234A1Z5','9876554321','Rohan Mehra'),(22,'Pune, Maharashtra','2025-08-13','420121@student.nitandhra.ac.in','27BBBCM1234A1Z5','6305497759','Rohan Mehra'),(23,'Pune, Maharashtra','2025-08-13','420121@student.nitandhra.ac.in','27BBBCM1234A1Z5','6305497759','Rohan Mehra'),(24,'Pune, Maharashtra','2025-08-13','420121@student.nitandhra.ac.in','27BBBCM1234A1Z5','6305497759','Rohan Mehra'),(25,'Pune, Maharashtra','2025-08-13','9202101@student.nitandhra.ac.in','27BBBCM1234A1Z5','6305497759','Rohan Mehra'),(26,'Pune, Maharashtra','2025-08-13','9202101@student.nitandhra.ac.in','27BBBCM1234A1Z5','6305497759','Rohan Mehra'),(27,'Pune, Maharashtra','2025-08-13','prashanthkumarcheguri@gmail.com','27BBBCM1234A1Z5','6305497758','aruna'),(28,'Pune, Maharashtra','2025-08-13','prashanthkumarcheguri@gmail.com','27BBBCM1234A1Z5','6305497758','aruna'),(29,'asd','2025-08-18','raviprakash@nishgrid.com','s11','6305497759','ravi');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discounts`
--

LOCK TABLES `discounts` WRITE;
/*!40000 ALTER TABLE `discounts` DISABLE KEYS */;
INSERT INTO `discounts` VALUES (1,'fixed discount','sdf','percent');
/*!40000 ALTER TABLE `discounts` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_logs`
--

LOCK TABLES `email_logs` WRITE;
/*!40000 ALTER TABLE `email_logs` DISABLE KEYS */;
INSERT INTO `email_logs` VALUES (1,'prashanth@example.com','Authentication failed','2025-08-13 10:13:29.897570','FAILED',1,1),(2,'prashanth@example.com',NULL,'2025-08-13 10:18:57.192756','SENT',1,1),(3,'420121@student.nitandhra.ac.in',NULL,'2025-08-13 10:20:27.184408','SENT',22,22),(4,'420121@student.nitandhra.ac.in',NULL,'2025-08-13 10:29:45.762916','SENT',24,24),(5,'prashanthkumarcheguri@gmail.com',NULL,'2025-08-13 11:08:51.064917','SENT',28,29),(6,'raviprakash@nishgrid.com',NULL,'2025-08-18 12:33:13.282999','SENT',29,30);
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_exit`
--

LOCK TABLES `employee_exit` WRITE;
/*!40000 ALTER TABLE `employee_exit` DISABLE KEYS */;
INSERT INTO `employee_exit` VALUES (1,'Cleared','2025-08-15','sdf','asd',1212.00,'Emp-01');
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_master`
--

LOCK TABLES `employee_master` WRITE;
/*!40000 ALTER TABLE `employee_master` DISABLE KEYS */;
INSERT INTO `employee_master` VALUES (4,'aadhaar.pdf',123412341234,'123 Street, City','IT','Developer','1990-01-01','2023-06-01','john@example.com','Emp-01','fp.png','John Doe','Male',9948956042,6305497759,'pan.pdf','ABCDE1234F','john.png','Active',NULL),(5,'aadhaar.pdf',123412341234,'123 Street, City','IT','Developer','1990-01-01','2023-06-01','john@example.com','Emp-02','fp.png','John Doe','Male',9876543210,9876500000,'pan.pdf','ABCDE1234F','john.png','Active',NULL),(6,'',123456789012,'zxc','ss','sde','2025-07-30','2025-08-07','pras@n.com','Emp-03','','cheguri prashanth kumar','Male',6305497759,9948956042,'','GQJPP6365L','','Active',NULL),(7,'/home/dev1/IdeaProjects/Core/frontend/src/main/resources/user.png',123456789012,'SDAF','sd','sd','2025-08-07','2025-07-28','pras@gmail.com','Emp-04','/home/dev1/IdeaProjects/Core/frontend/src/main/resources/password.png','aruna','Male',1234567890,1234567890,'/home/dev1/IdeaProjects/Core/frontend/src/main/resources/welcome.png','GQJPP6765L','/home/dev1/IdeaProjects/Core/frontend/src/main/resources/welcome.png','Active',NULL);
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
  `value` double DEFAULT NULL,
  `voucher_code` varchar(255) NOT NULL,
  `customer_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_111tb5gocwvc0chxxg6dhj4ni` (`voucher_code`),
  KEY `FKhwplf6oj657e2yx6ns4q390dg` (`customer_id`),
  CONSTRAINT `FKhwplf6oj657e2yx6ns4q390dg` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gift_vouchers`
--

LOCK TABLES `gift_vouchers` WRITE;
/*!40000 ALTER TABLE `gift_vouchers` DISABLE KEYS */;
INSERT INTO `gift_vouchers` VALUES (1,'Unused',100,'64356610',1),(2,'Unused',100,'96948066',1),(4,'Unused',100,'67283441',1);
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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grn`
--

LOCK TABLES `grn` WRITE;
/*!40000 ALTER TABLE `grn` DISABLE KEYS */;
INSERT INTO `grn` VALUES (4,'grn01','ravi','2025-08-19','s',8),(5,'grn02','ravi','2025-08-19','as',5),(6,'grn03','ravi','2025-08-19','as',4);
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gst_exports`
--

LOCK TABLES `gst_exports` WRITE;
/*!40000 ALTER TABLE `gst_exports` DISABLE KEYS */;
INSERT INTO `gst_exports` VALUES (1,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202508.csv','2025-08-13 08:40:46.076360','2025-08','GENERATED',NULL),(2,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202507.csv','2025-08-13 08:43:27.302392','2025-07','GENERATED',NULL),(3,'/home/dev1/IdeaProjects/Core/exports/gstr1_export_202501.csv','2025-08-13 08:43:41.116682','2025-01','GENERATED',NULL);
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
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gstr1_items`
--

LOCK TABLES `gstr1_items` WRITE;
/*!40000 ALTER TABLE `gstr1_items` DISABLE KEYS */;
INSERT INTO `gstr1_items` VALUES (1,1800,'36XYZAB5678C1Z2','2025-08',3,0,'2025-08-05','71131930',1800,116400,17),(2,450,'36XYZAB5678C1Z2','2025-08',3,0,'2025-08-05','71131920',450,29100,17),(3,1800,'36XYZAB5678C1Z2','2025-08',3,0,'2025-08-05','71131930',1800,116400,18),(4,450,'36XYZAB5678C1Z2','2025-08',3,0,'2025-08-05','71131920',450,29100,18),(5,1800,'36XYZAB5678C1Z2','2025-08',3,0,'2025-08-05','71131930',1800,116400,19),(6,450,'36XYZAB5678C1Z2','2025-08',3,0,'2025-08-05','71131920',450,29100,19),(7,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,20),(8,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,21),(9,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,22),(10,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,23),(11,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,24),(12,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,25),(13,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,26),(14,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,27),(16,615,'27BBBCM1234A1Z5','2025-08',3,0,'2025-08-13','71131910',615,41000,29),(17,55.5,'s11','2025-08',1,0,'2025-08-18','f11',55.5,9889,30);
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gstr3b_summary`
--

LOCK TABLES `gstr3b_summary` WRITE;
/*!40000 ALTER TABLE `gstr3b_summary` DISABLE KEYS */;
INSERT INTO `gstr3b_summary` VALUES (1,7980,NULL,'PENDING',0,0,'2025-08',518500,7980),(2,0,NULL,'PENDING',0,0,'2025-09',0,0);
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hsn_summary`
--

LOCK TABLES `hsn_summary` WRITE;
/*!40000 ALTER TABLE `hsn_summary` DISABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leave_requests`
--

LOCK TABLES `leave_requests` WRITE;
/*!40000 ALTER TABLE `leave_requests` DISABLE KEYS */;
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
INSERT INTO `license_data` VALUES ('298ae049-adaa-4119-babc-b7558e599e1e',_binary '\0','NishGrid Pvt Ltd','john.doe@nishgrid.com','2027-08-01','John Doe','DUMMY-1234-VALID',NULL,_binary '\0','2024-08-01',NULL,_binary '');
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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `license_details`
--

LOCK TABLES `license_details` WRITE;
/*!40000 ALTER TABLE `license_details` DISABLE KEYS */;
INSERT INTO `license_details` VALUES (10,'2025-08-01','DUMMY-1234-VALID','2024-08-01',NULL);
/*!40000 ALTER TABLE `license_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments_received`
--

DROP TABLE IF EXISTS `payments_received`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments_received` (
  `payment_id` bigint NOT NULL AUTO_INCREMENT,
  `amount` double DEFAULT NULL,
  `mode` varchar(255) DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `received_by` varchar(255) DEFAULT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `invoice_id` bigint DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `FK8cmbykkh3nd5krifpcr895s7c` (`invoice_id`),
  CONSTRAINT `FK8cmbykkh3nd5krifpcr895s7c` FOREIGN KEY (`invoice_id`) REFERENCES `sales_invoices` (`invoice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments_received`
--

LOCK TABLES `payments_received` WRITE;
/*!40000 ALTER TABLE `payments_received` DISABLE KEYS */;
INSERT INTO `payments_received` VALUES (1,98000,'UPI','2025-08-01','Cashier 1','TXN123456',1),(2,11,'UPI','2025-08-19','manager','11',2),(3,11,'UPI','2025-08-19','manager','11',3),(4,0,NULL,NULL,'','',4),(5,0,NULL,NULL,'','',5),(6,98000,'UPI','2025-08-01','Cashier 1','TXN123456',6),(7,98000,'UPI','2025-08-01','Cashier 1','TXN123456',7),(12,75000,'Bank Transfer','2025-08-06','Cashier 2','NEFT987654',12),(13,75000,'Bank Transfer','2025-08-06','Cashier 2','NEFT987654',13),(14,75000,'Bank Transfer','2025-08-06','Cashier 2','NEFT987654',14),(15,75000,'Bank Transfer','2025-08-06','Cashier 2','NEFT987654',15),(16,100,'Cash','2025-08-12','rav','1',1),(17,55000,'UPI','2025-08-13','prashanth','ref100',16),(18,75000,'Bank Transfer','2025-08-06','Cashier 2','NEFT987654',17),(19,75000,'Bank Transfer','2025-08-06','Cashier 2','NEFT987654',18),(20,75000,'Bank Transfer','2025-08-06','Cashier 2','NEFT987654',19),(21,41200,'Card','2025-08-13','Admin','CARD_TXN_556677',20),(22,41200,'Card','2025-08-13','Admin','CARD_TXN_556677',21),(23,41200,'Card','2025-08-13','Admin','CARD_TXN_556677',22),(24,41200,'Card','2025-08-13','Admin','CARD_TXN_556677',23),(25,41200,'Card','2025-08-13','Admin','CARD_TXN_556677',24),(26,41200,'Card','2025-08-13','Admin','CARD_TXN_556677',25),(27,41200,'Card','2025-08-13','Admin','CARD_TXN_556677',26),(28,41200,'Card','2025-08-13','Admin','CARD_TXN_556677',27),(30,41200,'Card','2025-08-13','Admin','CARD_TXN_556677',29),(31,11000,'Cash','2025-08-18','fd','11',30);
/*!40000 ALTER TABLE `payments_received` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payslips`
--

LOCK TABLES `payslips` WRITE;
/*!40000 ALTER TABLE `payslips` DISABLE KEYS */;
INSERT INTO `payslips` VALUES (1,20,'2025-08-08','2025-06',37409.10,'Unpaid',7590.90,45000.00,22,'Emp-01'),(2,20,'2025-08-08','2024-12',7909.10,'Unpaid',4090.90,12000.00,22,'Emp-03'),(3,29,'2025-08-08','2025-08',90777.90,'Unpaid',9444.10,100222.00,29,'Emp-04'),(4,20,'2025-08-08','2025-08',32909.10,'Unpaid',12090.90,45000.00,22,'Emp-01');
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_invoices`
--

LOCK TABLES `purchase_invoices` WRITE;
/*!40000 ALTER TABLE `purchase_invoices` DISABLE KEYS */;
INSERT INTO `purchase_invoices` VALUES (1,19550.00,525.00,'2025-08-20','110',19025.00,4,1);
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_order_items`
--

LOCK TABLES `purchase_order_items` WRITE;
/*!40000 ALTER TABLE `purchase_order_items` DISABLE KEYS */;
INSERT INTO `purchase_order_items` VALUES (1,'Gold Ring','22K',5500.00,3.00,14162.50,2.50,5),(2,'Silver Coin','999',90.00,3.00,4635.00,50.00,5),(3,'glod ring','22k',45000.00,2.00,367200.00,8.00,6),(4,'glod ring','22k',45000.00,3.00,556200.00,12.00,7),(5,'gold chain','22',30000.00,2.00,367200.00,12.00,8);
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
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase_orders`
--

LOCK TABLES `purchase_orders` WRITE;
/*!40000 ALTER TABLE `purchase_orders` DISABLE KEYS */;
INSERT INTO `purchase_orders` VALUES (4,'2025-08-18 07:01:40.640553','2025-08-18','PO-2025-003','Urgent delivery requested.','RECEIVED',19025.00,1),(5,'2025-08-18 07:04:31.275013','2025-08-18','PO-2025-004','Urgent delivery requested.','RECEIVED',19025.00,1),(6,'2025-08-18 07:27:54.511028','2025-08-18','PO-001',NULL,'RECEIVED',367200.00,4),(7,'2025-08-18 10:22:44.392584','2025-08-07','p0011','sd','RECEIVED',556200.00,2),(8,'2025-08-19 04:41:48.495975','2025-08-01','p01','1','RECEIVED',367200.00,3);
/*!40000 ALTER TABLE `purchase_orders` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salary_structure`
--

LOCK TABLES `salary_structure` WRITE;
/*!40000 ALTER TABLE `salary_structure` DISABLE KEYS */;
INSERT INTO `salary_structure` VALUES (4,30000.00,1000.00,10000.00,5000.00,2000.00,5000.00,37000.00,444000.00,'Emp-01'),(5,30000.00,1000.00,10000.00,5000.00,2000.00,500.00,41500.00,498000.00,'Emp-02'),(6,10000.00,1000.00,1000.00,1000.00,1000.00,1000.00,9000.00,108000.00,'Emp-03'),(7,10.00,1.00,111.00,111.00,1.00,1.00,229.00,2748.00,'Emp-04');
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
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_audit_logs`
--

LOCK TABLES `sales_audit_logs` WRITE;
/*!40000 ALTER TABLE `sales_audit_logs` DISABLE KEYS */;
INSERT INTO `sales_audit_logs` VALUES (6,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":12,\"invoiceNo\":\"INV20250805-004\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-12 06:04:58.335415',12),(7,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":13,\"invoiceNo\":\"INV20250805-004\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-12 06:14:56.789571',13),(8,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":14,\"invoiceNo\":\"INV20250805-004\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-12 06:25:32.420687',14),(9,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":15,\"invoiceNo\":\"INV20250805-004\",\"remarks\":\"Wedding season offer\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-12 06:46:39.282505',15),(10,'UPDATED','{\"netAmount\":145000.0,\"invoiceId\":15,\"invoiceNo\":\"INV20250805-004\",\"remarks\":\"Payment received in full.\",\"status\":\"Completed\"}','{\"remarks\":\"Wedding season offer\",\"status\":\"Pending\"}','Sales Executive','2025-08-12 06:58:52.069108',15),(11,'CREATED','{\"netAmount\":100.0,\"invoiceId\":16,\"invoiceNo\":\"100\",\"remarks\":\"no\",\"status\":\"Completed\"}','{}','ab','2025-08-13 05:19:19.379791',16),(12,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":17,\"invoiceNo\":\"INV20250805-004\",\"remarks\":\"Wedding season offer\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-13 06:20:04.961315',17),(13,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":18,\"invoiceNo\":\"INV20250805-004\",\"remarks\":\"Wedding season offer\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-13 06:20:59.003882',18),(14,'CREATED','{\"netAmount\":145000.0,\"invoiceId\":19,\"invoiceNo\":\"INV20250805-005\",\"remarks\":\"Wedding season offer\",\"status\":\"Pending\"}','{}','Sales Executive','2025-08-13 06:23:47.763356',19),(15,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":20,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 06:26:59.100268',20),(16,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":21,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 06:48:58.969003',21),(17,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":22,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 10:08:16.634604',22),(18,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":23,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 10:22:35.920943',23),(19,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":24,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 10:29:45.710750',24),(20,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":25,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 10:30:13.543682',25),(21,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":26,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 10:31:28.321203',26),(22,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":27,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 10:32:39.368274',27),(23,'CREATED','{\"netAmount\":41200.0,\"invoiceId\":29,\"invoiceNo\":\"INV20250813-001\",\"remarks\":\"Birthday gift purchase.\",\"status\":\"Completed\"}','{}','Admin','2025-08-13 11:08:50.987226',29),(24,'CREATED','{\"netAmount\":2000.0,\"invoiceId\":30,\"invoiceNo\":\"110\",\"remarks\":\"qwe\",\"status\":\"Completed\"}','{}','ra','2025-08-18 12:33:13.228066',30);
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_commissions`
--

LOCK TABLES `sales_commissions` WRITE;
/*!40000 ALTER TABLE `sales_commissions` DISABLE KEYS */;
INSERT INTO `sales_commissions` VALUES (1,1500,'5',4,1),(2,111111,'11',4,4),(3,1500,'5',4,1),(4,1000,'10',7,21);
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_exchanges`
--

LOCK TABLES `sales_exchanges` WRITE;
/*!40000 ALTER TABLE `sales_exchanges` DISABLE KEYS */;
INSERT INTO `sales_exchanges` VALUES (1,550.75,'2025-08-10 22:00:00.000000','Admin',15,'Exchanged plain ring for one with stone.',1,1,1),(3,0.03,'2025-08-10 22:00:00.000000','asd',12,'asd',1,2,2);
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
  `cgst` double DEFAULT NULL,
  `created_at` date DEFAULT NULL,
  `created_by` varchar(255) DEFAULT NULL,
  `discount` double DEFAULT NULL,
  `gst_amount` double DEFAULT NULL,
  `gst_percent` double DEFAULT NULL,
  `invoice_date` date DEFAULT NULL,
  `invoice_no` varchar(255) DEFAULT NULL,
  `net_amount` double DEFAULT NULL,
  `payment_mode` varchar(255) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `sales_type` varchar(255) DEFAULT NULL,
  `sgst` double DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `total_amount` double DEFAULT NULL,
  `customer_id` bigint DEFAULT NULL,
  PRIMARY KEY (`invoice_id`),
  KEY `FK6boqj01yqbp2q3q30w7lh1ijf` (`customer_id`),
  CONSTRAINT `FK6boqj01yqbp2q3q30w7lh1ijf` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_invoices`
--

LOCK TABLES `sales_invoices` WRITE;
/*!40000 ALTER TABLE `sales_invoices` DISABLE KEYS */;
INSERT INTO `sales_invoices` VALUES (1,1470,'2025-08-01','Admin',2000,2940,3,'2025-08-01','INV20250801-001',98000,'UPI','New year sale','Cash',1470,'Partially Returned',100000,1),(2,11,'2025-08-05','sda',11,11,11,'2025-08-11','1',11,'Cash','111','Cash',111111,'Partially Exchanged',11,2),(3,11,'2025-08-05','sda',11,11,11,'2025-08-11','1',11,'Cash','111','Cash',111111,'Completed',11,3),(4,0,NULL,'',0,0,0,NULL,'',0,NULL,'',NULL,0,NULL,0,4),(5,0,NULL,'',0,0,0,NULL,'',0,NULL,'',NULL,0,NULL,0,5),(6,1470,'2025-08-01','Admin',2000,2940,3,'2025-08-01','INV20250801-001',98000,'UPI','New year sale','Cash',1470,'Completed',100000,6),(7,1470,'2025-08-01','Admin',2000,2940,3,'2025-08-01','INV20250801-001',98000,'UPI','New year sale','Cash',1470,'Completed',100000,7),(12,2175,'2025-08-05','Sales Executive',5000,4350,3,'2025-08-05','INV20250805-004',145000,'Bank Transfer','Wedding season offer','Credit',2175,'Pending',150000,12),(13,2175,'2025-08-05','Sales Executive',5000,4350,3,'2025-08-05','INV20250805-004',145000,'Bank Transfer','Wedding season offer','Credit',2175,'Pending',150000,13),(14,2175,'2025-08-05','Sales Executive',5000,4350,3,'2025-08-05','INV20250805-004',145000,'Bank Transfer','Wedding season offer','Credit',2175,'Pending',150000,14),(15,2175,'2025-08-05','Sales Executive',5000,4350,3,'2025-08-05','INV20250805-004',145000,'Bank Transfer','Payment received in full.','Credit',2175,'Completed',150000,15),(16,100,'2025-08-14','ab',100,1001,100,'2025-08-14','100',100,'Card','no','Credit',100,'Completed',55000,16),(17,2175,'2025-08-05','Sales Executive',5000,4350,3,'2025-08-05','INV20250805-004',145000,'Bank Transfer','Wedding season offer','Credit',2175,'Pending',150000,17),(18,2175,'2025-08-05','Sales Executive',5000,4350,3,'2025-08-05','INV20250805-004',145000,'Bank Transfer','Wedding season offer','Credit',2175,'Pending',150000,18),(19,2175,'2025-08-05','Sales Executive',5000,4350,3,'2025-08-05','INV20250805-005',145000,'Bank Transfer','Wedding season offer','Credit',2175,'Pending',150000,19),(20,600,'2025-08-13','Admin',1000,1200,3,'2025-08-13','INV20250813-001',41200,'Card','Birthday gift purchase.','Cash',600,'Completed',41000,20),(21,600,'2025-08-13','Admin',1000,1200,3,'2025-08-13','INV20250813-001',41200,'Card','Birthday gift purchase.','Cash',600,'Completed',41000,21),(22,600,'2025-08-13','Admin',1000,1200,3,'2025-08-13','INV20250813-001',41200,'Card','Birthday gift purchase.','Cash',600,'Completed',41000,22),(23,600,'2025-08-13','Admin',1000,1200,3,'2025-08-13','INV20250813-001',41200,'Card','Birthday gift purchase.','Cash',600,'Completed',41000,23),(24,600,'2025-08-13','Admin',1000,1200,3,'2025-08-13','INV20250813-001',41200,'Card','Birthday gift purchase.','Cash',600,'Completed',41000,24),(25,600,'2025-08-13','Admin',1000,1200,3,'2025-08-13','INV20250813-001',41200,'Card','Birthday gift purchase.','Cash',600,'Completed',41000,25),(26,600,'2025-08-13','Admin',1000,1200,3,'2025-08-13','INV20250813-001',41200,'Card','Birthday gift purchase.','Cash',600,'Completed',41000,26),(27,600,'2025-08-13','Admin',1000,1200,3,'2025-08-13','INV20250813-001',41200,'Card','Birthday gift purchase.','Cash',600,'Completed',41000,27),(29,600,'2025-08-13','Admin',1000,1200,3,'2025-08-13','INV20250813-001',41200,'Card','Birthday gift purchase.','Cash',600,'Completed',41000,28),(30,1,'2025-08-18','ra',11,1,1,'2025-08-18','110',2000,'Cash','qwe','Cash',1,'Completed',1000,29);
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
  `making_charge` double DEFAULT NULL,
  `net_weight` double DEFAULT NULL,
  `purity` varchar(255) DEFAULT NULL,
  `rate_per_gram` double DEFAULT NULL,
  `tax_amount` double DEFAULT NULL,
  `total_price` double DEFAULT NULL,
  `wastage_percent` double DEFAULT NULL,
  `invoice_id` bigint DEFAULT NULL,
  PRIMARY KEY (`sales_item_id`),
  KEY `FKhru2t526xaq7mdlav6qr0cy8r` (`invoice_id`),
  CONSTRAINT `FKhru2t526xaq7mdlav6qr0cy8r` FOREIGN KEY (`invoice_id`) REFERENCES `sales_invoices` (`invoice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_items`
--

LOCK TABLES `sales_items` WRITE;
/*!40000 ALTER TABLE `sales_items` DISABLE KEYS */;
INSERT INTO `sales_items` VALUES (1,12.5,'71131910','1','Gold Necklace',2500,11.7,'22K',6000,2250,75000,5,1),(2,111,'1112','11','asd',11,11,'11',1,11,11,1111,2),(3,111,'1112','11','asd',11,11,'11',1,11,11,1111,3),(4,0,'',NULL,'',0,0,'',0,0,0,0,4),(5,0,'',NULL,'',0,0,'',0,0,0,0,5),(6,12.5,'71131910','1','Gold Necklace',2500,11.7,'22K',6000,2250,75000,5,6),(7,12.5,'71131910','1','Gold Necklace',2500,11.7,'22K',6000,2250,75000,5,7),(14,5.2,'71131930','2','Diamond Ring',4000,5,'18K',8000,3600,120000,3,12),(15,8,'71131920','3','Gold Bracelet',3000,7.6,'22K',6200,900,30000,4,12),(16,5.2,'71131930','2','Diamond Ring',4000,5,'18K',8000,3600,120000,3,13),(17,8,'71131920','3','Gold Bracelet',3000,7.6,'22K',6200,900,30000,4,13),(18,5.2,'71131930','2','Diamond Ring',4000,5,'18K',8000,3600,120000,3,14),(19,8,'71131920','3','Gold Bracelet',3000,7.6,'22K',6200,900,30000,4,14),(20,5.2,'71131930','2','Diamond Ring',4000,5,'18K',8000,3600,120000,3,15),(21,8,'71131920','3','Gold Bracelet',3000,7.6,'22K',6200,900,30000,4,15),(22,1,'1232','100','gold chain',1,1,'1',1,111,1000,11,16),(23,5.2,'71131930','2','Diamond Ring',4000,5,'18K',8000,3600,120000,3,17),(24,8,'71131920','3','Gold Bracelet',3000,7.6,'22K',6200,900,30000,4,17),(25,5.2,'71131930','2','Diamond Ring',4000,5,'18K',8000,3600,120000,3,18),(26,8,'71131920','3','Gold Bracelet',3000,7.6,'22K',6200,900,30000,4,18),(27,5.2,'71131930','2','Diamond Ring',4000,5,'18K',8000,3600,120000,3,19),(28,8,'71131920','3','Gold Bracelet',3000,7.6,'22K',6200,900,30000,4,19),(29,6.5,'71131910','4','Gold Earrings',3500,6,'22K',6250,1230,42230,2,20),(30,6.5,'71131910','4','Gold Earrings',3500,6,'22K',6250,1230,42230,2,21),(31,6.5,'71131910','4','Gold Earrings',3500,6,'22K',6250,1230,42230,2,22),(32,6.5,'71131910','4','Gold Earrings',3500,6,'22K',6250,1230,42230,2,23),(33,6.5,'71131910','4','Gold Earrings',3500,6,'22K',6250,1230,42230,2,24),(34,6.5,'71131910','4','Gold Earrings',3500,6,'22K',6250,1230,42230,2,25),(35,6.5,'71131910','4','Gold Earrings',3500,6,'22K',6250,1230,42230,2,26),(36,6.5,'71131910','4','Gold Earrings',3500,6,'22K',6250,1230,42230,2,27),(38,6.5,'71131910','4','Gold Earrings',3500,6,'22K',6250,1230,42230,2,29),(39,1,'f11','110','ring',1,11,'11',1,111,10000,1,30);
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
  `return_amount` double DEFAULT NULL,
  `return_date` date DEFAULT NULL,
  `return_reason` text,
  `invoice_id` bigint NOT NULL,
  `item_id` bigint NOT NULL,
  PRIMARY KEY (`return_id`),
  KEY `FK2049kdwikg7eurihgq3ltmkij` (`invoice_id`),
  KEY `FKkhdxdaylp178e3fi80k3jmnf1` (`item_id`),
  CONSTRAINT `FK2049kdwikg7eurihgq3ltmkij` FOREIGN KEY (`invoice_id`) REFERENCES `sales_invoices` (`invoice_id`),
  CONSTRAINT `FKkhdxdaylp178e3fi80k3jmnf1` FOREIGN KEY (`item_id`) REFERENCES `sales_items` (`sales_item_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_returns`
--

LOCK TABLES `sales_returns` WRITE;
/*!40000 ALTER TABLE `sales_returns` DISABLE KEYS */;
INSERT INTO `sales_returns` VALUES (1,'John Doe',1,'Credit Note',52000,'2025-08-11','Customer did not like the design.',1,1),(2,'sd',1,'Cash',122,'2025-08-11','sdf',2,2),(3,'asd',1,'Bank',1212,'2025-08-11','asd',1,1),(4,'asd',1,'Bank',1212,'2025-08-11','asd',1,1),(5,'asd',1,'Cash',121,'2025-08-11','sd',1,1),(6,'John Doe',1,'Credit Note',52000,'2025-08-11','Customer did not like the design.',1,1);
/*!40000 ALTER TABLE `sales_returns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales_summary_reports`
--

DROP TABLE IF EXISTS `sales_summary_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales_summary_reports` (
  `report_id` bigint NOT NULL AUTO_INCREMENT,
  `generated_on` datetime(6) DEFAULT NULL,
  `report_date` date DEFAULT NULL,
  `report_type` enum('DAILY','MONTHLY','YEARLY') DEFAULT NULL,
  `total_customers` int DEFAULT NULL,
  `total_discount` double DEFAULT NULL,
  `total_items_sold` int DEFAULT NULL,
  `total_sales` double DEFAULT NULL,
  `total_tax` double DEFAULT NULL,
  PRIMARY KEY (`report_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales_summary_reports`
--

LOCK TABLES `sales_summary_reports` WRITE;
/*!40000 ALTER TABLE `sales_summary_reports` DISABLE KEYS */;
INSERT INTO `sales_summary_reports` VALUES (1,'2025-08-13 05:00:19.155322','2025-08-01','DAILY',3,6000,3,300000,8820),(2,'2025-08-13 05:04:46.905628','2025-08-01','DAILY',3,6000,3,300000,8820),(3,'2025-08-13 05:10:23.859222','2025-08-14','DAILY',0,0,0,0,0),(4,'2025-08-13 05:19:33.726806','2025-08-14','DAILY',1,100,1,55000,1001),(5,'2025-08-13 08:45:09.693717','2025-08-13','DAILY',2,2000,2,82000,2400),(6,'2025-08-13 08:45:17.247357','2025-08-13','DAILY',2,2000,2,82000,2400),(7,'2025-08-13 08:45:41.999738','2025-08-13','DAILY',2,2000,2,82000,2400),(8,'2025-08-13 08:45:45.838951','2025-08-13','DAILY',2,2000,2,82000,2400),(9,'2025-08-13 08:45:53.973351','2025-08-13','DAILY',2,2000,2,82000,2400),(10,'2025-08-13 08:46:03.169428','2025-08-13','DAILY',2,2000,2,82000,2400),(11,'2025-08-13 08:49:25.692230','2025-08-01','DAILY',3,6000,3,300000,8820),(12,'2025-08-13 08:49:31.196395','2025-08-01','DAILY',3,6000,3,300000,8820),(13,'2025-08-13 08:49:35.760007','2025-08-01','DAILY',3,6000,3,300000,8820),(14,'2025-08-13 08:59:06.220652','2025-09-01','MONTHLY',0,0,0,0,0),(15,'2025-08-13 08:59:23.575900','2025-08-01','DAILY',3,6000,3,300000,8820),(16,'2025-08-13 08:59:34.301838','2025-08-01','DAILY',3,6000,3,300000,8820),(17,'2025-08-13 08:59:41.080855','2025-08-01','MONTHLY',15,43122,22,1487022,42693),(18,'2025-08-13 08:59:45.776904','2025-08-01','MONTHLY',15,43122,22,1487022,42693),(19,'2025-08-13 08:59:59.470801','2025-07-01','MONTHLY',0,0,0,0,0),(20,'2025-08-13 09:00:45.591304','2025-06-01','MONTHLY',0,0,0,0,0),(21,'2025-08-13 09:02:44.595705','2025-06-01','DAILY',0,0,0,0,0),(22,'2025-08-13 09:15:31.246454','2025-08-01','MONTHLY',15,43122,22,1487022,42693);
/*!40000 ALTER TABLE `sales_summary_reports` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms_notifications`
--

LOCK TABLES `sms_notifications` WRITE;
/*!40000 ALTER TABLE `sms_notifications` DISABLE KEYS */;
INSERT INTO `sms_notifications` VALUES (1,'Invoice','FAILED','2025-08-18 12:33:13.259226',29);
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
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_8xmc0rpdougqaftbgr1s2tolo` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendors`
--

LOCK TABLES `vendors` WRITE;
/*!40000 ALTER TABLE `vendors` DISABLE KEYS */;
INSERT INTO `vendors` VALUES (1,NULL,NULL,'2025-08-18 05:19:46.635584','prashanth@nishgrid.com',NULL,'prashanth','1234567890'),(2,NULL,NULL,'2025-08-18 05:45:22.341629','prashanth@ni.com',NULL,'prashanth','1232123'),(3,NULL,NULL,'2025-08-18 05:55:18.494468','binnu@nishgrid.com',NULL,'binnu','11'),(4,'sdf','sdf','2025-08-18 06:05:24.627034','aruna@gmail.com','12321','aruna','1232'),(5,'','','2025-08-18 06:06:10.126275','','','','');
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

-- Dump completed on 2025-08-19 11:28:14
