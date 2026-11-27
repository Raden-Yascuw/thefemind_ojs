/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-13.0.2-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: the_femind_ojs
-- ------------------------------------------------------
-- Server version	13.0.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `access_keys`
--

DROP TABLE IF EXISTS `access_keys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `access_keys` (
  `access_key_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `context` varchar(40) NOT NULL,
  `key_hash` varchar(40) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `assoc_id` bigint(20) DEFAULT NULL,
  `expiry_date` datetime NOT NULL,
  PRIMARY KEY (`access_key_id`),
  KEY `access_keys_hash` (`key_hash`,`user_id`,`context`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `access_keys`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `access_keys` WRITE;
/*!40000 ALTER TABLE `access_keys` DISABLE KEYS */;
/*!40000 ALTER TABLE `access_keys` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `announcement_settings`
--

DROP TABLE IF EXISTS `announcement_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `announcement_settings` (
  `announcement_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) DEFAULT NULL,
  UNIQUE KEY `announcement_settings_pkey` (`announcement_id`,`locale`,`setting_name`),
  KEY `announcement_settings_announcement_id` (`announcement_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcement_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `announcement_settings` WRITE;
/*!40000 ALTER TABLE `announcement_settings` DISABLE KEYS */;
INSERT INTO `announcement_settings` VALUES
(1,'en_US','description','<p><strong>The Femind: Journal of Psychology of Women and Gender</strong> (e-ISSN: 2337-4845 | p-ISSN: 2620-7486), published by the Faculty of Psychology, Universitas Indonesia, proudly announces the release of our Inaugural Issue (Volume 1, Number 1, November 2026) featuring 6 peer-reviewed articles. All articles are immediately available in full-text PDF under the Creative Commons Attribution 4.0 International License (CC BY 4.0) with Zero Embargo and Zero Article Processing Charges (Diamond Open Access).</p>','string'),
(1,'en_US','descriptionShort','<p><strong>The Femind: Journal of Psychology of Women and Gender</strong> (e-ISSN: 2337-4845 | p-ISSN: 2620-7486) has officially published its Inaugural Issue Vol. 1 No. 1 (November 2026) under a Diamond Open Access policy (Rp 0 APC, CC BY 4.0) and invites submissions for Vol. 1 No. 2.</p>','string'),
(1,'en_US','title','Publication of Inaugural Issue Vol. 1 No. 1 (November 2026) & Call for Papers Vol. 1 No. 2 (May 2027)','string');
/*!40000 ALTER TABLE `announcement_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `announcement_type_settings`
--

DROP TABLE IF EXISTS `announcement_type_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `announcement_type_settings` (
  `type_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL,
  UNIQUE KEY `announcement_type_settings_pkey` (`type_id`,`locale`,`setting_name`),
  KEY `announcement_type_settings_type_id` (`type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcement_type_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `announcement_type_settings` WRITE;
/*!40000 ALTER TABLE `announcement_type_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `announcement_type_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `announcement_types`
--

DROP TABLE IF EXISTS `announcement_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `announcement_types` (
  `type_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `assoc_type` smallint(6) NOT NULL,
  `assoc_id` bigint(20) NOT NULL,
  PRIMARY KEY (`type_id`),
  KEY `announcement_types_assoc` (`assoc_type`,`assoc_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcement_types`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `announcement_types` WRITE;
/*!40000 ALTER TABLE `announcement_types` DISABLE KEYS */;
/*!40000 ALTER TABLE `announcement_types` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `announcements`
--

DROP TABLE IF EXISTS `announcements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `announcements` (
  `announcement_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `assoc_type` smallint(6) DEFAULT NULL,
  `assoc_id` bigint(20) NOT NULL,
  `type_id` bigint(20) DEFAULT NULL,
  `date_expire` date DEFAULT NULL,
  `date_posted` datetime NOT NULL,
  PRIMARY KEY (`announcement_id`),
  KEY `announcements_assoc` (`assoc_type`,`assoc_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcements`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `announcements` WRITE;
/*!40000 ALTER TABLE `announcements` DISABLE KEYS */;
INSERT INTO `announcements` VALUES
(1,256,1,NULL,NULL,'2026-11-25 08:00:00');
/*!40000 ALTER TABLE `announcements` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `auth_sources`
--

DROP TABLE IF EXISTS `auth_sources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_sources` (
  `auth_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(60) NOT NULL,
  `plugin` varchar(32) NOT NULL,
  `auth_default` smallint(6) NOT NULL DEFAULT 0,
  `settings` text DEFAULT NULL,
  PRIMARY KEY (`auth_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_sources`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `auth_sources` WRITE;
/*!40000 ALTER TABLE `auth_sources` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_sources` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `author_settings`
--

DROP TABLE IF EXISTS `author_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `author_settings` (
  `author_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  UNIQUE KEY `author_settings_pkey` (`author_id`,`locale`,`setting_name`),
  KEY `author_settings_author_id` (`author_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `author_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `author_settings` WRITE;
/*!40000 ALTER TABLE `author_settings` DISABLE KEYS */;
INSERT INTO `author_settings` VALUES
(2,'','country','ID'),
(2,'','orcid','https://orcid.org/0000-0002-4101-1001'),
(2,'','url',''),
(2,'en_US','affiliation','Faculty of Psychology, Universitas Negeri Malang, Indonesia'),
(2,'en_US','biography',''),
(2,'en_US','familyName','Amalia'),
(2,'en_US','givenName','Nira'),
(2,'en_US','preferredPublicName',''),
(3,'','country','ID'),
(3,'','orcid','https://orcid.org/0000-0002-4102-1002'),
(3,'','url',''),
(3,'en_US','affiliation','Program Studi Psikologi, Universitas Islam Negeri Sunan Kalijaga Yogyakarta, Indonesia'),
(3,'en_US','biography',''),
(3,'en_US','familyName','Grace'),
(3,'en_US','givenName','Isabella'),
(4,'','country','ID'),
(4,'','orcid','https://orcid.org/0000-0002-4103-1003'),
(4,'','url',''),
(4,'en_US','affiliation','Program Studi Psikologi, Universitas Dhyana Pura, Bali, Indonesia'),
(4,'en_US','biography',''),
(4,'en_US','familyName','Althea'),
(4,'en_US','givenName','Jasmine'),
(5,'','country','ID'),
(5,'','orcid','https://orcid.org/0000-0002-4104-1004'),
(5,'','url',''),
(5,'en_US','affiliation','Fakultas Psikologi, Universitas Padjadjaran, Bandung, Indonesia'),
(5,'en_US','biography',''),
(5,'en_US','familyName','Arunika'),
(5,'en_US','givenName','Selena'),
(6,'','country','ID'),
(6,'','orcid','https://orcid.org/0000-0002-4105-1005'),
(6,'','url',''),
(6,'en_US','affiliation','Faculty of Psychology, Universitas Sebelas Maret, Surakarta, Indonesia'),
(6,'en_US','biography',''),
(6,'en_US','familyName','Amara'),
(6,'en_US','givenName','Keisha'),
(7,'','country','ID'),
(7,'','orcid','https://orcid.org/0000-0002-4106-1006'),
(7,'','url',''),
(7,'en_US','affiliation','Fakultas Psikologi, Universitas Negeri Malang, Indonesia'),
(7,'en_US','biography',''),
(7,'en_US','familyName','Maharani'),
(7,'en_US','givenName','Alya');
/*!40000 ALTER TABLE `author_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `authors`
--

DROP TABLE IF EXISTS `authors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `authors` (
  `author_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `email` varchar(90) NOT NULL,
  `include_in_browse` smallint(6) NOT NULL DEFAULT 1,
  `publication_id` bigint(20) NOT NULL,
  `seq` double(8,2) NOT NULL DEFAULT 0.00,
  `user_group_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`author_id`),
  KEY `authors_publication_id` (`publication_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `authors`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `authors` WRITE;
/*!40000 ALTER TABLE `authors` DISABLE KEYS */;
INSERT INTO `authors` VALUES
(2,'natarazyaa@gmail.com',1,1,1.00,14),
(3,'Wawaa.0409@gmail.com',1,2,0.00,14),
(4,'jionaraangel@gmail.com',1,3,0.00,14),
(5,'jionaraangeline@gmail.com',1,4,0.00,14),
(6,'satokenzie13@gmail.com',1,5,0.00,14),
(7,'maowciell@gmail.com',1,6,0.00,14);
/*!40000 ALTER TABLE `authors` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `context_id` bigint(20) NOT NULL,
  `parent_id` bigint(20) NOT NULL,
  `seq` bigint(20) DEFAULT NULL,
  `path` varchar(255) NOT NULL,
  `image` text DEFAULT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_path` (`context_id`,`path`),
  KEY `category_context_id` (`context_id`,`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `category_settings`
--

DROP TABLE IF EXISTS `category_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `category_settings` (
  `category_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL COMMENT '(bool|int|float|string|object)',
  UNIQUE KEY `category_settings_pkey` (`category_id`,`locale`,`setting_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `category_settings` WRITE;
/*!40000 ALTER TABLE `category_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `category_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `citation_settings`
--

DROP TABLE IF EXISTS `citation_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `citation_settings` (
  `citation_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL,
  UNIQUE KEY `citation_settings_pkey` (`citation_id`,`locale`,`setting_name`),
  KEY `citation_settings_citation_id` (`citation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `citation_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `citation_settings` WRITE;
/*!40000 ALTER TABLE `citation_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `citation_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `citations`
--

DROP TABLE IF EXISTS `citations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `citations` (
  `citation_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `publication_id` bigint(20) NOT NULL DEFAULT 0,
  `raw_citation` text NOT NULL,
  `seq` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`citation_id`),
  UNIQUE KEY `citations_publication_seq` (`publication_id`,`seq`),
  KEY `citations_publication` (`publication_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `citations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `citations` WRITE;
/*!40000 ALTER TABLE `citations` DISABLE KEYS */;
INSERT INTO `citations` VALUES
(1,1,'Alonso-Almeida, M. M., Perramon, J., & Bagur-Femenias, L. (2017). Leadership styles and corporate social responsibility management: Analysis from a gender perspective. Business Ethics, the Environment & Responsibility, 26(2), 147-161. https://doi.org/10.1111/beer.12139',1),
(2,1,'Eagly, A. H., & Karau, S. J. (2002). Role congruity theory of prejudice toward female leaders. Psychological Review, 109(3), 573-598. https://doi.org/10.1037/0033-295X.109.3.573',2),
(3,1,'Eagly, A. H., & Koenig, A. M. (2021). The vicious cycle linking stereotypes and social roles. Current Directions in Psychological Science, 30(4), 343-350. https://doi.org/10.1177/09637214211013775',3),
(4,1,'Heilman, M. E. (2012). Gender stereotypes and workplace bias. Research in Organizational Behavior, 32, 113-135. https://doi.org/10.1016/j.riob.2012.11.003',4),
(5,1,'Rudman, L. A., Moss-Racusin, C. A., Phelan, J. E., & Nauts, S. (2012). Status incongruity and backlash effects: Defending the gender hierarchy motivates prejudice against female leaders. Journal of Experimental Social Psychology, 48(1), 165-179. https://doi.org/10.1016/j.jesp.2011.10.008',5),
(6,2,'Akhtar, S., & Barlow, J. (2018). Forgiveness Therapy for the Promotion of Mental Well-Being: A Systematic Review and Meta-Analysis. Trauma, Violence, & Abuse, 19, 107-122. https://doi.org/10.1177/1524838016637079',1),
(7,2,'Chu, Y.-C., Wang, H.-H., Chou, F., Hsu, Y.-F., & Liao, K.-L. (2023). Outcomes of trauma-informed care on the psychological health of women experiencing intimate partner violence. Journal of Psychiatric and Mental Health Nursing. https://doi.org/10.1111/jpm.12976',2),
(8,2,'Dokkedahl, S., Kirubakaran, R., Bech-Hansen, D., Kristensen, T., & Elklit, A. (2022). The psychological subtype of intimate partner violence and its effect on mental health. Systematic Reviews, 11. https://doi.org/10.1186/s13643-022-02025-z',3),
(9,2,'Sardinha, L., Maheu-Giroux, M., Stockl, H., Meyer, S., & Garcia-Moreno, C. (2022). Global, regional, and national prevalence estimates of physical or sexual intimate partner violence against women. The Lancet, 399, 803-813. https://doi.org/10.1016/s0140-6736(21)02664-7',4),
(10,3,'Cash, T. F., & Smolak, L. (2011). Body image: A handbook of science, practice, and prevention (2nd ed.). The Guilford Press.',1),
(11,3,'Hodgkinson, E. L., Smith, D. M., & Wittkowski, A. (2014). Women\'s experiences of their pregnancy and postpartum body image: A systematic review and meta-synthesis. BMC Pregnancy and Childbirth, 14(1), 1-11. https://doi.org/10.1186/1471-2393-14-330',2),
(12,3,'Homan, K. J., & Tylka, T. L. (2018). Development and exploration of the gratitude model of body appreciation in women. Body Image, 25, 14-22. https://doi.org/10.1016/j.bodyim.2018.01.008',3),
(13,3,'Tylka, T. L., & Wood-Barcalow, N. L. (2015). What is and what is not positive body image? Conceptual foundations and construct definition. Body Image, 14, 118-129. https://doi.org/10.1016/j.bodyim.2015.04.001',4),
(14,4,'Arfianto, M. A., Mustikasari, M., & Wardani, I. Y. (2020). Is social support related to psychological wellbeing in working mother? Jurnal Keperawatan Jiwa, 8(4), 505-514. https://doi.org/10.26714/jkj.8.4.2020.505-514',1),
(15,4,'Cutrona, C. E., & Russell, D. (1987). The provisions of social relationships and adaptation to stress. Advances in Personal Relationships, 1, 37-67.',2),
(16,4,'Obrenovic, B., Jianguo, D., Khudaykulov, A., & Khan, M. A. S. (2020). Work-Family Conflict Impact on Psychological Safety and Psychological Well-Being. Frontiers in Psychology, 11, 475. https://doi.org/10.3389/fpsyg.2020.00475',3),
(17,4,'Ryff, C. D. (2014). Psychological well-being revisited: Advances in the science and practice of eudaimonia. Psychotherapy and Psychosomatics, 83(1), 10-28. https://doi.org/10.1159/000353263',4),
(18,5,'Bandura, A. (1998). Personal and collective efficacy in human adaptation and change. Advances in Psychological Science, 1, 51-71.',1),
(19,5,'Cotter, D. A., Hermsen, J. M., Ovadia, S., & Vanneman, R. (2007). The glass ceiling effect. Social Forces, 80(2), 655-681. https://doi.org/10.1353/sof.2001.0091',2),
(20,5,'Purcell, D., MacArthur, K. R., & Samblanet, S. (2010). Gender and the glass ceiling at work. Sociology Compass, 4(9), 705-717. https://doi.org/10.1111/j.1751-9020.2010.00304.x',3),
(21,5,'Soleymanpour Omran, M., Alizadeh, H., & Esmaeeli, B. (2019). The analysis of glass ceiling phenomenon in the promotion of women\'s abilities in organizations. International Journal of Organizational Leadership, 4(3), 315-323. https://doi.org/10.33844/ijol.2015.60323',4),
(22,6,'Burns, R. B. (1993). Konsep diri: Teori, pengukuran, perkembangan, dan perilaku. Arcan.',1),
(23,6,'Calhoun, J. F., & Acocella, J. R. (1995). Psikologi tentang penyesuaian diri dan hubungan kemanusiaan. IKIP Semarang Press.',2),
(24,6,'Hurlock, E. B. (1999). Psikologi perkembangan: Suatu pendekatan sepanjang rentang kehidupan. Erlangga.',3),
(25,6,'Rakhmat, J. (2007). Psikologi komunikasi (Cet. ke-25). Remaja Rosdakarya.',4);
/*!40000 ALTER TABLE `citations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `completed_payments`
--

DROP TABLE IF EXISTS `completed_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `completed_payments` (
  `completed_payment_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `timestamp` datetime NOT NULL,
  `payment_type` bigint(20) NOT NULL,
  `context_id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `assoc_id` bigint(20) DEFAULT NULL,
  `amount` double(8,2) NOT NULL,
  `currency_code_alpha` varchar(3) DEFAULT NULL,
  `payment_method_plugin_name` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`completed_payment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `completed_payments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `completed_payments` WRITE;
/*!40000 ALTER TABLE `completed_payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `completed_payments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `controlled_vocab_entries`
--

DROP TABLE IF EXISTS `controlled_vocab_entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `controlled_vocab_entries` (
  `controlled_vocab_entry_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `controlled_vocab_id` bigint(20) NOT NULL,
  `seq` double(8,2) DEFAULT NULL,
  PRIMARY KEY (`controlled_vocab_entry_id`),
  KEY `controlled_vocab_entries_cv_id` (`controlled_vocab_id`,`seq`)
) ENGINE=InnoDB AUTO_INCREMENT=92 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `controlled_vocab_entries`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `controlled_vocab_entries` WRITE;
/*!40000 ALTER TABLE `controlled_vocab_entries` DISABLE KEYS */;
INSERT INTO `controlled_vocab_entries` VALUES
(15,2,1.00),
(16,2,2.00),
(17,2,3.00),
(18,2,4.00),
(19,2,5.00),
(20,2,6.00),
(21,3,1.00),
(22,3,2.00),
(23,3,3.00),
(24,3,4.00),
(25,4,1.00),
(26,4,2.00),
(27,4,3.00),
(29,5,1.00),
(28,6,1.00),
(30,7,1.00),
(31,7,2.00),
(32,7,3.00),
(33,7,4.00),
(34,7,5.00),
(35,8,1.00),
(36,8,2.00),
(37,8,3.00),
(38,8,4.00),
(39,9,1.00),
(40,9,2.00),
(41,9,3.00),
(43,10,1.00),
(42,11,1.00),
(44,12,1.00),
(45,12,2.00),
(46,12,3.00),
(47,12,4.00),
(48,13,1.00),
(49,13,2.00),
(50,13,3.00),
(51,13,4.00),
(52,14,1.00),
(53,14,2.00),
(55,15,1.00),
(54,16,1.00),
(56,17,1.00),
(57,17,2.00),
(58,17,3.00),
(59,17,4.00),
(60,18,1.00),
(61,18,2.00),
(62,18,3.00),
(63,18,4.00),
(64,19,1.00),
(65,19,2.00),
(67,20,1.00),
(66,21,1.00),
(68,22,1.00),
(69,22,2.00),
(70,22,3.00),
(71,22,4.00),
(72,23,1.00),
(73,23,2.00),
(74,23,3.00),
(75,23,4.00),
(76,24,1.00),
(77,24,2.00),
(79,25,1.00),
(78,26,1.00),
(80,27,1.00),
(81,27,2.00),
(82,27,3.00),
(83,27,4.00),
(84,28,1.00),
(85,28,2.00),
(86,28,3.00),
(87,28,4.00),
(88,29,1.00),
(89,29,2.00),
(91,30,1.00),
(90,31,1.00);
/*!40000 ALTER TABLE `controlled_vocab_entries` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `controlled_vocab_entry_settings`
--

DROP TABLE IF EXISTS `controlled_vocab_entry_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `controlled_vocab_entry_settings` (
  `controlled_vocab_entry_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL,
  UNIQUE KEY `c_v_e_s_pkey` (`controlled_vocab_entry_id`,`locale`,`setting_name`),
  KEY `c_v_e_s_entry_id` (`controlled_vocab_entry_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `controlled_vocab_entry_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `controlled_vocab_entry_settings` WRITE;
/*!40000 ALTER TABLE `controlled_vocab_entry_settings` DISABLE KEYS */;
INSERT INTO `controlled_vocab_entry_settings` VALUES
(15,'en_US','submissionKeyword','Gender','string'),
(16,'en_US','submissionKeyword','Gender Norms','string'),
(17,'en_US','submissionKeyword','Gender Stereotypes','string'),
(18,'en_US','submissionKeyword','Organizational Gender Gaps','string'),
(19,'en_US','submissionKeyword','Role Congruity Theory','string'),
(20,'en_US','submissionKeyword','Social Role Theory','string'),
(21,'en_US','submissionSubject','Psychology of Women','string'),
(22,'en_US','submissionSubject','Organizational Psychology','string'),
(23,'en_US','submissionSubject','Gender Stereotypes','string'),
(24,'en_US','submissionSubject','Role Congruity Theory','string'),
(25,'en_US','submissionDiscipline','Psychology','string'),
(26,'en_US','submissionDiscipline','Gender Studies','string'),
(27,'en_US','submissionDiscipline','Industrial and Organizational Psychology','string'),
(28,'en_US','submissionAgency','Faculty of Psychology, Universitas Negeri Malang (Academic Simulation Grant 2026)','string'),
(29,'','submissionLanguage','en','string'),
(30,'en_US','submissionKeyword','Violence Against Women','string'),
(31,'en_US','submissionKeyword','Psychological Intervention','string'),
(32,'en_US','submissionKeyword','Recovery Strategy','string'),
(33,'en_US','submissionKeyword','Cognitive Behavioral Therapy','string'),
(34,'en_US','submissionKeyword','Trauma Recovery','string'),
(35,'en_US','submissionSubject','Violence Against Women','string'),
(36,'en_US','submissionSubject','Psychological Intervention','string'),
(37,'en_US','submissionSubject','Cognitive Behavioral Therapy','string'),
(38,'en_US','submissionSubject','Trauma Recovery','string'),
(39,'en_US','submissionDiscipline','Clinical Psychology','string'),
(40,'en_US','submissionDiscipline','Psychology of Women and Gender','string'),
(41,'en_US','submissionDiscipline','Social Work','string'),
(42,'en_US','submissionAgency','Program Studi Psikologi, UIN Sunan Kalijaga Yogyakarta','string'),
(43,'','submissionLanguage','id','string'),
(44,'en_US','submissionKeyword','Body Image','string'),
(45,'en_US','submissionKeyword','Self-Acceptance','string'),
(46,'en_US','submissionKeyword','Postpartum Women','string'),
(47,'en_US','submissionKeyword','Maternal Well-Being','string'),
(48,'en_US','submissionSubject','Body Image','string'),
(49,'en_US','submissionSubject','Self-Acceptance','string'),
(50,'en_US','submissionSubject','Postpartum Women','string'),
(51,'en_US','submissionSubject','Maternal Psychology','string'),
(52,'en_US','submissionDiscipline','Developmental Psychology','string'),
(53,'en_US','submissionDiscipline','Women\'s Health Psychology','string'),
(54,'en_US','submissionAgency','Universitas Dhyana Pura, Bali, Indonesia','string'),
(55,'','submissionLanguage','id','string'),
(56,'en_US','submissionKeyword','Perceived Social Support','string'),
(57,'en_US','submissionKeyword','Psychological Well-Being','string'),
(58,'en_US','submissionKeyword','Working Mothers','string'),
(59,'en_US','submissionKeyword','Work-Family Balance','string'),
(60,'en_US','submissionSubject','Perceived Social Support','string'),
(61,'en_US','submissionSubject','Psychological Well-Being','string'),
(62,'en_US','submissionSubject','Working Mothers','string'),
(63,'en_US','submissionSubject','Work-Family Balance','string'),
(64,'en_US','submissionDiscipline','Social Psychology','string'),
(65,'en_US','submissionDiscipline','Family and Community Psychology','string'),
(66,'en_US','submissionAgency','Fakultas Psikologi, Universitas Padjadjaran, Indonesia','string'),
(67,'','submissionLanguage','id','string'),
(68,'en_US','submissionKeyword','Glass Ceiling','string'),
(69,'en_US','submissionKeyword','Gender Stereotypes','string'),
(70,'en_US','submissionKeyword','Self-Efficacy','string'),
(71,'en_US','submissionKeyword','Female Civil Servants','string'),
(72,'en_US','submissionSubject','Glass Ceiling','string'),
(73,'en_US','submissionSubject','Gender Stereotypes','string'),
(74,'en_US','submissionSubject','Self-Efficacy','string'),
(75,'en_US','submissionSubject','Female Civil Servants','string'),
(76,'en_US','submissionDiscipline','Industrial and Organizational Psychology','string'),
(77,'en_US','submissionDiscipline','Gender Studies','string'),
(78,'en_US','submissionAgency','Faculty of Psychology, Universitas Sebelas Maret, Indonesia','string'),
(79,'','submissionLanguage','en','string'),
(80,'en_US','submissionKeyword','Gender Stereotypes','string'),
(81,'en_US','submissionKeyword','Self-Concept','string'),
(82,'en_US','submissionKeyword','Psychology of Women','string'),
(83,'en_US','submissionKeyword','Patriarchal Culture','string'),
(84,'en_US','submissionSubject','Gender Stereotypes','string'),
(85,'en_US','submissionSubject','Self-Concept','string'),
(86,'en_US','submissionSubject','Patriarchal Culture','string'),
(87,'en_US','submissionSubject','Psychology of Women','string'),
(88,'en_US','submissionDiscipline','Social Psychology','string'),
(89,'en_US','submissionDiscipline','Gender and Cultural Psychology','string'),
(90,'en_US','submissionAgency','Fakultas Psikologi, Universitas Negeri Malang, Indonesia','string'),
(91,'','submissionLanguage','id','string');
/*!40000 ALTER TABLE `controlled_vocab_entry_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `controlled_vocabs`
--

DROP TABLE IF EXISTS `controlled_vocabs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `controlled_vocabs` (
  `controlled_vocab_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `symbolic` varchar(64) NOT NULL,
  `assoc_type` bigint(20) NOT NULL DEFAULT 0,
  `assoc_id` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`controlled_vocab_id`),
  UNIQUE KEY `controlled_vocab_symbolic` (`symbolic`,`assoc_type`,`assoc_id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `controlled_vocabs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `controlled_vocabs` WRITE;
/*!40000 ALTER TABLE `controlled_vocabs` DISABLE KEYS */;
INSERT INTO `controlled_vocabs` VALUES
(1,'interest',0,0),
(6,'submissionAgency',1048588,1),
(11,'submissionAgency',1048588,2),
(16,'submissionAgency',1048588,3),
(21,'submissionAgency',1048588,4),
(26,'submissionAgency',1048588,5),
(31,'submissionAgency',1048588,6),
(4,'submissionDiscipline',1048588,1),
(9,'submissionDiscipline',1048588,2),
(14,'submissionDiscipline',1048588,3),
(19,'submissionDiscipline',1048588,4),
(24,'submissionDiscipline',1048588,5),
(29,'submissionDiscipline',1048588,6),
(2,'submissionKeyword',1048588,1),
(7,'submissionKeyword',1048588,2),
(12,'submissionKeyword',1048588,3),
(17,'submissionKeyword',1048588,4),
(22,'submissionKeyword',1048588,5),
(27,'submissionKeyword',1048588,6),
(5,'submissionLanguage',1048588,1),
(10,'submissionLanguage',1048588,2),
(15,'submissionLanguage',1048588,3),
(20,'submissionLanguage',1048588,4),
(25,'submissionLanguage',1048588,5),
(30,'submissionLanguage',1048588,6),
(3,'submissionSubject',1048588,1),
(8,'submissionSubject',1048588,2),
(13,'submissionSubject',1048588,3),
(18,'submissionSubject',1048588,4),
(23,'submissionSubject',1048588,5),
(28,'submissionSubject',1048588,6);
/*!40000 ALTER TABLE `controlled_vocabs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `custom_issue_orders`
--

DROP TABLE IF EXISTS `custom_issue_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `custom_issue_orders` (
  `issue_id` bigint(20) NOT NULL,
  `journal_id` bigint(20) NOT NULL,
  `seq` double(8,2) NOT NULL DEFAULT 0.00,
  UNIQUE KEY `custom_issue_orders_pkey` (`issue_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_issue_orders`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `custom_issue_orders` WRITE;
/*!40000 ALTER TABLE `custom_issue_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `custom_issue_orders` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `custom_section_orders`
--

DROP TABLE IF EXISTS `custom_section_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `custom_section_orders` (
  `issue_id` bigint(20) NOT NULL,
  `section_id` bigint(20) NOT NULL,
  `seq` double(8,2) NOT NULL DEFAULT 0.00,
  UNIQUE KEY `custom_section_orders_pkey` (`issue_id`,`section_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_section_orders`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `custom_section_orders` WRITE;
/*!40000 ALTER TABLE `custom_section_orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `custom_section_orders` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `data_object_tombstone_oai_set_objects`
--

DROP TABLE IF EXISTS `data_object_tombstone_oai_set_objects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_object_tombstone_oai_set_objects` (
  `object_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `tombstone_id` bigint(20) NOT NULL,
  `assoc_type` bigint(20) NOT NULL,
  `assoc_id` bigint(20) NOT NULL,
  PRIMARY KEY (`object_id`),
  KEY `data_object_tombstone_oai_set_objects_tombstone_id` (`tombstone_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `data_object_tombstone_oai_set_objects`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `data_object_tombstone_oai_set_objects` WRITE;
/*!40000 ALTER TABLE `data_object_tombstone_oai_set_objects` DISABLE KEYS */;
/*!40000 ALTER TABLE `data_object_tombstone_oai_set_objects` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `data_object_tombstone_settings`
--

DROP TABLE IF EXISTS `data_object_tombstone_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_object_tombstone_settings` (
  `tombstone_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL COMMENT '(bool|int|float|string|object)',
  UNIQUE KEY `data_object_tombstone_settings_pkey` (`tombstone_id`,`locale`,`setting_name`),
  KEY `data_object_tombstone_settings_tombstone_id` (`tombstone_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `data_object_tombstone_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `data_object_tombstone_settings` WRITE;
/*!40000 ALTER TABLE `data_object_tombstone_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `data_object_tombstone_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `data_object_tombstones`
--

DROP TABLE IF EXISTS `data_object_tombstones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_object_tombstones` (
  `tombstone_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `data_object_id` bigint(20) NOT NULL,
  `date_deleted` datetime NOT NULL,
  `set_spec` varchar(255) NOT NULL,
  `set_name` varchar(255) NOT NULL,
  `oai_identifier` varchar(255) NOT NULL,
  PRIMARY KEY (`tombstone_id`),
  KEY `data_object_tombstones_data_object_id` (`data_object_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `data_object_tombstones`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `data_object_tombstones` WRITE;
/*!40000 ALTER TABLE `data_object_tombstones` DISABLE KEYS */;
/*!40000 ALTER TABLE `data_object_tombstones` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `edit_decisions`
--

DROP TABLE IF EXISTS `edit_decisions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `edit_decisions` (
  `edit_decision_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `submission_id` bigint(20) NOT NULL,
  `review_round_id` bigint(20) NOT NULL,
  `stage_id` bigint(20) DEFAULT NULL,
  `round` smallint(6) NOT NULL,
  `editor_id` bigint(20) NOT NULL,
  `decision` smallint(6) NOT NULL,
  `date_decided` datetime NOT NULL,
  PRIMARY KEY (`edit_decision_id`),
  KEY `edit_decisions_submission_id` (`submission_id`),
  KEY `edit_decisions_editor_id` (`editor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `edit_decisions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `edit_decisions` WRITE;
/*!40000 ALTER TABLE `edit_decisions` DISABLE KEYS */;
INSERT INTO `edit_decisions` VALUES
(1,1,0,1,0,5,8,'2026-11-12 12:00:23'),
(2,1,1,3,1,4,1,'2026-11-12 13:14:19'),
(3,1,0,4,0,4,7,'2026-11-12 13:34:42'),
(4,1,1,3,1,3,1,'2026-11-20 07:03:58'),
(5,2,0,1,0,4,1,'2026-11-25 09:24:55'),
(6,2,0,4,0,4,7,'2026-11-25 09:26:25'),
(7,1,0,4,0,4,7,'2026-11-25 09:28:08'),
(8,3,0,1,0,4,1,'2026-11-25 09:29:53'),
(9,3,0,4,0,4,7,'2026-11-25 09:30:42'),
(10,4,0,1,0,4,1,'2026-11-25 09:33:25'),
(11,4,0,4,0,4,7,'2026-11-25 09:33:49'),
(12,2,0,5,0,4,1,'2026-11-25 09:35:14'),
(13,2,0,4,0,4,7,'2026-11-25 09:35:33'),
(14,5,0,1,0,4,8,'2026-11-25 09:36:58'),
(15,6,0,1,0,4,8,'2026-11-25 09:40:16'),
(16,5,2,3,1,4,1,'2026-11-25 09:50:57'),
(17,6,3,3,1,4,1,'2026-11-25 09:52:29'),
(18,6,0,4,0,4,7,'2026-11-25 09:52:51'),
(19,6,0,5,0,4,7,'2026-11-25 09:54:02'),
(20,5,0,4,0,4,7,'2026-11-25 09:55:08');
/*!40000 ALTER TABLE `edit_decisions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `email_log`
--

DROP TABLE IF EXISTS `email_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_log` (
  `log_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `assoc_type` bigint(20) NOT NULL,
  `assoc_id` bigint(20) NOT NULL,
  `sender_id` bigint(20) NOT NULL,
  `date_sent` datetime NOT NULL,
  `event_type` bigint(20) DEFAULT NULL,
  `from_address` varchar(255) DEFAULT NULL,
  `recipients` text DEFAULT NULL,
  `cc_recipients` text DEFAULT NULL,
  `bcc_recipients` text DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `body` text DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `email_log_assoc` (`assoc_type`,`assoc_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `email_log` WRITE;
/*!40000 ALTER TABLE `email_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `email_log_users`
--

DROP TABLE IF EXISTS `email_log_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_log_users` (
  `email_log_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  UNIQUE KEY `email_log_user_id` (`email_log_id`,`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_log_users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `email_log_users` WRITE;
/*!40000 ALTER TABLE `email_log_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_log_users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `email_templates`
--

DROP TABLE IF EXISTS `email_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_templates` (
  `email_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `email_key` varchar(64) NOT NULL COMMENT 'Unique identifier for this email.',
  `context_id` bigint(20) NOT NULL,
  `enabled` smallint(6) NOT NULL DEFAULT 1,
  PRIMARY KEY (`email_id`),
  UNIQUE KEY `email_templates_email_key` (`email_key`,`context_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_templates`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `email_templates` WRITE;
/*!40000 ALTER TABLE `email_templates` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_templates` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `email_templates_default`
--

DROP TABLE IF EXISTS `email_templates_default`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_templates_default` (
  `email_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `email_key` varchar(64) NOT NULL COMMENT 'Unique identifier for this email.',
  `can_disable` smallint(6) NOT NULL DEFAULT 0,
  `can_edit` smallint(6) NOT NULL DEFAULT 0,
  `from_role_id` bigint(20) DEFAULT NULL,
  `to_role_id` bigint(20) DEFAULT NULL,
  `stage_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`email_id`),
  KEY `email_templates_default_email_key` (`email_key`)
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_templates_default`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `email_templates_default` WRITE;
/*!40000 ALTER TABLE `email_templates_default` DISABLE KEYS */;
INSERT INTO `email_templates_default` VALUES
(1,'NOTIFICATION',0,1,NULL,NULL,NULL),
(2,'NOTIFICATION_CENTER_DEFAULT',0,1,NULL,NULL,NULL),
(3,'PASSWORD_RESET_CONFIRM',0,1,NULL,NULL,NULL),
(4,'PASSWORD_RESET',0,1,NULL,NULL,NULL),
(5,'USER_REGISTER',0,1,NULL,NULL,NULL),
(6,'USER_VALIDATE',0,1,NULL,NULL,NULL),
(7,'REVIEWER_REGISTER',0,1,NULL,NULL,NULL),
(8,'PUBLISH_NOTIFY',0,1,NULL,NULL,NULL),
(9,'LOCKSS_EXISTING_ARCHIVE',0,1,NULL,NULL,NULL),
(10,'LOCKSS_NEW_ARCHIVE',0,1,NULL,NULL,NULL),
(11,'SUBMISSION_ACK',1,1,NULL,65536,1),
(12,'SUBMISSION_ACK_NOT_USER',1,1,NULL,65536,1),
(13,'EDITOR_ASSIGN',1,1,16,16,1),
(14,'REVIEW_CANCEL',1,1,16,4096,3),
(15,'REVIEW_REINSTATE',1,1,16,4096,3),
(16,'REVIEW_REQUEST',1,1,16,4096,3),
(17,'REVIEW_REQUEST_SUBSEQUENT',1,1,16,4096,3),
(18,'REVIEW_REQUEST_ONECLICK',1,1,16,4096,3),
(19,'REVIEW_REQUEST_ONECLICK_SUBSEQUENT',1,1,16,4096,3),
(20,'REVIEW_REQUEST_ATTACHED',0,1,16,4096,3),
(21,'REVIEW_REQUEST_ATTACHED_SUBSEQUENT',0,1,16,4096,3),
(22,'REVIEW_REQUEST_REMIND_AUTO',0,1,NULL,4096,3),
(23,'REVIEW_REQUEST_REMIND_AUTO_ONECLICK',0,1,NULL,4096,3),
(24,'REVIEW_CONFIRM',1,1,4096,16,3),
(25,'REVIEW_DECLINE',1,1,4096,16,3),
(26,'REVIEW_ACK',1,1,16,4096,3),
(27,'REVIEW_REMIND',0,1,16,4096,3),
(28,'REVIEW_REMIND_AUTO',0,1,NULL,4096,3),
(29,'REVIEW_REMIND_ONECLICK',0,1,16,4096,3),
(30,'REVIEW_REMIND_AUTO_ONECLICK',0,1,NULL,4096,3),
(31,'EDITOR_DECISION_ACCEPT',0,1,16,65536,3),
(32,'EDITOR_DECISION_SEND_TO_EXTERNAL',0,1,16,65536,3),
(33,'EDITOR_DECISION_SEND_TO_PRODUCTION',0,1,16,65536,5),
(34,'EDITOR_DECISION_REVISIONS',0,1,16,65536,3),
(35,'EDITOR_DECISION_RESUBMIT',0,1,16,65536,3),
(36,'EDITOR_DECISION_DECLINE',0,1,16,65536,3),
(37,'EDITOR_DECISION_INITIAL_DECLINE',0,1,16,65536,1),
(38,'EDITOR_RECOMMENDATION',0,1,16,16,3),
(39,'COPYEDIT_REQUEST',1,1,16,4097,4),
(40,'LAYOUT_REQUEST',1,1,16,4097,5),
(41,'LAYOUT_COMPLETE',1,1,4097,16,5),
(42,'EMAIL_LINK',0,1,1048576,NULL,NULL),
(43,'SUBSCRIPTION_NOTIFY',0,1,NULL,1048576,NULL),
(44,'OPEN_ACCESS_NOTIFY',0,1,NULL,1048576,NULL),
(45,'SUBSCRIPTION_BEFORE_EXPIRY',0,1,NULL,1048576,NULL),
(46,'SUBSCRIPTION_AFTER_EXPIRY',0,1,NULL,1048576,NULL),
(47,'SUBSCRIPTION_AFTER_EXPIRY_LAST',0,1,NULL,1048576,NULL),
(48,'SUBSCRIPTION_PURCHASE_INDL',0,1,NULL,2097152,NULL),
(49,'SUBSCRIPTION_PURCHASE_INSTL',0,1,NULL,2097152,NULL),
(50,'SUBSCRIPTION_RENEW_INDL',0,1,NULL,2097152,NULL),
(51,'SUBSCRIPTION_RENEW_INSTL',0,1,NULL,2097152,NULL),
(52,'CITATION_EDITOR_AUTHOR_QUERY',0,1,NULL,NULL,4),
(53,'REVISED_VERSION_NOTIFY',0,1,NULL,16,3),
(54,'STATISTICS_REPORT_NOTIFICATION',1,1,16,17,NULL),
(55,'ANNOUNCEMENT',0,1,16,1048576,NULL),
(56,'ORCID_COLLECT_AUTHOR_ID',0,1,NULL,NULL,NULL),
(57,'ORCID_REQUEST_AUTHOR_AUTHORIZATION',0,1,NULL,NULL,NULL),
(58,'MANUAL_PAYMENT_NOTIFICATION',0,1,NULL,NULL,NULL),
(59,'PAYPAL_INVESTIGATE_PAYMENT',0,1,NULL,NULL,NULL);
/*!40000 ALTER TABLE `email_templates_default` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `email_templates_default_data`
--

DROP TABLE IF EXISTS `email_templates_default_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_templates_default_data` (
  `email_key` varchar(64) NOT NULL COMMENT 'Unique identifier for this email.',
  `locale` varchar(14) NOT NULL DEFAULT 'en_US',
  `subject` varchar(120) NOT NULL,
  `body` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  UNIQUE KEY `email_templates_default_data_pkey` (`email_key`,`locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_templates_default_data`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `email_templates_default_data` WRITE;
/*!40000 ALTER TABLE `email_templates_default_data` DISABLE KEYS */;
INSERT INTO `email_templates_default_data` VALUES
('ANNOUNCEMENT','en_US','{$title}','<b>{$title}</b><br />\n<br />\n{$summary}<br />\n<br />\nVisit our website to read the <a href=\"{$url}\">full announcement</a>.','This email is sent when a new announcement is created.'),
('ANNOUNCEMENT','id_ID','{$title}','<b>{$title}</b><br />\n<br />\n{$summary}<br />\n<br />\nKunjungi website kami untuk melihat <a href=\"{$url}\">pengumuman selengkapnya</a>.','Surel ini dikirim ketika terdapat pengumuman baru.'),
('CITATION_EDITOR_AUTHOR_QUERY','en_US','Citation Editing','{$authorFirstName},<br />\n<br />\nCould you please verify or provide us with the proper citation for the following reference from your article, {$submissionTitle}:<br />\n<br />\n{$rawCitation}<br />\n<br />\nThanks!<br />\n<br />\n{$userFirstName}<br />\nCopy-Editor, {$contextName}<br />\n','This email allows copyeditors to request additional information about references from authors.'),
('CITATION_EDITOR_AUTHOR_QUERY','id_ID','Penyuntingan Sitiran','{$authorFirstName},<br />\n<br />\nMohon verifikasi atau berikan sitasi yang benar untuk rujukan berikut dari artikel Anda, {$submissionTitle}:<br />\n<br />\n{$rawCitation}<br />\n<br />\nTerimakasih!<br />\n<br />\n{$userFirstName}<br />\nCopy-Editor, {$contextName}<br />\n','Email ini memungkinkan copyeditor untuk meminta informasi tambahan tentang rujukan dari penulis.'),
('COPYEDIT_REQUEST','en_US','Copyediting Request','{$participantName}:<br />\n<br />\nI would ask that you undertake the copyediting of &quot;{$submissionTitle}&quot; for {$contextName} by following these steps.<br />\n1. Click on the Submission URL below.<br />\n2. Open any files available under Draft Files and do your copyediting, while adding any Copyediting Discussions as needed.<br />\n3. Save copyedited file(s), and upload to Copyedited panel.<br />\n4. Notify the Editor that all files have been prepared, and that the Production process may begin.<br />\n<br />\n{$contextName} URL: {$contextUrl}<br />\nSubmission URL: {$submissionUrl}<br />\nUsername: {$participantUsername}','This email is sent by a Section Editor to a submission\'s Copyeditor to request that they begin the copyediting process. It provides information about the submission and how to access it.'),
('COPYEDIT_REQUEST','id_ID','Permohonan Copyediting','{$participantName}:<br />\n<br />\nKami meminta Anda melakukan copyediting terhadap &quot;{$submissionTitle}&quot; untuk {$contextName} mengikuti langkah-langkah berikut.<br />\n1. Klik URL Naskah di bawah.<br />\n2. Buka semua file yang ada di file Draft dan lakukan copyediting, tambahkan Diskusi Copyediting sesuai kebutuhan.<br />\n3. Simpan file yang telah di-copyedit, dan unggah ke panel Sudah Copyedit.<br />\n4. Beritahu Editor bahwa semua file telah siap, dan bahwa proses Produksi dapat dimulai.<br />\n<br />\n{$contextName} URL: {$contextUrl}<br />\nURL Naskah: {$submissionUrl}<br />\nNama pengguna: {$participantUsername}','Email ini dari Editor Bagian ke Copyeditor naskah agar memulai proses copyediting.  Email ini memuat informasi terkait penyerahan naskah dan bagaimana mengaksesnya.'),
('EDITOR_ASSIGN','en_US','Editorial Assignment','{$editorialContactName}:<br />\n<br />\nThe submission, &quot;{$submissionTitle},&quot; to {$contextName} has been assigned to you to see through the editorial process in your role as Section Editor.<br />\n<br />\nSubmission URL: {$submissionUrl}<br />\nUsername: {$editorUsername}<br />\n<br />\nThank you.','This email notifies a Section Editor that the Editor has assigned them the task of overseeing a submission through the editing process. It provides information about the submission and how to access the journal site.'),
('EDITOR_ASSIGN','id_ID','Penugasan Editorial','{$editorialContactName}:<br />\n<br />\nNaskah, &quot;{$submissionTitle},&quot; di {$contextName} telah ditugaskan kepada Anda sebagai Editor Bagian untuk memastikan selesainya seluruh proses editorial.<br />\n<br />\nURL Naskah: {$submissionUrl}<br />\nNama pengguna: {$editorUsername}<br />\n<br />\nTerimakasih.','Email ini memberitahu Editor Bagian bahwa Editor telah memberikan tugas untuk mengawasi suatu naskah dalam menyelesaikan proses editorial. Email ini memberikan informasi mengenai naskah dan cara mengaksesnya di website jurnal.'),
('EDITOR_DECISION_ACCEPT','en_US','Editor Decision','{$authorName}:<br />\n<br />\nWe have reached a decision regarding your submission to {$contextName}, &quot;{$submissionTitle}&quot;.<br />\n<br />\nOur decision is to: Accept Submission','This email from the Editor or Section Editor to an Author notifies them of a final \"accept submission\" decision regarding their submission.'),
('EDITOR_DECISION_ACCEPT','id_ID','Keputusan Editor','{$authorName}:<br />\n<br />\nKami telah membuat keputusan terkait naskah yang Anda kirimkan ke {$contextName}, &quot;{$submissionTitle}&quot;.<br />\n<br />\nKeputusan kami adalah: Naskah Diterima','Email ini dari Editor atau Editor Bagian kepada Penulis memberitahukan keputusan final \"Naskah Diterima\".'),
('EDITOR_DECISION_DECLINE','en_US','Editor Decision','{$authorName}:<br />\n<br />\nWe have reached a decision regarding your submission to {$contextName}, &quot;{$submissionTitle}&quot;.<br />\n<br />\nOur decision is to: Decline Submission','This email from the Editor or Section Editor to an Author notifies them of a final \"decline\" decision regarding their submission.'),
('EDITOR_DECISION_DECLINE','id_ID','Keputusan Editor','{$authorName}:<br />\n<br />\nKami telah membuat keputusan terkait naskah yang Anda kirimkan ke {$contextName}, &quot;{$submissionTitle}&quot;.<br />\n<br />\nKeputusan kami adalah: Naskah Ditolak','Email ini dari Editor atau Editor Bagian kepada Penulis memberitahukan keputusan final \"Naskah Ditolak\".'),
('EDITOR_DECISION_INITIAL_DECLINE','en_US','Editor Decision','\n			{$authorName}:<br />\n<br />\nWe have reached a decision regarding your submission to {$contextName}, &quot;{$submissionTitle}&quot;.<br />\n<br />\nOur decision is to: Decline Submission','This email is sent to the author if the editor declines their submission initially, before the review stage'),
('EDITOR_DECISION_INITIAL_DECLINE','id_ID','Keputusan Penyunting','\n			{$authorName}:<br />\n<br />\nKami telah sampai pada keputusan mengenai naskah Anda {$contextName}, &quot;{$submissionTitle}&quot;.<br />\n<br />\nKeputusannya adalah: Menolak Naskah','Email ini dikirim kepada penulis jika naskah mereka ditolak oleh editor lebih awal, sebelum masuk ke tahap review'),
('EDITOR_DECISION_RESUBMIT','en_US','Editor Decision','{$authorName}:<br />\n<br />\nWe have reached a decision regarding your submission to {$contextName}, &quot;{$submissionTitle}&quot;.<br />\n<br />\nOur decision is to: Resubmit for Review','This email from the Editor or Section Editor to an Author notifies them of a final \"resubmit\" decision regarding their submission.'),
('EDITOR_DECISION_RESUBMIT','id_ID','Keputusan Editor','{$authorName}:<br />\n<br />\nKami telah membuat keputusan terkait naskah yang Anda kirimkan ke {$contextName}, &quot;{$submissionTitle}&quot;.<br />\n<br />\nKeputusan kami adalah: Kirim Ulang untuk Review','Email ini dari Editor atau Editor Bagian kepada Penulis memberitahukan bahwa Penulis perlu mengirim ulang naskahnya.'),
('EDITOR_DECISION_REVISIONS','en_US','Editor Decision','{$authorName}:<br />\n<br />\nWe have reached a decision regarding your submission to {$contextName}, &quot;{$submissionTitle}&quot;.<br />\n<br />\nOur decision is: Revisions Required','This email from the Editor or Section Editor to an Author notifies them of a final \"revisions required\" decision regarding their submission.'),
('EDITOR_DECISION_REVISIONS','id_ID','Keputusan Editor','{$authorName}:<br />\n<br />\nKami telah membuat keputusan terkait naskah yang Anda kirimkan ke {$contextName}, &quot;{$submissionTitle}&quot;.<br />\n<br />\nKeputusan kami adalah: Perlu Revisi','Email ini dari Editor atau Editor Bagian kepada Penulis memberitahukan keputusan final \"Perlu Revisi\".'),
('EDITOR_DECISION_SEND_TO_EXTERNAL','en_US','Editor Decision','{$authorName}:<br />\n<br />\nWe have reached a decision regarding your submission to {$contextName}, &quot;{$submissionTitle}&quot;.<br />\n<br />\nOur decision is to: Send to Review<br />\n<br />\nSubmission URL: {$submissionUrl}','This email from the Editor or Section Editor to an Author notifies them that their submission is being sent to an external review.'),
('EDITOR_DECISION_SEND_TO_EXTERNAL','id_ID','Keputusan Editor','{$authorName}:<br />\n<br />\nKami telah membuat keputusan terkait naskah yang Anda kirimkan ke {$contextName}, &quot;{$submissionTitle}&quot;.<br />\n<br />\nKeputusan kami adalah: Dikirimkan ke Reviewer Eksternal<br />\n<br />\nURL Naskah: {$submissionUrl}','Email ini dari Editor atau Editor Bagian kepada Penulis memberitahukan bahwa naskah dikirimkan ke reviewer eksternal.'),
('EDITOR_DECISION_SEND_TO_PRODUCTION','en_US','Editor Decision','{$authorName}:<br />\n<br />\nThe editing of your submission, &quot;{$submissionTitle},&quot; is complete.  We are now sending it to production.<br />\n<br />\nSubmission URL: {$submissionUrl}','This email from the Editor or Section Editor to an Author notifies them that their submission is being sent to production.'),
('EDITOR_DECISION_SEND_TO_PRODUCTION','id_ID','Keputusan Editor','{$authorName}:<br />\n<br />\nProses editing naskah Anda, &quot;{$submissionTitle},&quot; telah selesai.  Kami sekarang mengirimkannya ke produksi.<br />\n<br />\nURL Naskah: {$submissionUrl}','Email ini dari Editor atau Editor Bagian kepada Penulis memberitahukan bahwa naskah dikirim ke produksi.'),
('EDITOR_RECOMMENDATION','en_US','Editor Recommendation','{$editors}:<br />\n<br />\nThe recommendation regarding the submission to {$contextName}, &quot;{$submissionTitle}&quot; is: {$recommendation}','This email from the recommending Editor or Section Editor to the decision making Editors or Section Editors notifies them of a final recommendation regarding the submission.'),
('EDITOR_RECOMMENDATION','id_ID','Rekomendasi Penyunting','{$editors}:<br />\n<br />\nRekomendasi berkaitan dengan  naskah {$contextName}, &quot;{$submissionTitle}&quot; adalah: {$recommendation}','Email ini berasal dari Editor atau Editor Bagian kepada Editor pengambilan keputusan atau Editor Bagian memberi tahu mereka tentang rekomendasi akhir mengenai naskah tersebut.'),
('EMAIL_LINK','en_US','Article of Possible Interest','Thought you might be interested in seeing &quot;{$submissionTitle}&quot; by {$authorName} published in Vol {$volume}, No {$number} ({$year}) of {$contextName} at &quot;{$articleUrl}&quot;.','This email template provides a registered reader with the opportunity to send information about an article to somebody who may be interested. It is available via the Reading Tools and must be enabled by the Journal Manager in the Reading Tools Administration page.'),
('EMAIL_LINK','id_ID','Artikel Menarik','Anda mungkin tertarik dengan &quot;{$submissionTitle}&quot; oleh {$authorName} diterbitkan di Vol {$volume}, No {$number} ({$year}) {$contextName} yang tersedia di &quot;{$articleUrl}&quot;.','Template email ini memungkinkan pembaca terdaftar mengirimkan informasi tentang suatu artikel kepada seseorang yang mungkin akan tertarik. Email ini tersedia di Alat Baca dan harus diaktifkan oleh Manajer Jurnal di halaman Administrasi Alat Baca.'),
('LAYOUT_COMPLETE','en_US','Galleys Complete','{$editorialContactName}:<br />\n<br />\nGalleys have now been prepared for the manuscript, &quot;{$submissionTitle},&quot; for {$contextName} and are ready for proofreading.<br />\n<br />\nIf you have any questions, please contact me.<br />\n<br />\n{$participantName}','This email from the Layout Editor to the Section Editor notifies them that the layout process has been completed.'),
('LAYOUT_COMPLETE','id_ID','Galley Selesai','{$editorialContactName}:<br />\n<br />\nGalley telah dipersiapkan bagi naskah, &quot;{$submissionTitle},&quot; di {$contextName} dan siap untuk proofreading.<br />\n<br />\nJika ada pertanyaan, silakan hubungi kami.<br />\n<br />\n{$participantName}','Email from the Layout Editor kepada Editor Bagian memberitahukan bahwa proses layout telah selesai.'),
('LAYOUT_REQUEST','en_US','Request Galleys','{$participantName}:<br />\n<br />\nThe submission &quot;{$submissionTitle}&quot; to {$contextName} now needs galleys laid out by following these steps.<br />\n1. Click on the Submission URL below.<br />\n2. Log into the journal and use the Production Ready files to create the galleys according to the journal\'s standards.<br />\n3. Upload the galleys to the Galley Files section.<br />\n4. Notify the Editor using Production Discussions that the galleys are uploaded and ready.<br />\n<br />\n{$contextName} URL: {$contextUrl}<br />\nSubmission URL: {$submissionUrl}<br />\nUsername: {$participantUsername}<br />\n<br />\nIf you are unable to undertake this work at this time or have any questions, please contact me. Thank you for your contribution to this journal.','This email from the Section Editor to the Layout Editor notifies them that they have been assigned the task of performing layout editing on a submission. It provides information about the submission and how to access it.'),
('LAYOUT_REQUEST','id_ID','Permohonan Galley','{$participantName}:<br />\n<br />\nNaskah &quot;{$submissionTitle}&quot; di {$contextName} memerlukan pembuatan galley dengan mengikuti langkah-langkah berikut.<br />\n1. Klik URL Naskah di bawah.<br />\n2. Login ke jurnal dan gunakan file Siap Produksi untuk membuat galley sesuai standar jurnal.<br />\n3. Unggah galley ke bagian File Galley.<br />\n4. Beritahu Editor menggunakan Diskusi Produksi bahwa galley telah diunggah dan siap digunakan.<br />\n<br />\n{$contextName} URL: {$contextUrl}<br />\nURL Naskah: {$submissionUrl}<br />\nNama pengguna: {$participantUsername}<br />\n<br />\nJika Anda tidak dapat melakukan tugas ini saat ini atau mempunyai pertanyaan, silakan hubungi kami.  Terimakasih atas kontribusi Anda ke jurnal ini.','Email dari Editor Bagian kepada Layout Editor memberitahukan bahwa mereka telah ditugaskan untuk melakukan layout editing terhadap suatu naskah.  Email ini memuat informasi terkait penyerahan naskah dan bagaimana mengaksesnya.'),
('LOCKSS_EXISTING_ARCHIVE','en_US','Archiving Request for {$contextName}','Dear [University Librarian]<br />\n<br />\n{$contextName} &amp;lt;{$contextUrl}&amp;gt;, is a journal for which a member of your faculty, [name of member], serves as a [title of position]. The journal is seeking to establish a LOCKSS (Lots of Copies Keep Stuff Safe) compliant archive with this and other university libraries.<br />\n<br />\n[Brief description of journal]<br />\n<br />\nThe URL to the LOCKSS Publisher Manifest for our journal is: {$contextUrl}/gateway/lockss<br />\n<br />\nWe understand that you are already participating in LOCKSS. If we can provide any additional metadata for purposes of registering our journal with your version of LOCKSS, we would be happy to provide it.<br />\n<br />\nThank you,<br />\n{$principalContactSignature}','This email requests the keeper of a LOCKSS archive to consider including this journal in their archive. It provides the URL to the journal\'s LOCKSS Publisher Manifest.'),
('LOCKSS_EXISTING_ARCHIVE','id_ID','Permohonan Pengarsipan untuk {$contextName}','Yang terhormat [Pustakawan Universitas]<br />\n<br />\n{$contextName} &amp;lt;{$contextUrl}&amp;gt;, merupakan jurnal yang salah satu anggota fakultas Anda, [name of member], menjadi [title of position]. Jurnal ini hendak membuat arsip sesuai LOCKSS (Lots of Copies Keep Stuff Safe) di perpustakaan Anda dan perpustakaan universitas lainnya.<br />\n<br />\n[Deskripsi singkat jurnal]<br />\n<br />\nURL Publisher Manifest LOCKSS jurnal kami adalah: {$contextUrl}/gateway/lockss<br />\n<br />\nKami memahami bahwa Anda telah bergabung dengan LOCKSS. Jika kami perlu memberikan metadata tambahan untuk mendaftarkan jurnal kami di versi LOCKSS Anda, dengan senang hati kami akan memberikannya.<br />\n<br />\nTerimakasih,<br />\n{$principalContactSignature}','Email ini meminta penjaga arsip LOCKSS untuk mempertimbangkan memasukkan jurnal ini ke dalam arsip mereka. Email ini memberikan URL Publisher Manifest LOCKSS jurnal.'),
('LOCKSS_NEW_ARCHIVE','en_US','Archiving Request for {$contextName}','Dear [University Librarian]<br />\n<br />\n{$contextName} &amp;lt;{$contextUrl}&amp;gt;, is a journal for which a member of your faculty, [name of member] serves as a [title of position]. The journal is seeking to establish a LOCKSS (Lots of Copies Keep Stuff Safe) compliant archive with this and other university libraries.<br />\n<br />\n[Brief description of journal]<br />\n<br />\nThe LOCKSS Program &amp;lt;http://lockss.org/&amp;gt;, an international library/publisher initiative, is a working example of a distributed preservation and archiving repository, additional details are below. The software, which runs on an ordinary personal computer is free; the system is easily brought on-line; very little ongoing maintenance is required.<br />\n<br />\nTo assist in the archiving of our journal, we invite you to become a member of the LOCKSS community, to help collect and preserve titles produced by your faculty and by other scholars worldwide. To do so, please have someone on your staff visit the LOCKSS site for information on how this system operates. I look forward to hearing from you on the feasibility of providing this archiving support for this journal.<br />\n<br />\nThank you,<br />\n{$principalContactSignature}','This email encourages the recipient to participate in the LOCKSS initiative and include this journal in the archive. It provides information about the LOCKSS initiative and ways to become involved.'),
('LOCKSS_NEW_ARCHIVE','id_ID','Permohonan Pengarsipan untuk {$contextName}','Yang terhormat [University Librarian]<br />\n<br />\n{$contextName} &amp;lt;{$contextUrl}&amp;gt;, merupakan jurnal yang salah satu anggota fakultas Anda, [name of member], menjadi [title of position]. Jurnal ini hendak membuat arsip sesuai LOCKSS (Lots of Copies Keep Stuff Safe) di perpustakaan Anda dan perpustakaan universitas lainnya.<br />\n<br />\n[Deskripsi singkat jurnal]<br />\n<br />\nProgram LOCKSS &amp;lt;http://lockss.org/&amp;gt;, suatu gerakan perpustakaan/penerbit internasional, merupakan contoh nyata penyimpanan dan pengarsipan terdistribusi, detail tambahan dapat dilihat di bawah. Piranti lunak ini, yang berjalan di komputer biasa, merupakan piranti lunak yang gratis; sistemnya mudah di-online-kan; tidak membutuhkan banyak perawatan.<br />\n<br />\nUntuk membantu mengarsipkan jurnal kami, kami mengundang Anda untuk menjadi anggota komunitas LOCKSS, guna membantu mengumpulkan dan menyimpan judul-judul karya anggota fakultas Anda dan ilmuwan lainnya di seluruh dunia. Jika berkenan, silakan mengunjungi website LOCKSS untuk informasi mengenai bagaimana cara kerja sistem ini. Kami berharap Anda berkenan mendukung pengarsipan jurnal ini.<br />\n<br />\nTerimakasih,<br />\n{$principalContactSignature}','Email ini mendorong penerima untuk berpartisipasi di gerakan LOCKSS dan memasukkan jurnal ini dalam arsip. Email ini memberikan informasi tentang gerakan LOCKSS dan cara untuk bergabung.'),
('MANUAL_PAYMENT_NOTIFICATION','en_US','Manual Payment Notification','A manual payment needs to be processed for the journal {$contextName} and the user {$userFullName} (username &quot;{$userName}&quot;).<br />\n<br />\nThe item being paid for is &quot;{$itemName}&quot;.<br />\nThe cost is {$itemCost} ({$itemCurrencyCode}).<br />\n<br />\nThis email was generated by Open Journal Systems\' Manual Payment plugin.','This email template is used to notify a journal manager contact that a manual payment was requested.'),
('MANUAL_PAYMENT_NOTIFICATION','id_ID','Pemberitahuan Pembayaran Manual','Pembayaran manual harus diproses untuk jurnal {$contextName} dan pengguna {$userFullName} (username &quot;{$userName}&quot;).<br />\n<br />\nItem yang akan dibayar adalah &quot;{$itemName}&quot;.<br />\nBiayanya {$itemCost} ({$itemCurrencyCode}).<br />\n<br />\nSurat elektronik ini dibuat oleh plugin Pembayaran Manual OJS.','Email ini digunakan untuk memberitahukan kontak manajer jurnal bahwa pembayaran manual dibutuhkan.'),
('NOTIFICATION','en_US','New notification from {$siteTitle}','You have a new notification from {$siteTitle}:<br />\n<br />\n{$notificationContents}<br />\n<br />\nLink: {$url}<br />\n<br />\n{$principalContactSignature}','The email is sent to registered users that have selected to have this type of notification emailed to them.'),
('NOTIFICATION','id_ID','Notifikasi baru dari {$siteTitle}','Anda memperoleh satu notifikasi baru dari {$siteTitle}:<br />\n<br />\n{$notificationContents}<br />\n<br />\nTautan: {$url}<br />\n<br />\n{$principalContactSignature}','Email ini dikirimkan ke pengguna terdaftar yang memilih untuk memperoleh jenis notifikasi ini dikirimkan melalui email.'),
('NOTIFICATION_CENTER_DEFAULT','en_US','A message regarding {$contextName}','Please enter your message.','The default (blank) message used in the Notification Center Message Listbuilder.'),
('NOTIFICATION_CENTER_DEFAULT','id_ID','Pesan terkait {$contextName}','Silakan tuliskan pesan Anda.','Pesan default (kosong) yang digunakan di Pengelola Pesan Pusat Notifikasi.'),
('OPEN_ACCESS_NOTIFY','en_US','Issue Now Open Access','Readers:<br />\n<br />\n{$contextName} has just made available in an open access format the following issue. We invite you to review the Table of Contents here and then visit our web site ({$contextUrl}) to review articles and items of interest.<br />\n<br />\nThanks for the continuing interest in our work,<br />\n{$editorialContactSignature}','This email is sent to registered readers who have requested to receive a notification email when an issue becomes open access.'),
('OPEN_ACCESS_NOTIFY','id_ID','Terbitan Sudah Open Access','Readers:<br />\n<br />\n{$contextName} telah menjadikan terbitan berikut Open Access. Kami mengundang Anda untuk menelaah Daftar Isi berikut dan mengunjungi website kami ({$contextUrl}) untuk membaca artikel dan item yang Anda minati.<br />\n<br />\nTerimakasih atas perhatiannya,<br />\n{$editorialContactSignature}','Email ini dikirimkan ke pembaca terdaftar yang meminta untuk dikirimkan email pemberitahuan saat suatu terbitan menjadi Open Access.'),
('ORCID_COLLECT_AUTHOR_ID','en_US','Submission ORCID','Dear {$authorName},<br/>\n<br/>\nYou have been listed as an author on a manuscript submission to {$contextName}.<br/>\nTo confirm your authorship, please add your ORCID id to this submission by visiting the link provided below.<br/>\n<br/>\n<a href=\"{$authorOrcidUrl}\"><img id=\"orcid-id-logo\" src=\"https://orcid.org/sites/default/files/images/orcid_16x16.png\" width=\'16\' height=\'16\' alt=\"ORCID iD icon\" style=\"display: block; margin: 0 .5em 0 0; padding: 0; float: left;\"/>Register or connect your ORCID iD</a><br/>\n<br/>\n<br>\n<a href=\"{$orcidAboutUrl}\">More information about ORCID at {$contextName}</a><br/>\n<br/>\nIf you have any questions, please contact me.<br/>\n<br/>\n{$principalContactSignature}<br/>\n','This email template is used to collect the ORCID id\'s from authors.'),
('ORCID_COLLECT_AUTHOR_ID','id_ID','ORCID Naskah','Yang Kami Hormati {$authorName},<br/>\n<br/>\nAnda telah terdaftar sebagai penulis naskah{$contextName}.<br/>\nUntuk mengonfirmasi kepenulisan tersebut, tambahkanlah id ORCID Anda pada naskah tersebut dengan membuka tautan berikut ini.<br/>\n<br/>\n<a href=\"{$authorOrcidUrl}\"><img id=\"orcid-id-logo\" src=\"https://orcid.org/sites/default/files/images/orcid_16x16.png\" width=\'16\' height=\'16\' alt=\"ORCID iD icon\" style=\"display: block; margin: 0 .5em 0 0; padding: 0; float: left;\"/>Register atau hubungkan iD ORCID Anda</a><br/>\n<br/>\n<br>\n<a href=\"{$orcidAboutUrl}\">Informasi selengkapnya tentang ORCID pada {$contextName}</a><br/>\n<br/>\nBila ada pertanyaan, silakan hubungi kami.<br/>\n<br/>\n{$principalContactSignature}<br/>\n','Template surel ini digunakan untuk mengumpulkan id ORCID penulis.'),
('ORCID_REQUEST_AUTHOR_AUTHORIZATION','en_US','Requesting ORCID record access','Dear {$authorName},<br>\n<br>\nYou have been listed as an author on the manuscript submission \"{$submissionTitle}\" to {$contextName}.\n<br>\n<br>\nPlease allow us to add your ORCID id to this submission and also to add the submission to your ORCID profile on publication.<br>\nVisit the link to the official ORCID website, login with your profile and authorize the access by following the instructions.<br>\n<a href=\"{$authorOrcidUrl}\"><img id=\"orcid-id-logo\" src=\"https://orcid.org/sites/default/files/images/orcid_16x16.png\" width=\'16\' height=\'16\' alt=\"ORCID iD icon\" style=\"display: block; margin: 0 .5em 0 0; padding: 0; float: left;\"/>Register or Connect your ORCID iD</a><br/>\n<br>\n<br>\n<a href=\"{$orcidAboutUrl}\">More about ORCID at {$contextName}</a><br/>\n<br>\nIf you have any questions, please contact me.<br>\n<br>\n{$principalContactSignature}<br>\n','This email template is used to request ORCID record access from authors.'),
('ORCID_REQUEST_AUTHOR_AUTHORIZATION','id_ID','Meminta akses rekaman ORCID','Yang Kami Hormati {$authorName},<br>\n<br>\nAnda telah terdaftar sebagai penulis naskah \"{$submissionTitle}\" pada {$contextName}.\n<br>\n<br>\nIjinkanlah kami menambahkan id ORCID Anda pada naskah ini serta menambahkan naskah pada profil ORCID Anda pada terbitan.<br>\nBuka tautan web ORCID, login dan beri akses sesuai petunjuk berikut.<br>\n<a href=\"{$authorOrcidUrl}\"><img id=\"orcid-id-logo\" src=\"https://orcid.org/sites/default/files/images/orcid_16x16.png\" width=\'16\' height=\'16\' alt=\"ORCID iD icon\" style=\"display: block; margin: 0 .5em 0 0; padding: 0; float: left;\"/>Register atau hubungkan iD ORCID Anda</a><br/>\n<br>\n<br>\n<a href=\"{$orcidAboutUrl}\">nformasi selengkapnya tentang ORCID pada {$contextName}</a><br/>\n<br>\nBila ada pertanyaan, silakan hubungi kami.<br>\n<br>\n{$principalContactSignature}<br/>\n','Template surel ini digunakan untuk meminta akses rekaman ORCID penulis.'),
('PASSWORD_RESET','en_US','Password Reset','Your password has been successfully reset for use with the {$siteTitle} web site. Please retain this username and password, as it is necessary for all work with the journal.<br />\n<br />\nYour username: {$username}<br />\nPassword: {$password}<br />\n<br />\n{$principalContactSignature}','This email is sent to a registered user when they have successfully reset their password following the process described in the PASSWORD_RESET_CONFIRM email.'),
('PASSWORD_RESET','id_ID','Reset Sandi','Sandi akun Anda di website {$siteTitle} telah berhasil di-reset. Silakan simpan nama pengguna dan sandi ini karena akan dibutuhkan untuk semua kegiatan terkait jurnal di website ini.<br />\n<br />\nNama pengguna Anda: {$username}<br />\nSandi: {$password}<br />\n<br />\n{$principalContactSignature}','Email ini dikirimkan ke pengguna terdaftar saat proses reset password berhasil sesuai prosedur di email PASSWORD_RESET_CONFIRM.'),
('PASSWORD_RESET_CONFIRM','en_US','Password Reset Confirmation','We have received a request to reset your password for the {$siteTitle} web site.<br />\n<br />\nIf you did not make this request, please ignore this email and your password will not be changed. If you wish to reset your password, click on the below URL.<br />\n<br />\nReset my password: {$url}<br />\n<br />\n{$principalContactSignature}','This email is sent to a registered user when they indicate that they have forgotten their password or are unable to login. It provides a URL they can follow to reset their password.'),
('PASSWORD_RESET_CONFIRM','id_ID','Konfirmasi Reset Sandi','Kami menerima permintaan reset sandi untuk akun Anda di website {$siteTitle}.<br />\n<br />\nJika Anda tidak merasa mengajukan permintaan ini, abaikan pesan ini dan sandi Anda tidak akan diubah.  Jika Anda memang ingin melakukan reset sandi, klik tautan berikut ini.<br />\n<br />\nReset sandi saya: {$url}<br />\n<br />\n{$principalContactSignature}','Email ini dikirimkan ke pengguna terdaftar ketika lupa sandi atau tidak dapat login. Email ini memberikan URL untuk melakukan reset sandi.'),
('PAYPAL_INVESTIGATE_PAYMENT','en_US','Unusual PayPal Activity','Open Journal Systems has encountered unusual activity relating to PayPal payment support for the journal {$contextName}. This activity may need further investigation or manual intervention.<br />\n                       <br />\nThis email was generated by Open Journal Systems\' PayPal plugin.<br />\n<br />\nFull post information for the request:<br />\n{$postInfo}<br />\n<br />\nAdditional information (if supplied):<br />\n{$additionalInfo}<br />\n<br />\nServer vars:<br />\n{$serverVars}<br />\n','This email template is used to notify a journal\'s primary contact that suspicious activity or activity requiring manual intervention was encountered by the PayPal plugin.'),
('PAYPAL_INVESTIGATE_PAYMENT','id_ID','Kegiatan pembayaran paypal yang tidak biasa','Open Journal System telah menemukan kegiatan yang tidak biasa yang terkait dengan bantuan pembayaran paypal untuk jurnal {$contextName}. Kegiatan ini mungkin memerlukan investigasi lebih lanjut atau intervensi manual.<br />\n                       <br />\nSurel ini dibuat oleh plugin PayPal pada OJS.<br />\n<br />\nInformasi posting penuh untuk permohonan:<br />\n{$postInfo}<br />\n<br />\nInformasi tambahan (jika tersedia):<br />\n{$additionalInfo}<br />\n<br />\nServer vars:<br />\n{$serverVars}<br />\n','Email ini digunakan untuk memberitahukan narahubung utama jurnal bahwa plugin PayPal menemukan kegiatan mencurigakan atau kegiatan yang membutuhkan intervensi manual.'),
('PUBLISH_NOTIFY','en_US','New Issue Published','Readers:<br />\n<br />\n{$contextName} has just published its latest issue at {$contextUrl}. We invite you to review the Table of Contents here and then visit our web site to review articles and items of interest.<br />\n<br />\nThanks for the continuing interest in our work,<br />\n{$editorialContactSignature}','This email is sent to registered readers via the \"Notify Users\" link in the Editor\'s User Home. It notifies readers of a new issue and invites them to visit the journal at a supplied URL.'),
('PUBLISH_NOTIFY','id_ID','Terbitan Baru','Readers:<br />\n<br />\n{$contextName} baru saja menerbitkan terbitan terbarunya di {$contextUrl}. Kami mengundang Anda untuk membaca Daftar Isi dan selanjutnya mengunjungi website kami untuk membaca artikel yang Anda minati.<br />\n<br />\nTerimakasih atas perhatian Anda,<br />\n{$editorialContactSignature}','Email ini dikirimkan ke pembaca terdaftar melalui tautan \"Beritahu Pengguna\" di Beranda Pengguna Editor. Email ini memberitahu pembaca tentang terbitan baru dan mengundang pembaca untuk mengunjungi jurnal melalui URL yang diberikan.'),
('REVIEWER_REGISTER','en_US','Registration as Reviewer with {$contextName}','In light of your expertise, we have taken the liberty of registering your name in the reviewer database for {$contextName}. This does not entail any form of commitment on your part, but simply enables us to approach you with a submission to possibly review. On being invited to review, you will have an opportunity to see the title and abstract of the paper in question, and you\'ll always be in a position to accept or decline the invitation. You can also ask at any point to have your name removed from this reviewer list.<br />\n<br />\nWe are providing you with a username and password, which is used in all interactions with the journal through its website. You may wish, for example, to update your profile, including your reviewing interests.<br />\n<br />\nUsername: {$username}<br />\nPassword: {$password}<br />\n<br />\nThank you,<br />\n{$principalContactSignature}','This email is sent to a newly registered reviewer to welcome them to the system and provide them with a record of their username and password.'),
('REVIEWER_REGISTER','id_ID','Registrasi sebagai Reviewer di {$contextName}','Dengan mempertimbangkan keahlian Anda, kami memasukkan nama Anda dalam database reviewer di {$contextName}. Hal ini tidak bersifat mengikat, hanya sekedar memudahkan kami untuk mengundang Anda untuk melakukan review terhadap suatu naskah. Ketika memperoleh undangan untuk melakukan review suatu naskah, Anda dapat melihat judul dan abstrak naskah tersebut, dan Anda berhak menentukan apakah akan menerima atau menolak undangan tersebut. Anda juga dapat meminta dihapus dari daftar reviewer kapan saja Anda menghendaki.<br />\n<br />\nKami menyertakan nama pengguna dan sandi Anda, yang digunakan dalam semua interaksi dengan jurnal melalui website. Anda dapat melakukan update profil, termasuk minat review Anda.<br />\n<br />\nNama pengguna: {$username}<br />\nSandi: {$password}<br />\n<br />\nTerimakasih,<br />\n{$principalContactSignature}','Email ini dikirimkan ke reviewer baru untuk menyambut dan memberikan informasi nama pengguna dan sandi.'),
('REVIEW_ACK','en_US','Article Review Acknowledgement','{$reviewerName}:<br />\n<br />\nThank you for completing the review of the submission, &quot;{$submissionTitle},&quot; for {$contextName}. We appreciate your contribution to the quality of the work that we publish.','This email is sent by a Section Editor to confirm receipt of a completed review and thank the reviewer for their contributions.'),
('REVIEW_ACK','id_ID','Ucapan Terimakasih atas Review Artikel','{$reviewerName}:<br />\n<br />\nTerimakasih telah menyelesaikan review terhadap naskah, &quot;{$submissionTitle},&quot; untuk {$contextName}. Kami sangat menghargai kontribusi Anda terhadap kualitas karya yang kami publikasikan.','Email ini dikirimkan Editor Bagian untuk mengkonfirmasi penerimaan review dan mengucapkan terimakasih atas kontribusinya.'),
('REVIEW_CANCEL','en_US','Request for Review Cancelled','{$reviewerName}:<br />\n<br />\nWe have decided at this point to cancel our request for you to review the submission, &quot;{$submissionTitle},&quot; for {$contextName}. We apologize for any inconvenience this may cause you and hope that we will be able to call on you to assist with this journal\'s review process in the future.<br />\n<br />\nIf you have any questions, please contact me.','This email is sent by the Section Editor to a Reviewer who has a submission review in progress to notify them that the review has been cancelled.'),
('REVIEW_CANCEL','id_ID','Permohonan Review Dibatalkan','{$reviewerName}:<br />\n<br />\nKami memutuskan untuk membatalkan permohonan review kami kepada Anda untuk naskah, &quot;{$submissionTitle},&quot; di {$contextName}. Kami mohon maaf sebesar-besarnya untuk ketidaknyamanan ini dan kami harap di masa mendatang Anda dapat membantu proses review di jurnal ini.<br />\n<br />\nJika ada pertanyaan, silakan hubungi kami.','Email ini dikirimkan Editor Bagian kepada Reviewer yang sedang melakukan review untuk memberitahukan pembatalan review.'),
('REVIEW_CONFIRM','en_US','Able to Review','Editors:<br />\n<br />\nI am able and willing to review the submission, &quot;{$submissionTitle},&quot; for {$contextName}. Thank you for thinking of me, and I plan to have the review completed by its due date, {$reviewDueDate}, if not before.<br />\n<br />\n{$reviewerName}','This email is sent by a Reviewer to the Section Editor in response to a review request to notify the Section Editor that the review request has been accepted and will be completed by the specified date.'),
('REVIEW_CONFIRM','id_ID','Dapat Melakukan Review','Editor:<br />\n<br />\nSaya dapat dan bersedia melakukan review terhadap naskah, &quot;{$submissionTitle},&quot; untuk {$contextName}. Terimakasih telah mempercayakan kepada saya, dan saya berencana untuk menyelesaikan review ini sesuai tenggat, {$reviewDueDate}, atau sebelumnya.<br />\n<br />\n{$reviewerName}','Email ini dikirimkan Reviewer kepada Editor Bagian sebagai respon terhadap permohonan review untuk memberitahu Editor Bagian bahwa permohonan review diterima dan akan diselesaikan pada tanggal yang ditetapkan.'),
('REVIEW_DECLINE','en_US','Unable to Review','Editors:<br />\n<br />\nI am afraid that at this time I am unable to review the submission, &quot;{$submissionTitle},&quot; for {$contextName}. Thank you for thinking of me, and another time feel free to call on me.<br />\n<br />\n{$reviewerName}','This email is sent by a Reviewer to the Section Editor in response to a review request to notify the Section Editor that the review request has been declined.'),
('REVIEW_DECLINE','id_ID','Tidak Dapat Melakukan Review','Editor:<br />\n<br />\nMohon maaf saat ini saya tidak dapat melakukan review terhadap naskah, &quot;{$submissionTitle},&quot; untuk {$contextName}. Terimakasih telah mempercayakann kepada saya, dan lain waktu silakan menghubungi saya lagi.<br />\n<br />\n{$reviewerName}','Email ini dikirimkan Reviewer kepada Editor Bagian sebagai respon terhadap permohonan review untuk memberitahu Editor Bagian bahwa permohonan review ditolak.'),
('REVIEW_REINSTATE','en_US','Request for Review Reinstated','{$reviewerName}:<br />\n<br />\nWe would like to reinstate our request for you to review the submission, &quot;{$submissionTitle},&quot; for {$contextName}. We hope that you will be able to assist with this journal\'s review process.<br />\n<br />\nIf you have any questions, please contact me.','This email is sent by the Section Editor to a Reviewer who has a submission review in progress to notify them that a cancelled review has been reinstated.'),
('REVIEW_REINSTATE','id_ID','Meminta Pemulihan Review','{$reviewerName}:<br />\n<br />\nKami ingin memulihkan permintaan kami kepada Anda untuk mereview naskah, &quot;{$submissionTitle},&quot; untuk {$contextName}. Kami berharap Anda dapat membantu proses review jurnal kami.<br />\n<br />\nJika ada pertanyaan, silakan hubungi saya.','Email ini dikirim oleh Editor Bagian kepada Mitra Bestari yang sedang mereview naskah untuk memberi tahu bahwa ulasan mereka yang dibatalkan telah dipulihkan.'),
('REVIEW_REMIND','en_US','Submission Review Reminder','{$reviewerName}:<br />\n<br />\nJust a gentle reminder of our request for your review of the submission, &quot;{$submissionTitle},&quot; for {$contextName}. We were hoping to have this review by {$reviewDueDate}, and would be pleased to receive it as soon as you are able to prepare it.<br />\n<br />\nIf you do not have your username and password for the journal\'s web site, you can use this link to reset your password (which will then be emailed to you along with your username). {$passwordResetUrl}<br />\n<br />\nSubmission URL: {$submissionReviewUrl}<br />\n<br />\nPlease confirm your ability to complete this vital contribution to the work of the journal. I look forward to hearing from you.<br />\n<br />\n{$editorialContactSignature}','This email is sent by a Section Editor to remind a reviewer that their review is due.'),
('REVIEW_REMIND','id_ID','Pengingat Review Naskah','{$reviewerName}:<br />\n<br />\nSekedar mengingatkan tentang permohonan kami untuk melakukan review terhadap naskah, &quot;{$submissionTitle},&quot; untuk {$contextName}. Kami mengharapkan telah menerima review ini pada {$reviewDueDate}, dan akan sangat berbahagia untuk dapat menerimanya segera setelah Anda menyelesaikannya.<br />\n<br />\nJika Anda tidak memiliki nama pengguna dan sandi untuk website jurnal ini, Anda dapat menggunakan tautan berikut untuk mereset sandi Anda (yang selanjutnya akan diemailkan kepada Anda bersama nama pengguna Anda). {$passwordResetUrl}<br />\n<br />\nURL Naskah: {$submissionReviewUrl}<br />\n<br />\nMohon konfirmasi kesanggupan Anda untuk menyelesaikan kontribusi penting ini.  Kami menunggu balasan Anda.<br />\n<br />\n{$editorialContactSignature}','Email ini dikirimkan Editor Bagian untuk mengingatkan reviewer bahwa review telah mencapai tenggat.'),
('REVIEW_REMIND_AUTO','en_US','Automated Submission Review Reminder','{$reviewerName}:<br />\n<br />\nJust a gentle reminder of our request for your review of the submission, &quot;{$submissionTitle},&quot; for {$contextName}. We were hoping to have this review by {$reviewDueDate}, and this email has been automatically generated and sent with the passing of that date. We would still be pleased to receive it as soon as you are able to prepare it.<br />\n<br />\nIf you do not have your username and password for the journal\'s web site, you can use this link to reset your password (which will then be emailed to you along with your username). {$passwordResetUrl}<br />\n<br />\nSubmission URL: {$submissionReviewUrl}<br />\n<br />\nPlease confirm your ability to complete this vital contribution to the work of the journal. I look forward to hearing from you.<br />\n<br />\n{$editorialContactSignature}','This email is automatically sent when a reviewer\'s due date elapses (see Review Options under Settings > Workflow > Review) and one-click reviewer access is disabled. Scheduled tasks must be enabled and configured (see the site configuration file).'),
('REVIEW_REMIND_AUTO','id_ID','Pengingat Otomatis Review Naskah','{$reviewerName}:<br />\n<br />\nSekedar mengingatkan tentang permohonan kami untuk melakukan review terhadap naskah, &quot;{$submissionTitle},&quot; untuk {$contextName}. Kami mengharapkan telah menerima review ini pada {$reviewDueDate}, dan email ini dikirim secara otomatis seiring terlewatinya tanggal tersebut. Kami masih tetap menanti review tersebut segera setelah Anda dapat menyelesaikannya.<br />\n<br />\nJika Anda tidak memiliki nama pengguna dan sandi untuk website jurnal ini, Anda dapat menggunakan tautan berikut untuk mereset sandi Anda (yang selanjutnya akan diemailkan kepada Anda bersama nama pengguna Anda). {$passwordResetUrl}<br />\n<br />\nURL Naskah: {$submissionReviewUrl}<br />\n<br />\nMohon konfirmasi kesanggupan Anda untuk menyelesaikan kontribusi penting ini.  Kami menunggu balasan Anda.<br />\n<br />\n{$editorialContactSignature}','Email ini dikirimkan otomatis saat tenggat waktu review terlewati (lihat Opsi Review di menu Pengaturan > Alur Kerja > Review) and one-click reviewer access is disabled. Scheduled tasks must be enabled and configured (see the site configuration file).'),
('REVIEW_REMIND_AUTO_ONECLICK','en_US','Automated Submission Review Reminder','{$reviewerName}:<br />\n<br />\nJust a gentle reminder of our request for your review of the submission, &quot;{$submissionTitle},&quot; for {$contextName}. We were hoping to have this review by {$reviewDueDate}, and this email has been automatically generated and sent with the passing of that date. We would still be pleased to receive it as soon as you are able to prepare it.<br />\n<br />\nSubmission URL: {$submissionReviewUrl}<br />\n<br />\nPlease confirm your ability to complete this vital contribution to the work of the journal. I look forward to hearing from you.<br />\n<br />\n{$editorialContactSignature}','This email is automatically sent when a reviewer\'s due date elapses (see Review Options under Settings > Workflow > Review) and one-click reviewer access is enabled. Scheduled tasks must be enabled and configured (see the site configuration file).'),
('REVIEW_REMIND_AUTO_ONECLICK','id_ID','Pengingat Review Naskah Otomatis','{$reviewerName}:<br />\n<br />\nSekedar mengingatkan tentang permohonan kami untuk melakukan review terhadap naskah, &quot;{$submissionTitle},&quot; untuk {$contextName}. We were hoping to have this review by {$reviewDueDate}, dan email ini dikirim secara otomatis seiring terlewatinya tanggal tersebut. We would still be pleased to receive it as soon as you are able to prepare it.<br />\n<br />\nURL Naskah: {$submissionReviewUrl}<br />\n<br />\nMohon konfirmasi kesanggupan Anda untuk menyelesaikan kontribusi penting ini.  Kami menunggu balasan Anda.<br />\n<br />\n{$editorialContactSignature}','Email ini dikirimkan otomatis saat tenggat waktu review terlewati (lihat Opsi Review di menu Pengaturan > Alur Kerja > Review) dan akses one-click reviewer diaktifkan. Tugas terjadwal harus diaktifkan dan diatur (lihat file konfigurasi website).'),
('REVIEW_REMIND_ONECLICK','en_US','Submission Review Reminder','{$reviewerName}:<br />\n<br />\nJust a gentle reminder of our request for your review of the submission, &quot;{$submissionTitle},&quot; for {$contextName}. We were hoping to have this review by {$reviewDueDate}, and would be pleased to receive it as soon as you are able to prepare it.<br />\n<br />\nSubmission URL: {$submissionReviewUrl}<br />\n<br />\nPlease confirm your ability to complete this vital contribution to the work of the journal. I look forward to hearing from you.<br />\n<br />\n{$editorialContactSignature}','This email is sent by a Section Editor to remind a reviewer that their review is due.'),
('REVIEW_REMIND_ONECLICK','id_ID','Pengingat Review Naskah','{$reviewerName}:<br />\n<br />\nSekedar mengingatkan tentang permohonan kami untuk melakukan review terhadap naskah, &quot;{$submissionTitle},&quot; untuk {$contextName}. Kami mengharapkan telah menerima review ini pada {$reviewDueDate}, dan akan sangat berbahagia untuk dapat menerimanya segera setelah Anda menyelesaikannya.<br />\n<br />\nURL Naskah: {$submissionReviewUrl}<br />\n<br />\nMohon konfirmasi kesanggupan Anda untuk menyelesaikan kontribusi penting ini.  Kami menunggu balasan Anda.<br />\n<br />\n{$editorialContactSignature}','Email ini dikirimkan Editor Bagian untuk mengingatkan reviewer bahwa review telah mencapai tenggat.'),
('REVIEW_REQUEST','en_US','Article Review Request','{$reviewerName}:<br />\n<br />\nI believe that you would serve as an excellent reviewer of the manuscript, &quot;{$submissionTitle},&quot; which has been submitted to {$contextName}. The submission\'s abstract is inserted below, and I hope that you will consider undertaking this important task for us.<br />\n<br />\nPlease log into the journal web site by {$responseDueDate} to indicate whether you will undertake the review or not, as well as to access the submission and to record your review and recommendation. The web site is {$contextUrl}<br />\n<br />\nThe review itself is due {$reviewDueDate}.<br />\n<br />\nIf you do not have your username and password for the journal\'s web site, you can use this link to reset your password (which will then be emailed to you along with your username). {$passwordResetUrl}<br />\n<br />\nSubmission URL: {$submissionReviewUrl}<br />\n<br />\nThank you for considering this request.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n&quot;{$submissionTitle}&quot;<br />\n<br />\n{$submissionAbstract}','This email from the Section Editor to a Reviewer requests that the reviewer accept or decline the task of reviewing a submission. It provides information about the submission such as the title and abstract, a review due date, and how to access the submission itself. This message is used when the Standard Review Process is selected in Management > Settings > Workflow > Review. (Otherwise see REVIEW_REQUEST_ATTACHED.)'),
('REVIEW_REQUEST','id_ID','Permohonan Review Artikel','{$reviewerName}:<br />\n<br />\nKami memandang bahwa Anda merupakan reviewer yang tepat untuk naskah, &quot;{$submissionTitle},&quot; yang diserahkan ke {$contextName}. Abstrak naskah tersebut disertakan di bawah ini, dan kami berharap Anda berkenan melakukannya.<br />\n<br />\nSilakan login ke website jurnal sebelum {$responseDueDate} untuk memberitahukan apakah Anda bersedia melakukan review atau tidak, juga untuk mengakses naskah dan menyerahkan review beserta rekomendasi Anda. Website jurnal adalah {$contextUrl}<br />\n<br />\nTenggat review ini sendiri adalah {$reviewDueDate}.<br />\n<br />\nJika Anda tidak memiliki nama pengguna dan sandi untuk website jurnal ini, Anda dapat menggunakan tautan berikut untuk mereset sandi Anda (yang selanjutnya akan diemailkan kepada Anda bersama nama pengguna Anda). {$passwordResetUrl}<br />\n<br />\nURL Naskah: {$submissionReviewUrl}<br />\n<br />\nTerimakasih atas perhatiannya.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n&quot;{$submissionTitle}&quot;<br />\n<br />\n{$submissionAbstract}','Email ini dari Editor Bagian kepada Reviewer untuk meminta reviewer memberitahukan apakah menerima atau menolak permohonan review. Email ini memberikan informasi tentang naskah meliputi judul dan abstrak, tenggat review, dan cara mengakses naskah. Pesan ini digunakan saat Proses Review Standar dipilih di Manajemen > Pengaturan > Alur Kerja > Review. (Selain itu lihat di REVIEW_REQUEST_ATTACHED.)'),
('REVIEW_REQUEST_ATTACHED','en_US','Article Review Request','{$reviewerName}:<br />\n<br />\nI believe that you would serve as an excellent reviewer of the manuscript, &quot;{$submissionTitle},&quot; and I am asking that you consider undertaking this important task for us. The Review Guidelines for this journal are appended below, and the submission is attached to this email. Your review of the submission, along with your recommendation, should be emailed to me by {$reviewDueDate}.<br />\n<br />\nPlease indicate in a return email by {$responseDueDate} whether you are able and willing to do the review.<br />\n<br />\nThank you for considering this request.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n<br />\nReview Guidelines<br />\n<br />\n{$reviewGuidelines}<br />\n','This email is sent by the Section Editor to a Reviewer to request that they accept or decline the task of reviewing a submission. It includes the submission as an attachment. This message is used when the Email-Attachment Review Process is selected in Management > Settings > Workflow > Review. (Otherwise see REVIEW_REQUEST.)'),
('REVIEW_REQUEST_ATTACHED','id_ID','Permohonan Review Artikel','{$reviewerName}:<br />\n<br />\nKami memandang bahwa Anda merupakan reviewer yang tepat untuk naskah, &quot;{$submissionTitle},&quot; dan kami mengharapkan Anda berkenan melakukan review. Panduan Review untuk jurnal ini disertakan di bawah, dan naskah telah dilampirkan bersama email ini. Review beserta rekomendasi Anda, kami harap telah diemailkan sebelum tenggat review {$reviewDueDate}.<br />\n<br />\nMohon sampaikan dalam email balasan sebelum {$responseDueDate} tentang kesediaan Anda untuk melakukan review.<br />\n<br />\nTerimakasih atas perhatiannya.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n<br />\nPanduan Review<br />\n<br />\n{$reviewGuidelines}<br />\n','Email ini dari Editor Bagian kepada Reviewer untuk meminta reviewer memberitahukan apakah menerima atau menolak permohonan review. Email disertai naskah terlampir bersama email. Pesan ini digunakan saat Proses Review Lampiran Email dipilih di Manajemen > Pengaturan > Alur Kerja > Review. (Selain itu lihat REVIEW_REQUEST.)'),
('REVIEW_REQUEST_ATTACHED_SUBSEQUENT','en_US','Article Review Request','{$reviewerName}:<br />\n<br />\nThis regards the manuscript &quot;{$submissionTitle},&quot; which is under consideration by {$contextName}.<br />\n<br />\nFollowing the review of the previous version of the manuscript, the authors have now submitted a revised version of their paper. We would appreciate it if you could help evaluate it.<br />\n<br />\nThe Review Guidelines for this journal are appended below, and the submission is attached to this email. Your review of the submission, along with your recommendation, should be emailed to me by {$reviewDueDate}.<br />\n<br />\nPlease indicate in a return email by {$responseDueDate} whether you are able and willing to do the review.<br />\n<br />\nThank you for considering this request.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n<br />\nReview Guidelines<br />\n<br />\n{$reviewGuidelines}<br />\n','This email is sent by the Section Editor to a Reviewer to request that they accept or decline the task of reviewing a submission for a second or greater round of review. It includes the submission as an attachment. This message is used when the Email-Attachment Review Process is selected in Management > Settings > Workflow > Review. (Otherwise see REVIEW_REQUEST_SUBSEQUENT.)'),
('REVIEW_REQUEST_ATTACHED_SUBSEQUENT','id_ID','Permohonan Review Artikel','{$reviewerName}:<br />\n<br />\nEmail ini terkait naskah &quot;{$submissionTitle},&quot; yang sedang dalam pertimbangan di {$contextName}.<br />\n<br />\nSetelah review untuk versi naskah sebelumnya, penulis saat ini telah menyerahkan versi revisi naskahnya.  Kami berharap Anda dapat membantu mengevaluasinya.<br />\n<br />\nPanduan Review untuk jurnal ini disertakan di bawah, dan naskah dilampirkan bersama email ini. Review dan rekomendasi Anda, mohon dapat diemailkan ke kami pada {$reviewDueDate}.<br />\n<br />\nMohon sampaikan di email balasan sebelum {$responseDueDate} tentang kesediaan Anda untuk melakukan review.<br />\n<br />\nTerimakasih atas perhatiannya.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n<br />\nPanduan Review<br />\n<br />\n{$reviewGuidelines}<br />\n','Email ini dari Editor Bagian kepada Reviewer untuk meminta reviewer memberitahukan apakah menerima atau menolak permohonan review untuk ronde kedua atau berikutnya.  Email disertai naskah terlampir bersama email. Pesan ini digunakan saat Proses Review Lampiran Email dipilih di Manajemen > Pengaturan > Alur Kerja > Review. (Selain itu lihat REVIEW_REQUEST_SUBSEQUENT.)'),
('REVIEW_REQUEST_ONECLICK','en_US','Article Review Request','{$reviewerName}:<br />\n<br />\nI believe that you would serve as an excellent reviewer of the manuscript, &quot;{$submissionTitle},&quot; which has been submitted to {$contextName}. The submission\'s abstract is inserted below, and I hope that you will consider undertaking this important task for us.<br />\n<br />\nPlease log into the journal web site by {$responseDueDate} to indicate whether you will undertake the review or not, as well as to access the submission and to record your review and recommendation.<br />\n<br />\nThe review itself is due {$reviewDueDate}.<br />\n<br />\nSubmission URL: {$submissionReviewUrl}<br />\n<br />\nThank you for considering this request.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n&quot;{$submissionTitle}&quot;<br />\n<br />\n{$submissionAbstract}','This email from the Section Editor to a Reviewer requests that the reviewer accept or decline the task of reviewing a submission. It provides information about the submission such as the title and abstract, a review due date, and how to access the submission itself. This message is used when the Standard Review Process is selected in Management > Settings > Workflow > Review, and one-click reviewer access is enabled.'),
('REVIEW_REQUEST_ONECLICK','id_ID','Permohonan Review Artikel','{$reviewerName}:<br />\n<br />\nKami memandang bahwa Anda merupakan reviewer yang tepat untuk naskah, &quot;{$submissionTitle},&quot; yang diserahkan ke {$contextName}. Abstrak naskah tersebut disertakan di bawah ini, dan kami berharap Anda berkenan melakukannya.<br />\n<br />\nSilakan login ke website jurnal sebelum {$responseDueDate} untuk memberitahukan apakah Anda bersedia melakukan review atau tidak, juga untuk mengakses naskah dan menyerahkan review beserta rekomendasi Anda. Website jurnal adalah {$contextUrl}<br />\n<br />\nTenggat review ini sendiri adalah {$reviewDueDate}.<br />\n<br />\nURL Naskah: {$submissionReviewUrl}<br />\n<br />\nTerimakasih atas perhatiannya.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n&quot;{$submissionTitle}&quot;<br />\n<br />\n{$submissionAbstract}','Email ini dari Editor Bagian kepada Reviewer  untuk meminta reviewer memberitahukan apakah menerima atau menolak permohonan review. Email ini memberikan informasi tentang naskah meliputi judul dan abstrak, tenggat review, dan cara mengakses naskah. Pesan ini digunakan saat Proses Review Standar dipilih di Manajemen > Pengaturan > Alur Kerja > Review, dan akses one-click reviewer diaktifkan.'),
('REVIEW_REQUEST_ONECLICK_SUBSEQUENT','en_US','Article Review Request','{$reviewerName}:<br />\n<br />\nThis regards the manuscript &quot;{$submissionTitle},&quot; which is under consideration by {$contextName}.<br />\n<br />\nFollowing the review of the previous version of the manuscript, the authors have now submitted a revised version of their paper. We would appreciate it if you could help evaluate it.<br />\n<br />\nPlease log into the journal web site by {$responseDueDate} to indicate whether you will undertake the review or not, as well as to access the submission and to record your review and recommendation.<br />\n<br />\nThe review itself is due {$reviewDueDate}.<br />\n<br />\nSubmission URL: {$submissionReviewUrl}<br />\n<br />\nThank you for considering this request.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n&quot;{$submissionTitle}&quot;<br />\n<br />\n{$submissionAbstract}','This email from the Section Editor to a Reviewer requests that the reviewer accept or decline the task of reviewing a submission for a second or greater round of review. It provides information about the submission such as the title and abstract, a review due date, and how to access the submission itself. This message is used when the Standard Review Process is selected in Management > Settings > Workflow > Review, and one-click reviewer access is enabled.'),
('REVIEW_REQUEST_ONECLICK_SUBSEQUENT','id_ID','Permohonan Review Artikel','{$reviewerName}:<br />\n<br />\nEmail ini terkait naskah &quot;{$submissionTitle},&quot; yang sedang dalam pertimbangan di {$contextName}.<br />\n<br />\nSetelah review untuk versi naskah sebelumnya, penulis saat ini telah menyerahkan versi revisi naskahnya.  Kami berharap Anda dapat membantu mengevaluasinya.<br />\n<br />\nSilakan login ke website jurnal sebelum {$responseDueDate} untuk memberitahukan apakah Anda bersedia melakukan review atau tidak, juga untuk mengakses naskah dan menyerahkan review beserta rekomendasi Anda.<br />\n<br />\nTenggat review ini sendiri adalah {$reviewDueDate}.<br />\n<br />\nURL Naskah: {$submissionReviewUrl}<br />\n<br />\nTerimakasih atas perhatiannya.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n&quot;{$submissionTitle}&quot;<br />\n<br />\n{$submissionAbstract}','Email ini dari Editor Bagian kepada Reviewer untuk meminta reviewer memberitahukan apakah menerima atau menolak permohonan review untuk ronde kedua atau berikutnya. Email ini memberikan informasi tentang naskah meliputi judul dan abstrak, tenggat review, dan cara mengakses naskah. Pesan ini digunakan saat Proses Review Standar dipilih di Manajemen > Pengaturan > Alur Kerja > Review, dan akses one-click reviewer diaktifkan.'),
('REVIEW_REQUEST_REMIND_AUTO','en_US','Article Review Request Reminder','{$reviewerName}:<br />\nJust a gentle reminder of our request for your review of the submission, &quot;{$submissionTitle},&quot; for {$contextName}. We were hoping to have your response by {$responseDueDate}, and this email has been automatically generated and sent with the passing of that date.\n<br />\nI believe that you would serve as an excellent reviewer of the manuscript. The submission\'s abstract is inserted below, and I hope that you will consider undertaking this important task for us.<br />\n<br />\nPlease log into the journal web site to indicate whether you will undertake the review or not, as well as to access the submission and to record your review and recommendation. The web site is {$contextUrl}<br />\n<br />\nThe review itself is due {$reviewDueDate}.<br />\n<br />\nIf you do not have your username and password for the journal\'s web site, you can use this link to reset your password (which will then be emailed to you along with your username). {$passwordResetUrl}<br />\n<br />\nSubmission URL: {$submissionReviewUrl}<br />\n<br />\nThank you for considering this request.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n&quot;{$submissionTitle}&quot;<br />\n<br />\n{$submissionAbstract}','This email is automatically sent when a reviewer\'s confirmation due date elapses (see Review Options under Settings > Workflow > Review) and one-click reviewer access is disabled. Scheduled tasks must be enabled and configured (see the site configuration file).'),
('REVIEW_REQUEST_REMIND_AUTO','id_ID','Pengingat Permintaan Review Artikel','{$reviewerName}:<br />\nSekedar mengingatkan tentang permohonan kami untuk melakukan review terhadap naskah, &quot;{$submissionTitle},&quot; untuk {$contextName}. Kami berharap telah menerima respon Anda pada {$responseDueDate}, dan email ini dikirim secara otomatis seiring terlewatinya tanggal tersebut.\n<br />\nKami memandang bahwa Anda merupakan reviewer yang tepat untuk naskah tersebut. Abstrak naskah tersebut disertakan di bawah ini, dan kami berharap Anda berkenan melakukannya.<br />\n<br />\nSilakan login ke website jurnal untuk memberitahukan apakah Anda bersedia melakukan review atau tidak, juga untuk mengakses naskah dan menyerahkan review beserta rekomendasi Anda. Website jurnal adalah {$contextUrl}<br />\n<br />\nTenggat review ini sendiri adalah {$reviewDueDate}.<br />\n<br />\nJika Anda tidak memiliki nama pengguna dan sandi untuk website jurnal ini, Anda dapat menggunakan tautan berikut untuk mereset sandi Anda (yang selanjutnya akan diemailkan kepada Anda bersama nama pengguna Anda). {$passwordResetUrl}<br />\n<br />\nURL Naskah: {$submissionReviewUrl}<br />\n<br />\nTerimakasih atas perhatiannya.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n&quot;{$submissionTitle}&quot;<br />\n<br />\n{$submissionAbstract}','Email ini dikirim otomatis saat tenggat konfirmasi terlewati (lihat Opsi Review di menu Pengaturan > Alur Kerja > Review) dan akses one-click reviewer dinonaktifkan. Scheduled tasks must be enabled and configured (see the site configuration file).'),
('REVIEW_REQUEST_REMIND_AUTO_ONECLICK','en_US','Article Review Request','{$reviewerName}:<br />\nJust a gentle reminder of our request for your review of the submission, &quot;{$submissionTitle},&quot; for {$contextName}. We were hoping to have your response by {$responseDueDate}, and this email has been automatically generated and sent with the passing of that date.\n<br />\nI believe that you would serve as an excellent reviewer of the manuscript. The submission\'s abstract is inserted below, and I hope that you will consider undertaking this important task for us.<br />\n<br />\nPlease log into the journal web site to indicate whether you will undertake the review or not, as well as to access the submission and to record your review and recommendation.<br />\n<br />\nThe review itself is due {$reviewDueDate}.<br />\n<br />\nSubmission URL: {$submissionReviewUrl}<br />\n<br />\nThank you for considering this request.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n&quot;{$submissionTitle}&quot;<br />\n<br />\n{$submissionAbstract}','This email is automatically sent when a reviewer\'s confirmation due date elapses (see Review Options under Settings > Workflow > Review) and one-click reviewer access is enabled. Scheduled tasks must be enabled and configured (see the site configuration file).'),
('REVIEW_REQUEST_REMIND_AUTO_ONECLICK','id_ID','Permohonan Review Artikel','{$reviewerName}:<br />\nSekedar mengingatkan tentang permohonan kami untuk melakukan review terhadap naskah, &quot;{$submissionTitle},&quot; untuk {$contextName}. Kami berharap telah menerima respon Anda pada {$responseDueDate}, dan email ini dikirim secara otomatis seiring terlewatinya tanggal tersebut.\n<br />\nKami memandang bahwa Anda merupakan reviewer yang tepat untuk naskah tersebut. Abstrak naskah tersebut disertakan di bawah ini, dan kami berharap Anda berkenan melakukannya.<br />\n<br />\nSilakan login ke website jurnal untuk memberitahukan apakah Anda bersedia melakukan review atau tidak, juga untuk mengakses naskah dan menyerahkan review beserta rekomendasi Anda. Website jurnal adalah {$contextUrl}<br />\n<br />\nTenggat review ini sendiri adalah {$reviewDueDate}.<br />\n<br />\nURL Naskah: {$submissionReviewUrl}<br />\n<br />\nTerimakasih atas perhatiannya.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n&quot;{$submissionTitle}&quot;<br />\n<br />\n{$submissionAbstract}','Email ini dikirim otomatis saat tenggat konfirmasi reviewer terlewati (lihat Opsi Review di menu Pengaturan > Alur Kerja > Review) dan akses one-click reviewer diaktifkan. Tugas Terjadwal harus diaktifkan dan diatur (lihat file konfigurasi website).'),
('REVIEW_REQUEST_SUBSEQUENT','en_US','Article Review Request','{$reviewerName}:<br />\n<br />\nThis regards the manuscript &quot;{$submissionTitle},&quot; which is under consideration by {$contextName}.<br />\n<br />\nFollowing the review of the previous version of the manuscript, the authors have now submitted a revised version of their paper. We would appreciate it if you could help evaluate it.<br />\n<br />\nPlease log into the journal web site by {$responseDueDate} to indicate whether you will undertake the review or not, as well as to access the submission and to record your review and recommendation. The web site is {$contextUrl}<br />\n<br />\nThe review itself is due {$reviewDueDate}.<br />\n<br />\nIf you do not have your username and password for the journal\'s web site, you can use this link to reset your password (which will then be emailed to you along with your username). {$passwordResetUrl}<br />\n<br />\nSubmission URL: {$submissionReviewUrl}<br />\n<br />\nThank you for considering this request.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n&quot;{$submissionTitle}&quot;<br />\n<br />\n{$submissionAbstract}','This email from the Section Editor to a Reviewer requests that the reviewer accept or decline the task of reviewing a submission for a second or greater round of review. It provides information about the submission such as the title and abstract, a review due date, and how to access the submission itself. This message is used when the Standard Review Process is selected in Management > Settings > Workflow > Review. (Otherwise see REVIEW_REQUEST_ATTACHED_SUBSEQUENT.)'),
('REVIEW_REQUEST_SUBSEQUENT','id_ID','Permohonan Review Artikel','{$reviewerName}:<br />\n<br />\nEmail ini terkait naskah &quot;{$submissionTitle},&quot; yang sedang dalam pertimbangan di {$contextName}.<br />\n<br />\nSetelah review untuk versi naskah sebelumnya, penulis saat ini telah menyerahkan versi revisi naskahnya.  Kami berharap Anda dapat membantu mengevaluasinya.<br />\n<br />\nSilakan login ke website jurnal sebelum {$responseDueDate} untuk memberitahukan apakah Anda bersedia melakukan review atau tidak, juga untuk mengakses naskah dan menyerahkan review beserta rekomendasi Anda. Website jurnal adalah {$contextUrl}<br />\n<br />\nTenggat review ini sendiri adalah {$reviewDueDate}.<br />\n<br />\nJika Anda tidak memiliki nama pengguna dan sandi untuk website jurnal ini, Anda dapat menggunakan tautan berikut untuk mereset sandi Anda (yang selanjutnya akan diemailkan kepada Anda bersama nama pengguna Anda). {$passwordResetUrl}<br />\n<br />\nURL Naskah: {$submissionReviewUrl}<br />\n<br />\nTerimakasih atas perhatiannya.<br />\n<br />\n{$editorialContactSignature}<br />\n<br />\n&quot;{$submissionTitle}&quot;<br />\n<br />\n{$submissionAbstract}','Email ini dari Editor Bagian kepada Reviewer untuk meminta reviewer memberitahukan apakah menerima atau menolak permohonan review untuk ronde kedua atau berikutnya. Email ini memberikan informasi tentang naskah meliputi judul dan abstrak, tenggat review, dan cara mengakses naskah. Pesan ini digunakan saat Proses Review Standar dipilih di Manajemen > Pengaturan > Alur Kerja > Review. (Selain itu lihat REVIEW_REQUEST_ATTACHED_SUBSEQUENT.)'),
('REVISED_VERSION_NOTIFY','en_US','Revised Version Uploaded','Editors:<br />\n<br />\nA revised version of &quot;{$submissionTitle}&quot; has been uploaded by the author {$authorName}.<br />\n<br />\nSubmission URL: {$submissionUrl}<br />\n<br />\n{$editorialContactSignature}','This email is automatically sent to the assigned editor when author uploads a revised version of an article.'),
('REVISED_VERSION_NOTIFY','id_ID','Versi Revisi telah Diunggah','Editor:<br />\n<br />\nVersi revisi dari &quot;{$submissionTitle}&quot; telah diunggah oleh penulis {$authorName}.<br />\n<br />\nURL naskah: {$submissionUrl}<br />\n<br />\n{$editorialContactSignature}','Email ini dikirim secara otomatis ke editor yang ditugaskan saat penulis mengunggah naskah versi revisi.'),
('STATISTICS_REPORT_NOTIFICATION','en_US','Editorial activity for {$month}, {$year}','\n{$name}, <br />\n<br />\nYour journal health report for {$month}, {$year} is now available. Your key stats for this month are below.<br />\n<ul>\n	<li>New submissions this month: {$newSubmissions}</li>\n	<li>Declined submissions this month: {$declinedSubmissions}</li>\n	<li>Accepted submissions this month: {$acceptedSubmissions}</li>\n	<li>Total submissions in the system: {$totalSubmissions}</li>\n</ul>\nLogin to the journal to view more detailed <a href=\"{$editorialStatsLink}\">editorial trends</a> and <a href=\"{$publicationStatsLink}\">published article stats</a>. A full copy of this month\'s editorial trends is attached.<br />\n<br />\nSincerely,<br />\n{$principalContactSignature}','This email is automatically sent monthly to editors and journal managers to provide them a system health overview.'),
('STATISTICS_REPORT_NOTIFICATION','id_ID','Kagiatan redaksi selama {$month}, {$year}','\n{$name}, <br />\n<br />\nLaporan kondisi jurnal Anda untuk {$month}, {$year} sudah tersedia. Statistik utama Anda bulan ini tersaji sebagai berikut.<br />\n<ul>\n	<li>Naskah baru yang masuk bulan ini: {$newSubmissions}</li>\n	<li>Naskah ditolak bulan ini: {$declinedSubmissions}</li>\n	<li>Naskah yang diterima bulan ini: {$acceptedSubmissions}</li>\n	<li>Total naskah dalam sistem: {$totalSubmissions}</li>\n</ul>\nLogin untuk melihat lebih rinci <a href=\"{$editorialStatsLink}\">trend editorial</a> dan <a href=\"{$publicationStatsLink}\">statistik artikel yang dipublikasikan</a>. Salinan lengkap trend bulan ini terlampir.<br />\n<br />\nSalam Hormat,<br />\n{$principalContactSignature}','Email ini dikirim secara otomatis setiap bulan kepada editor dan manajer jurnal untuk menyediakan pratinjau kestabilan sistem.'),
('SUBMISSION_ACK','en_US','Submission Acknowledgement','{$authorName}:<br />\n<br />\nThank you for submitting the manuscript, &quot;{$submissionTitle}&quot; to {$contextName}. With the online journal management system that we are using, you will be able to track its progress through the editorial process by logging in to the journal web site:<br />\n<br />\nSubmission URL: {$submissionUrl}<br />\nUsername: {$authorUsername}<br />\n<br />\nIf you have any questions, please contact me. Thank you for considering this journal as a venue for your work.<br />\n<br />\n{$editorialContactSignature}','This email, when enabled, is automatically sent to an author when they complete the process of submitting a manuscript to the journal. It provides information about tracking the submission through the process and thanks the author for the submission.'),
('SUBMISSION_ACK','id_ID','Ucapan Terimakasih atas Penyerahan Naskah','{$authorName}:<br />\n<br />\nTerimakasih telah menyerahkan naskah, &quot;{$submissionTitle}&quot; ke {$contextName}. Dengan sistem manajemenn jurnal online yang kami gunakan, Anda dapat memantau kemajuan proses editorial naskah Anda melalui:<br />\n<br />\nURL Naskah: {$submissionUrl}<br />\nNama pengguna: {$authorUsername}<br />\n<br />\nJika ada pertanyaan, silakan hubungi kami. Terimakasih telah mempercayakan publikasi karya Anda di jurnal kami.<br />\n<br />\n{$editorialContactSignature}','Email ini, jika diaktifkan, secara otomatis dikirimkan ke penulis saat menyelesaikan proses penyerahan naskah ke jurnal. Email ini berisi informasi tentang pemantauan kemajuan proses editorial dan ucaan terima kasih atas naskah yang dikirimkan.'),
('SUBMISSION_ACK_NOT_USER','en_US','Submission Acknowledgement','Hello,<br />\n<br />\n{$submitterName} has submitted the manuscript, &quot;{$submissionTitle}&quot; to {$contextName}. <br />\n<br />\nIf you have any questions, please contact me. Thank you for considering this journal as a venue for your work.<br />\n<br />\n{$editorialContactSignature}','This email, when enabled, is automatically sent to the other authors who are not users within OJS specified during the submission process.'),
('SUBMISSION_ACK_NOT_USER','id_ID','Pemberitahuan Penyerahan Naskah','Hello,<br />\n<br />\n{$submitterName} telah menyerahkan naskah, &quot;{$submissionTitle}&quot; ke {$contextName}. <br />\n<br />\nJika ada pertanyaan, silakan hubungi kami. Terimakasih telah mempercayakan publikasi karya Anda di jurnal kami.<br />\n<br />\n{$editorialContactSignature}','Email ini, jika diaktifkan, secara otomatis dikirimkan ke penulis saat menyelesaikan proses penyerahan naskah ke jurnal. Email ini memberikan informasi mengenai pemantauan kemajuan proses editorial dan mengucapkan terimakasih atas naskah yang dikirimkan.'),
('SUBSCRIPTION_AFTER_EXPIRY','en_US','Subscription Expired','{$subscriberName}:<br />\n<br />\nYour {$contextName} subscription has expired.<br />\n<br />\n{$subscriptionType}<br />\nExpiry date: {$expiryDate}<br />\n<br />\nTo renew your subscription, please go to the journal website. You are able to log in to the system with your username, &quot;{$username}&quot;.<br />\n<br />\nIf you have any questions, please feel free to contact me.<br />\n<br />\n{$subscriptionContactSignature}','This email notifies a subscriber that their subscription has expired. It provides the journal\'s URL along with instructions for access.'),
('SUBSCRIPTION_AFTER_EXPIRY','id_ID','Langganan Berakhir','{$subscriberName}:<br />\n<br />\nLangganan {$contextName} Anda telah berakhir.<br />\n<br />\n{$subscriptionType}<br />\nTanggal berakhir: {$expiryDate}<br />\n<br />\nUntuk memperbaharui langganan Anda, silakan kunjungi website jurnal.  Anda dapat login dengan menggunakan nama pengguna Anda, &quot;{$username}&quot;.<br />\n<br />\nJika ada pertanyaan, silakan hubungi kami.<br />\n<br />\n{$subscriptionContactSignature}','Email ini memberitahu seorang pelanggan bahwa langganannya telah berakhir.  Email ini memberikan URL jurnal beserta petunjuk aksesnya.'),
('SUBSCRIPTION_AFTER_EXPIRY_LAST','en_US','Subscription Expired - Final Reminder','{$subscriberName}:<br />\n<br />\nYour {$contextName} subscription has expired.<br />\nPlease note that this is the final reminder that will be emailed to you.<br />\n<br />\n{$subscriptionType}<br />\nExpiry date: {$expiryDate}<br />\n<br />\nTo renew your subscription, please go to the journal website. You are able to log in to the system with your username, &quot;{$username}&quot;.<br />\n<br />\nIf you have any questions, please feel free to contact me.<br />\n<br />\n{$subscriptionContactSignature}','This email notifies a subscriber that their subscription has expired. It provides the journal\'s URL along with instructions for access.'),
('SUBSCRIPTION_AFTER_EXPIRY_LAST','id_ID','Langganan Berakhir - Pengingat Terakhir','{$subscriberName}:<br />\n<br />\nLangganan {$contextName} Anda telah berakhir.<br />\nIni adalah pengingat terakhir yang diemailkan kepada Anda.<br />\n<br />\n{$subscriptionType}<br />\nTanggal berakhir: {$expiryDate}<br />\n<br />\nUntuk memperbaharui langganan Anda, silakan kunjungi website jurnal.  Anda dapat login dengan menggunakan nama pengguna Anda, &quot;{$username}&quot;.<br />\n<br />\nJika ada pertanyaan, silakan hubungi kami.<br />\n<br />\n{$subscriptionContactSignature}','Email ini memberitahu seorang pelanggan bahwa langganannya telah berakhir.  Email ini memberikan URL jurnal beserta petunjuk aksesnya.'),
('SUBSCRIPTION_BEFORE_EXPIRY','en_US','Notice of Subscription Expiry','{$subscriberName}:<br />\n<br />\nYour {$contextName} subscription is about to expire.<br />\n<br />\n{$subscriptionType}<br />\nExpiry date: {$expiryDate}<br />\n<br />\nTo ensure the continuity of your access to this journal, please go to the journal website and renew your subscription. You are able to log in to the system with your username, &quot;{$username}&quot;.<br />\n<br />\nIf you have any questions, please feel free to contact me.<br />\n<br />\n{$subscriptionContactSignature}','This email notifies a subscriber that their subscription will soon expire. It provides the journal\'s URL along with instructions for access.'),
('SUBSCRIPTION_BEFORE_EXPIRY','id_ID','Pemberitahuan Tanggal Berakhir Langganan','{$subscriberName}:<br />\n<br />\nLangganan {$contextName} Anda hampir berakhir.<br />\n<br />\n{$subscriptionType}<br />\nTanggal berakhir: {$expiryDate}<br />\n<br />\nUntuk terus memperoleh akses ke jurnal ini, silakan kunjungi website jurnal dan perbaharui langganan Anda. Anda dapat login menggunakan nama pengguna Anda, &quot;{$username}&quot;.<br />\n<br />\nJika ada pertanyaan, silakan hubungi kami.<br />\n<br />\n{$subscriptionContactSignature}','Email ini memberitahu seorang pelanggan bahwa langganannya hampir berakhir.  Email ini memberikan URL jurnal beserta petunjuk aksesnya.'),
('SUBSCRIPTION_NOTIFY','en_US','Subscription Notification','{$subscriberName}:<br />\n<br />\nYou have now been registered as a subscriber in our online journal management system for {$contextName}, with the following subscription:<br />\n<br />\n{$subscriptionType}<br />\n<br />\nTo access content that is available only to subscribers, simply log in to the system with your username, &quot;{$username}&quot;.<br />\n<br />\nOnce you have logged in to the system you can change your profile details and password at any point.<br />\n<br />\nPlease note that if you have an institutional subscription, there is no need for users at your institution to log in, since requests for subscription content will be automatically authenticated by the system.<br />\n<br />\nIf you have any questions, please feel free to contact me.<br />\n<br />\n{$subscriptionContactSignature}','This email notifies a registered reader that the Manager has created a subscription for them. It provides the journal\'s URL along with instructions for access.'),
('SUBSCRIPTION_NOTIFY','id_ID','Pemberitahuan Langganan','{$subscriberName}:<br />\n<br />\nAnda sekarang telah terdaftar sebagai pelanggan di sistem manajemen jurnal online kami, {$contextName}, dengan jenis langganan:<br />\n<br />\n{$subscriptionType}<br />\n<br />\nUntuk mengakses konten yang hanya tersedia bagi pelanggan, silakan login ke sistem dengan menggunakan nama pengguna Anda, &quot;{$username}&quot;.<br />\n<br />\nSetelah login, Anda dapat mengubah detail profil Anda dan sandi Anda kapanpun Anda kehendaki.<br />\n<br />\nJika Anda memiliki langganan institusi, pengguna di institusi Anda tidak perlu login karena semua akses secara otomatis diotentikasi oleh sistem.<br />\n<br />\nJika ada pertanyaan, silakan hubungi kami.<br />\n<br />\n{$subscriptionContactSignature}','Email ini memberitahu pembaca terdaftar bahwa Manajer telah membuat akses langganan untuk mereka.  Email ini memberikan URL jurnal beserta petunjuk aksesnya.'),
('SUBSCRIPTION_PURCHASE_INDL','en_US','Subscription Purchase: Individual','An individual subscription has been purchased online for {$contextName} with the following details.<br />\n<br />\nSubscription Type:<br />\n{$subscriptionType}<br />\n<br />\nUser:<br />\n{$userDetails}<br />\n<br />\nMembership Information (if provided):<br />\n{$membership}<br />\n<br />\nTo view or edit this subscription, please use the following URL.<br />\n<br />\nSubscription URL: {$subscriptionUrl}<br />\n','This email notifies the Subscription Manager that an individual subscription has been purchased online. It provides summary information about the subscription and a quick access link to the purchased subscription.'),
('SUBSCRIPTION_PURCHASE_INDL','id_ID','Pembelian Langganan: Individu','Sebuah langganan individu telah dibeli online untuk {$contextName} dengan rincian berikut.<br />\n<br />\nJenis Langganan:<br />\n{$subscriptionType}<br />\n<br />\nPengguna:<br />\n{$userDetails}<br />\n<br />\nInformasi Keanggotaan (jika ada):<br />\n{$membership}<br />\n<br />\nUntuk melihat atau mengubah langganan ini, silakan gunakan URL berikut ini.<br />\n<br />\nURL Langganan: {$subscriptionUrl}<br />\n','Email ini memberitahu Manajer Langganan bahwa sebuah langganan individu telah dibeli online.  Email ini memberikan ringkasan informasi tentang langganan tersebut beserta tautan untuk mengakses langganan yang dibeli.'),
('SUBSCRIPTION_PURCHASE_INSTL','en_US','Subscription Purchase: Institutional','An institutional subscription has been purchased online for {$contextName} with the following details. To activate this subscription, please use the provided Subscription URL and set the subscription status to \'Active\'.<br />\n<br />\nSubscription Type:<br />\n{$subscriptionType}<br />\n<br />\nInstitution:<br />\n{$institutionName}<br />\n{$institutionMailingAddress}<br />\n<br />\nDomain (if provided):<br />\n{$domain}<br />\n<br />\nIP Ranges (if provided):<br />\n{$ipRanges}<br />\n<br />\nContact Person:<br />\n{$userDetails}<br />\n<br />\nMembership Information (if provided):<br />\n{$membership}<br />\n<br />\nTo view or edit this subscription, please use the following URL.<br />\n<br />\nSubscription URL: {$subscriptionUrl}<br />\n','This email notifies the Subscription Manager that an institutional subscription has been purchased online. It provides summary information about the subscription and a quick access link to the purchased subscription.'),
('SUBSCRIPTION_PURCHASE_INSTL','id_ID','Pembelian Langganan: Institusi','Sebuah langganan institusi telah dibeli online untuk {$contextName} dengan rincian berikut. Untuk mengaktifkan langganan ini, silakan gunakan URL Langganan dan jadikan status langganan ke \'Aktif\'.<br />\n<br />\nJenis Langganan:<br />\n{$subscriptionType}<br />\n<br />\nInstitusi:<br />\n{$institutionName}<br />\n{$institutionMailingAddress}<br />\n<br />\nDomain (jika ada):<br />\n{$domain}<br />\n<br />\nIP Ranges (jika ada):<br />\n{$ipRanges}<br />\n<br />\nContact Person:<br />\n{$userDetails}<br />\n<br />\nInformasi Keanggotaan (jika ada):<br />\n{$membership}<br />\n<br />\nUntuk melihat atau mengubah langganan ini, silakan gunakan URL berikut ini.<br />\n<br />\nURL Langganan: {$subscriptionUrl}<br />\n','Email ini memberitahu Manajer Langganan bahwa sebuah langganan institusi telah dibeli online.  Email ini memberikan ringkasan informasi tentang langganan tersebut beserta tautan untuk mengakses langganan yang dibeli.'),
('SUBSCRIPTION_RENEW_INDL','en_US','Subscription Renewal: Individual','An individual subscription has been renewed online for {$contextName} with the following details.<br />\n<br />\nSubscription Type:<br />\n{$subscriptionType}<br />\n<br />\nUser:<br />\n{$userDetails}<br />\n<br />\nMembership Information (if provided):<br />\n{$membership}<br />\n<br />\nTo view or edit this subscription, please use the following URL.<br />\n<br />\nSubscription URL: {$subscriptionUrl}<br />\n','This email notifies the Subscription Manager that an individual subscription has been renewed online. It provides summary information about the subscription and a quick access link to the renewed subscription.'),
('SUBSCRIPTION_RENEW_INDL','id_ID','Pembaharuan Langganan: Individu','Sebuah langganan individu telah diperbaharui online untuk {$contextName} dengan rincian berikut.<br />\n<br />\nJenis Langganan:<br />\n{$subscriptionType}<br />\n<br />\nPengguna:<br />\n{$userDetails}<br />\n<br />\nInformasi Keanggotaan (jika ada):<br />\n{$membership}<br />\n<br />\nUntuk melihat atau mengubah langganan ini, silakan gunakan URL berikut ini.<br />\n<br />\nURL Langganan: {$subscriptionUrl}<br />\n','Email ini memberitahu Manajer Langganan bahwa sebuah langganan individu telah diperbaharui online.  Email ini memberikan ringkasan informasi tentang langganan tersebut beserta tautan untuk mengakses langganan yang diperbaharui.'),
('SUBSCRIPTION_RENEW_INSTL','en_US','Subscription Renewal: Institutional','An institutional subscription has been renewed online for {$contextName} with the following details.<br />\n<br />\nSubscription Type:<br />\n{$subscriptionType}<br />\n<br />\nInstitution:<br />\n{$institutionName}<br />\n{$institutionMailingAddress}<br />\n<br />\nDomain (if provided):<br />\n{$domain}<br />\n<br />\nIP Ranges (if provided):<br />\n{$ipRanges}<br />\n<br />\nContact Person:<br />\n{$userDetails}<br />\n<br />\nMembership Information (if provided):<br />\n{$membership}<br />\n<br />\nTo view or edit this subscription, please use the following URL.<br />\n<br />\nSubscription URL: {$subscriptionUrl}<br />\n','This email notifies the Subscription Manager that an institutional subscription has been renewed online. It provides summary information about the subscription and a quick access link to the renewed subscription.'),
('SUBSCRIPTION_RENEW_INSTL','id_ID','Pembaharuan Langganan: Institusi','Sebuah langganan institusi telah diperbaharui online untuk {$contextName} dengan rincian berikut.<br />\n<br />\nJenis Langganan:<br />\n{$subscriptionType}<br />\n<br />\nInstitusi:<br />\n{$institutionName}<br />\n{$institutionMailingAddress}<br />\n<br />\nDomain (jika ada):<br />\n{$domain}<br />\n<br />\nIP Ranges (jika ada):<br />\n{$ipRanges}<br />\n<br />\nContact Person:<br />\n{$userDetails}<br />\n<br />\nInformasi Keanggotaan (jika ada):<br />\n{$membership}<br />\n<br />\nUntuk melihat atau mengubah langganan ini, silakan gunakan URL berikut ini.<br />\n<br />\nURL Langganan: {$subscriptionUrl}<br />\n','Email ini memberitahu Manajer Langganan bahwa sebuah langganan institusi telah diperbaharui online.  Email ini memberikan ringkasan informasi tentang langganan tersebut beserta tautan untuk mengakses langganan yang diperbaharui.'),
('USER_REGISTER','en_US','Journal Registration','{$userFullName}<br />\n<br />\nYou have now been registered as a user with {$contextName}. We have included your username and password in this email, which are needed for all work with this journal through its website. At any point, you can ask to be removed from the journal\'s list of users by contacting me.<br />\n<br />\nUsername: {$username}<br />\nPassword: {$password}<br />\n<br />\nThank you,<br />\n{$principalContactSignature}','This email is sent to a newly registered user to welcome them to the system and provide them with a record of their username and password.'),
('USER_REGISTER','id_ID','Registrasi Jurnal','{$userFullName}<br />\n<br />\nAnda sekarang telah terdaftar sebagai pengguna di {$contextName}.  Kami sertakan nama pengguna dan sandi Anda di email ini, keduanya diperlukan untuk semua kegiatan melalui website jurnal ini. Anda dapat keluar dari daftar pengguna jurnal kapan saja dengan menghubungi kami.<br />\n<br />\nNama pengguna: {$username}<br />\nSandi: {$password}<br />\n<br />\nTerimakasih,<br />\n{$principalContactSignature}','Email ini dikirimkan ke pengguna baru untuk menyambut dan memberikan informasi nama pengguna dan sandi.'),
('USER_VALIDATE','en_US','Validate Your Account','{$userFullName}<br />\n<br />\nYou have created an account with {$contextName}, but before you can start using it, you need to validate your email account. To do this, simply follow the link below:<br />\n<br />\n{$activateUrl}<br />\n<br />\nThank you,<br />\n{$principalContactSignature}','This email is sent to a newly registered user to validate their email account.'),
('USER_VALIDATE','id_ID','Validasi Akun Anda','{$userFullName}<br />\n<br />\nAnda telah membuat akun di {$contextName}.  Sebelum dapat menggunakannya, Anda perlu melakukan validasi akun email. Untuk melakukannya, klik tautan berikut ini:<br />\n<br />\n{$activateUrl}<br />\n<br />\nTerimakasih,<br />\n{$principalContactSignature}','Email ini dikirim ke pengguna baru agar melakukan validasi email yang mereka gunakan untuk registrasi.');
/*!40000 ALTER TABLE `email_templates_default_data` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `email_templates_settings`
--

DROP TABLE IF EXISTS `email_templates_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_templates_settings` (
  `email_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  UNIQUE KEY `email_settings_pkey` (`email_id`,`locale`,`setting_name`),
  KEY `email_settings_email_id` (`email_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_templates_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `email_templates_settings` WRITE;
/*!40000 ALTER TABLE `email_templates_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_templates_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `event_log`
--

DROP TABLE IF EXISTS `event_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_log` (
  `log_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `assoc_type` bigint(20) NOT NULL,
  `assoc_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `date_logged` datetime NOT NULL,
  `event_type` bigint(20) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `is_translated` smallint(6) DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `event_log_assoc` (`assoc_type`,`assoc_id`)
) ENGINE=InnoDB AUTO_INCREMENT=210 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_log`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `event_log` WRITE;
/*!40000 ALTER TABLE `event_log` DISABLE KEYS */;
INSERT INTO `event_log` VALUES
(1,1048585,1,1,'2026-11-12 09:54:19',268435458,'submission.event.general.metadataUpdated',0),
(2,515,1,1,'2026-11-12 09:54:35',1342177281,'submission.event.fileUploaded',0),
(3,1048585,1,1,'2026-11-12 09:54:35',1342177288,'submission.event.fileRevised',0),
(4,515,1,1,'2026-11-12 09:54:53',1342177282,'submission.event.fileDeleted',0),
(5,515,2,1,'2026-11-12 09:55:41',1342177281,'submission.event.fileUploaded',0),
(6,1048585,1,1,'2026-11-12 09:55:41',1342177288,'submission.event.fileRevised',0),
(7,515,2,1,'2026-11-12 09:56:00',1342177296,'submission.event.fileEdited',0),
(8,1048585,1,1,'2026-11-12 09:56:00',1342177296,'submission.event.fileEdited',0),
(9,515,2,1,'2026-11-12 10:01:04',1342177296,'submission.event.fileEdited',0),
(10,1048585,1,1,'2026-11-12 10:01:04',1342177296,'submission.event.fileEdited',0),
(11,515,2,1,'2026-11-12 10:02:29',1342177282,'submission.event.fileDeleted',0),
(12,515,3,1,'2026-11-12 10:03:17',1342177281,'submission.event.fileUploaded',0),
(13,1048585,1,1,'2026-11-12 10:03:17',1342177288,'submission.event.fileRevised',0),
(14,515,3,1,'2026-11-12 10:03:21',1342177296,'submission.event.fileEdited',0),
(15,1048585,1,1,'2026-11-12 10:03:21',1342177296,'submission.event.fileEdited',0),
(16,1048585,1,1,'2026-11-12 10:12:27',268435458,'submission.event.general.metadataUpdated',0),
(17,1048585,1,1,'2026-11-12 10:12:54',268435457,'submission.event.submissionSubmitted',0),
(18,1048585,1,4,'2026-11-12 11:02:47',16777217,'informationCenter.history.messageSent',0),
(19,1048585,1,4,'2026-11-12 11:02:48',268435459,'submission.event.participantAdded',0),
(20,1048585,1,5,'2026-11-12 12:00:23',805306371,'log.editor.decision',0),
(21,515,4,5,'2026-11-12 12:00:23',1342177281,'submission.event.fileUploaded',0),
(22,1048585,1,5,'2026-11-12 12:00:23',1342177288,'submission.event.fileRevised',0),
(23,1048585,1,5,'2026-11-12 12:10:05',1073741825,'log.review.reviewerAssigned',0),
(24,1048585,1,5,'2026-11-12 12:14:13',1073741825,'log.review.reviewerAssigned',0),
(25,1048585,1,8,'2026-11-12 12:31:05',1073741830,'log.review.reviewAccepted',0),
(26,1048585,1,8,'2026-11-12 13:03:42',1073741848,'log.review.reviewReady',0),
(27,1048585,1,9,'2026-11-12 13:06:41',1073741830,'log.review.reviewAccepted',0),
(28,1048585,1,9,'2026-11-12 13:07:27',1073741848,'log.review.reviewReady',0),
(29,1048585,1,4,'2026-11-12 13:14:19',805306371,'log.editor.decision',0),
(30,1048585,1,4,'2026-11-12 13:34:13',16777217,'informationCenter.history.messageSent',0),
(31,1048585,1,4,'2026-11-12 13:34:13',268435459,'submission.event.participantAdded',0),
(32,1048585,1,4,'2026-11-12 13:34:42',805306371,'log.editor.decision',0),
(33,515,5,2,'2026-11-20 05:59:40',1342177281,'submission.event.fileUploaded',0),
(34,1048585,1,2,'2026-11-20 05:59:40',1342177288,'submission.event.fileRevised',0),
(35,515,5,2,'2026-11-20 06:02:52',1342177282,'submission.event.fileDeleted',0),
(36,515,6,2,'2026-11-20 06:03:04',1342177281,'submission.event.fileUploaded',0),
(37,1048585,1,2,'2026-11-20 06:03:04',1342177288,'submission.event.fileRevised',0),
(38,515,6,2,'2026-11-20 06:03:09',1342177296,'submission.event.fileEdited',0),
(39,1048585,1,2,'2026-11-20 06:03:09',1342177296,'submission.event.fileEdited',0),
(40,1048585,1,1,'2026-11-20 06:25:25',268435458,'submission.event.general.metadataUpdated',0),
(41,515,7,2,'2026-11-20 06:28:23',1342177281,'submission.event.fileUploaded',0),
(42,1048585,1,2,'2026-11-20 06:28:23',1342177288,'submission.event.fileRevised',0),
(43,515,7,2,'2026-11-20 06:28:26',1342177296,'submission.event.fileEdited',0),
(44,1048585,1,2,'2026-11-20 06:28:26',1342177296,'submission.event.fileEdited',0),
(45,1048585,1,1,'2026-11-20 06:33:47',268435458,'submission.event.general.metadataUpdated',0),
(46,1048585,1,3,'2026-11-20 07:03:58',805306371,'log.editor.decision',0),
(47,515,8,3,'2026-11-22 06:42:05',1342177281,'submission.event.fileUploaded',0),
(48,1048585,1,3,'2026-11-22 06:42:05',1342177288,'submission.event.fileRevised',0),
(49,515,8,3,'2026-11-22 06:42:09',1342177296,'submission.event.fileEdited',0),
(50,1048585,1,3,'2026-11-22 06:42:09',1342177296,'submission.event.fileEdited',0),
(51,515,7,3,'2026-11-22 06:42:21',1342177282,'submission.event.fileDeleted',0),
(52,1048585,1,3,'2026-11-22 06:43:27',268435462,'publication.event.scheduled',0),
(53,1048585,1,3,'2026-11-22 06:44:35',268435458,'submission.event.general.metadataUpdated',0),
(54,1048585,1,3,'2026-11-22 06:46:00',268435458,'submission.event.general.metadataUpdated',0),
(55,1048585,1,3,'2026-11-22 06:48:43',268435462,'publication.event.published',0),
(56,1048585,1,3,'2026-11-25 07:43:44',268435463,'publication.event.unpublished',0),
(57,1048585,2,10,'2026-11-25 08:19:40',268435458,'submission.event.general.metadataUpdated',0),
(58,515,9,10,'2026-11-25 08:21:11',1342177281,'submission.event.fileUploaded',0),
(59,1048585,2,10,'2026-11-25 08:21:11',1342177288,'submission.event.fileRevised',0),
(60,515,9,10,'2026-11-25 08:21:16',1342177296,'submission.event.fileEdited',0),
(61,1048585,2,10,'2026-11-25 08:21:17',1342177296,'submission.event.fileEdited',0),
(62,1048585,2,10,'2026-11-25 08:34:17',268435458,'submission.event.general.metadataUpdated',0),
(63,1048585,2,10,'2026-11-25 08:34:29',268435457,'submission.event.submissionSubmitted',0),
(64,1048585,3,11,'2026-11-25 08:43:42',268435458,'submission.event.general.metadataUpdated',0),
(65,515,10,11,'2026-11-25 08:43:54',1342177281,'submission.event.fileUploaded',0),
(66,1048585,3,11,'2026-11-25 08:43:54',1342177288,'submission.event.fileRevised',0),
(67,515,10,11,'2026-11-25 08:43:57',1342177296,'submission.event.fileEdited',0),
(68,1048585,3,11,'2026-11-25 08:43:57',1342177296,'submission.event.fileEdited',0),
(69,1048585,3,11,'2026-11-25 08:49:38',268435458,'submission.event.general.metadataUpdated',0),
(70,1048585,3,11,'2026-11-25 08:49:46',268435457,'submission.event.submissionSubmitted',0),
(71,1048585,4,12,'2026-11-25 08:58:15',268435458,'submission.event.general.metadataUpdated',0),
(72,515,11,12,'2026-11-25 08:58:30',1342177281,'submission.event.fileUploaded',0),
(73,1048585,4,12,'2026-11-25 08:58:30',1342177288,'submission.event.fileRevised',0),
(74,515,11,12,'2026-11-25 08:58:32',1342177296,'submission.event.fileEdited',0),
(75,1048585,4,12,'2026-11-25 08:58:32',1342177296,'submission.event.fileEdited',0),
(76,1048585,4,12,'2026-11-25 08:59:46',268435458,'submission.event.general.metadataUpdated',0),
(77,1048585,4,12,'2026-11-25 08:59:55',268435457,'submission.event.submissionSubmitted',0),
(78,1048585,5,13,'2026-11-25 09:04:54',268435458,'submission.event.general.metadataUpdated',0),
(79,515,12,13,'2026-11-25 09:05:10',1342177281,'submission.event.fileUploaded',0),
(80,1048585,5,13,'2026-11-25 09:05:10',1342177288,'submission.event.fileRevised',0),
(81,515,12,13,'2026-11-25 09:05:11',1342177296,'submission.event.fileEdited',0),
(82,1048585,5,13,'2026-11-25 09:05:12',1342177296,'submission.event.fileEdited',0),
(83,1048585,5,13,'2026-11-25 09:07:05',268435458,'submission.event.general.metadataUpdated',0),
(84,1048585,5,13,'2026-11-25 09:07:12',268435457,'submission.event.submissionSubmitted',0),
(85,1048585,6,14,'2026-11-25 09:12:47',268435458,'submission.event.general.metadataUpdated',0),
(86,515,13,14,'2026-11-25 09:12:57',1342177281,'submission.event.fileUploaded',0),
(87,1048585,6,14,'2026-11-25 09:12:57',1342177288,'submission.event.fileRevised',0),
(88,515,13,14,'2026-11-25 09:12:59',1342177296,'submission.event.fileEdited',0),
(89,1048585,6,14,'2026-11-25 09:12:59',1342177296,'submission.event.fileEdited',0),
(90,1048585,6,14,'2026-11-25 09:17:32',268435458,'submission.event.general.metadataUpdated',0),
(91,1048585,6,14,'2026-11-25 09:17:39',268435457,'submission.event.submissionSubmitted',0),
(92,1048585,2,4,'2026-11-25 09:22:39',268435459,'submission.event.participantAdded',0),
(93,1048585,2,4,'2026-11-25 09:24:55',805306371,'log.editor.decision',0),
(94,1048585,2,4,'2026-11-25 09:26:25',805306371,'log.editor.decision',0),
(95,1048585,2,4,'2026-11-25 09:27:08',268435459,'submission.event.participantAdded',0),
(96,1048585,1,4,'2026-11-25 09:28:08',805306371,'log.editor.decision',0),
(97,1048585,3,4,'2026-11-25 09:29:53',805306371,'log.editor.decision',0),
(98,1048585,3,4,'2026-11-25 09:30:42',805306371,'log.editor.decision',0),
(99,1048585,3,4,'2026-11-25 09:31:15',268435459,'submission.event.participantAdded',0),
(100,1048585,4,4,'2026-11-25 09:32:40',268435459,'submission.event.participantAdded',0),
(101,1048585,4,4,'2026-11-25 09:33:25',805306371,'log.editor.decision',0),
(102,515,14,4,'2026-11-25 09:33:26',1342177281,'submission.event.fileUploaded',0),
(103,1048585,4,4,'2026-11-25 09:33:26',1342177288,'submission.event.fileRevised',0),
(104,1048585,4,4,'2026-11-25 09:33:49',805306371,'log.editor.decision',0),
(105,515,15,4,'2026-11-25 09:33:49',1342177281,'submission.event.fileUploaded',0),
(106,1048585,4,4,'2026-11-25 09:33:49',1342177288,'submission.event.fileRevised',0),
(107,1048585,4,4,'2026-11-25 09:34:20',268435459,'submission.event.participantAdded',0),
(108,1048585,2,4,'2026-11-25 09:35:14',805306371,'log.editor.decision',0),
(109,515,16,4,'2026-11-25 09:35:14',1342177281,'submission.event.fileUploaded',0),
(110,1048585,2,4,'2026-11-25 09:35:14',1342177288,'submission.event.fileRevised',0),
(111,1048585,2,4,'2026-11-25 09:35:33',805306371,'log.editor.decision',0),
(112,515,17,4,'2026-11-25 09:35:33',1342177281,'submission.event.fileUploaded',0),
(113,1048585,2,4,'2026-11-25 09:35:33',1342177288,'submission.event.fileRevised',0),
(114,1048585,5,4,'2026-11-25 09:36:39',268435459,'submission.event.participantAdded',0),
(115,1048585,5,4,'2026-11-25 09:36:58',805306371,'log.editor.decision',0),
(116,1048585,5,4,'2026-11-25 09:37:54',1073741825,'log.review.reviewerAssigned',0),
(117,1048585,5,4,'2026-11-25 09:38:25',1073741825,'log.review.reviewerAssigned',0),
(118,1048585,6,4,'2026-11-25 09:39:59',268435459,'submission.event.participantAdded',0),
(119,1048585,6,4,'2026-11-25 09:40:16',805306371,'log.editor.decision',0),
(120,515,18,4,'2026-11-25 09:40:16',1342177281,'submission.event.fileUploaded',0),
(121,1048585,6,4,'2026-11-25 09:40:16',1342177288,'submission.event.fileRevised',0),
(122,1048585,6,4,'2026-11-25 09:40:33',1073741825,'log.review.reviewerAssigned',0),
(123,1048585,6,4,'2026-11-25 09:41:46',1073741825,'log.review.reviewerAssigned',0),
(124,1048585,5,8,'2026-11-25 09:44:40',1073741830,'log.review.reviewAccepted',0),
(125,1048585,5,8,'2026-11-25 09:45:27',1073741848,'log.review.reviewReady',0),
(126,1048585,6,8,'2026-11-25 09:45:49',1073741830,'log.review.reviewAccepted',0),
(127,1048585,6,8,'2026-11-25 09:46:13',1073741848,'log.review.reviewReady',0),
(128,1048585,5,9,'2026-11-25 09:47:40',1073741830,'log.review.reviewAccepted',0),
(129,1048585,5,9,'2026-11-25 09:48:03',1073741848,'log.review.reviewReady',0),
(130,1048585,6,9,'2026-11-25 09:48:28',1073741830,'log.review.reviewAccepted',0),
(131,1048585,6,9,'2026-11-25 09:48:48',1073741848,'log.review.reviewReady',0),
(132,1048585,5,4,'2026-11-25 09:50:57',805306371,'log.editor.decision',0),
(133,1048585,6,4,'2026-11-25 09:52:29',805306371,'log.editor.decision',0),
(134,1048585,6,4,'2026-11-25 09:52:51',805306371,'log.editor.decision',0),
(135,1048585,6,4,'2026-11-25 09:54:02',805306371,'log.editor.decision',0),
(136,1048585,6,4,'2026-11-25 09:54:30',268435459,'submission.event.participantAdded',0),
(137,1048585,5,4,'2026-11-25 09:55:08',805306371,'log.editor.decision',0),
(138,1048585,5,4,'2026-11-25 09:55:37',268435459,'submission.event.participantAdded',0),
(139,515,6,2,'2026-11-25 10:39:19',1342177282,'submission.event.fileDeleted',0),
(140,515,19,2,'2026-11-25 10:40:25',1342177281,'submission.event.fileUploaded',0),
(141,1048585,1,2,'2026-11-25 10:40:25',1342177288,'submission.event.fileRevised',0),
(142,515,19,2,'2026-11-25 10:40:30',1342177296,'submission.event.fileEdited',0),
(143,1048585,1,2,'2026-11-25 10:40:30',1342177296,'submission.event.fileEdited',0),
(144,515,17,2,'2026-11-25 10:41:26',1342177288,'submission.event.revisionUploaded',0),
(145,1048585,2,2,'2026-11-25 10:41:26',1342177288,'submission.event.revisionUploaded',0),
(146,515,17,2,'2026-11-25 10:41:35',1342177296,'submission.event.fileEdited',0),
(147,1048585,2,2,'2026-11-25 10:41:35',1342177296,'submission.event.fileEdited',0),
(148,515,20,2,'2026-11-25 10:42:31',1342177281,'submission.event.fileUploaded',0),
(149,1048585,3,2,'2026-11-25 10:42:31',1342177288,'submission.event.fileRevised',0),
(150,515,20,2,'2026-11-25 10:42:36',1342177296,'submission.event.fileEdited',0),
(151,1048585,3,2,'2026-11-25 10:42:36',1342177296,'submission.event.fileEdited',0),
(152,515,15,2,'2026-11-25 10:43:06',1342177288,'submission.event.revisionUploaded',0),
(153,1048585,4,2,'2026-11-25 10:43:06',1342177288,'submission.event.revisionUploaded',0),
(154,515,15,2,'2026-11-25 10:43:50',1342177282,'submission.event.fileDeleted',0),
(155,515,21,2,'2026-11-25 10:45:13',1342177281,'submission.event.fileUploaded',0),
(156,1048585,4,2,'2026-11-25 10:45:13',1342177288,'submission.event.fileRevised',0),
(157,515,21,2,'2026-11-25 10:45:18',1342177296,'submission.event.fileEdited',0),
(158,1048585,4,2,'2026-11-25 10:45:18',1342177296,'submission.event.fileEdited',0),
(159,515,22,2,'2026-11-25 10:45:46',1342177281,'submission.event.fileUploaded',0),
(160,1048585,5,2,'2026-11-25 10:45:46',1342177288,'submission.event.fileRevised',0),
(161,515,22,2,'2026-11-25 10:45:50',1342177296,'submission.event.fileEdited',0),
(162,1048585,5,2,'2026-11-25 10:45:50',1342177296,'submission.event.fileEdited',0),
(163,515,23,2,'2026-11-25 10:46:15',1342177281,'submission.event.fileUploaded',0),
(164,1048585,6,2,'2026-11-25 10:46:15',1342177288,'submission.event.fileRevised',0),
(165,515,23,2,'2026-11-25 10:46:19',1342177296,'submission.event.fileEdited',0),
(166,1048585,6,2,'2026-11-25 10:46:19',1342177296,'submission.event.fileEdited',0),
(167,1048585,1,3,'2026-11-25 11:09:20',268435458,'submission.event.general.metadataUpdated',0),
(168,1048585,1,3,'2026-11-25 11:11:44',268435462,'publication.event.published',0),
(169,515,24,3,'2026-11-25 11:13:01',1342177281,'submission.event.fileUploaded',0),
(170,1048585,2,3,'2026-11-25 11:13:01',1342177288,'submission.event.fileRevised',0),
(171,515,24,3,'2026-11-25 11:13:04',1342177296,'submission.event.fileEdited',0),
(172,1048585,2,3,'2026-11-25 11:13:04',1342177296,'submission.event.fileEdited',0),
(173,1048585,2,3,'2026-11-25 11:15:48',268435458,'submission.event.general.metadataUpdated',0),
(174,1048585,2,3,'2026-11-25 11:16:00',268435458,'submission.event.general.metadataUpdated',0),
(175,1048585,2,3,'2026-11-25 11:16:08',268435458,'submission.event.general.metadataUpdated',0),
(176,1048585,2,3,'2026-11-25 11:16:13',268435462,'publication.event.published',0),
(177,1048585,3,3,'2026-11-25 11:25:16',268435458,'submission.event.general.metadataUpdated',0),
(178,515,25,3,'2026-11-25 11:27:46',1342177281,'submission.event.fileUploaded',0),
(179,1048585,3,3,'2026-11-25 11:27:46',1342177288,'submission.event.fileRevised',0),
(180,515,25,3,'2026-11-25 11:27:50',1342177296,'submission.event.fileEdited',0),
(181,1048585,3,3,'2026-11-25 11:27:50',1342177296,'submission.event.fileEdited',0),
(182,1048585,3,3,'2026-11-25 11:28:05',268435458,'submission.event.general.metadataUpdated',0),
(183,1048585,3,3,'2026-11-25 11:28:09',268435462,'publication.event.published',0),
(184,1048585,4,3,'2026-11-25 11:29:16',268435458,'submission.event.general.metadataUpdated',0),
(185,515,26,3,'2026-11-25 11:29:46',1342177281,'submission.event.fileUploaded',0),
(186,1048585,4,3,'2026-11-25 11:29:46',1342177288,'submission.event.fileRevised',0),
(187,515,26,3,'2026-11-25 11:29:50',1342177296,'submission.event.fileEdited',0),
(188,1048585,4,3,'2026-11-25 11:29:50',1342177296,'submission.event.fileEdited',0),
(189,515,26,3,'2026-11-25 11:30:15',1342177282,'submission.event.fileDeleted',0),
(190,515,27,3,'2026-11-25 11:30:37',1342177281,'submission.event.fileUploaded',0),
(191,1048585,4,3,'2026-11-25 11:30:37',1342177288,'submission.event.fileRevised',0),
(192,515,27,3,'2026-11-25 11:30:41',1342177296,'submission.event.fileEdited',0),
(193,1048585,4,3,'2026-11-25 11:30:41',1342177296,'submission.event.fileEdited',0),
(194,1048585,4,3,'2026-11-25 11:30:59',268435458,'submission.event.general.metadataUpdated',0),
(195,1048585,4,3,'2026-11-25 11:31:03',268435462,'publication.event.published',0),
(196,1048585,5,3,'2026-11-25 11:32:09',268435458,'submission.event.general.metadataUpdated',0),
(197,515,28,3,'2026-11-25 11:32:37',1342177281,'submission.event.fileUploaded',0),
(198,1048585,5,3,'2026-11-25 11:32:37',1342177288,'submission.event.fileRevised',0),
(199,515,28,3,'2026-11-25 11:32:40',1342177296,'submission.event.fileEdited',0),
(200,1048585,5,3,'2026-11-25 11:32:40',1342177296,'submission.event.fileEdited',0),
(201,1048585,5,3,'2026-11-25 11:32:53',268435458,'submission.event.general.metadataUpdated',0),
(202,1048585,5,3,'2026-11-25 11:32:57',268435462,'publication.event.published',0),
(203,1048585,6,3,'2026-11-25 11:33:48',268435458,'submission.event.general.metadataUpdated',0),
(204,515,29,3,'2026-11-25 11:34:14',1342177281,'submission.event.fileUploaded',0),
(205,1048585,6,3,'2026-11-25 11:34:15',1342177288,'submission.event.fileRevised',0),
(206,515,29,3,'2026-11-25 11:34:18',1342177296,'submission.event.fileEdited',0),
(207,1048585,6,3,'2026-11-25 11:34:18',1342177296,'submission.event.fileEdited',0),
(208,1048585,6,3,'2026-11-25 11:34:28',268435458,'submission.event.general.metadataUpdated',0),
(209,1048585,6,3,'2026-11-25 11:34:32',268435462,'publication.event.published',0);
/*!40000 ALTER TABLE `event_log` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `event_log_settings`
--

DROP TABLE IF EXISTS `event_log_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_log_settings` (
  `log_id` bigint(20) NOT NULL,
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL COMMENT '(bool|int|float|string|object)',
  UNIQUE KEY `event_log_settings_pkey` (`log_id`,`setting_name`),
  KEY `event_log_settings_log_id` (`log_id`),
  KEY `event_log_settings_name_value` (`setting_name`(50),`setting_value`(150))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_log_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `event_log_settings` WRITE;
/*!40000 ALTER TABLE `event_log_settings` DISABLE KEYS */;
INSERT INTO `event_log_settings` VALUES
(2,'fileId','1','int'),
(2,'fileStage','2','int'),
(2,'originalFileName','Hasil Article Template_no author details.docx','string'),
(2,'sourceSubmissionFileId',NULL,'string'),
(2,'submissionFileId','1','int'),
(2,'submissionId','1','int'),
(2,'username','adminojs','string'),
(3,'fileId','1','int'),
(3,'fileStage','2','int'),
(3,'name','Hasil Article Template_no author details.docx','string'),
(3,'submissionFileId','1','int'),
(3,'submissionId','1','int'),
(3,'username','adminojs','string'),
(4,'fileStage','2','int'),
(4,'sourceSubmissionFileId',NULL,'string'),
(4,'submissionFileId','1','int'),
(4,'submissionId','1','int'),
(4,'username','adminojs','string'),
(5,'fileId','2','int'),
(5,'fileStage','2','int'),
(5,'originalFileName','Nira Amalia.docx','string'),
(5,'sourceSubmissionFileId',NULL,'string'),
(5,'submissionFileId','2','int'),
(5,'submissionId','1','int'),
(5,'username','adminojs','string'),
(6,'fileId','2','int'),
(6,'fileStage','2','int'),
(6,'name','Nira Amalia.docx','string'),
(6,'submissionFileId','2','int'),
(6,'submissionId','1','int'),
(6,'username','adminojs','string'),
(7,'fileId','2','int'),
(7,'fileStage','2','int'),
(7,'originalFileName','Nira Amalia.docx','string'),
(7,'sourceSubmissionFileId',NULL,'string'),
(7,'submissionFileId','2','int'),
(7,'submissionId','1','int'),
(7,'username','adminojs','string'),
(8,'fileId','2','int'),
(8,'fileStage','2','int'),
(8,'name','Nira Amalia.docx','string'),
(8,'originalFileName','Nira Amalia.docx','string'),
(8,'sourceSubmissionFileId',NULL,'string'),
(8,'submissionFileId','2','int'),
(8,'submissionId','1','int'),
(8,'username','adminojs','string'),
(9,'fileId','2','int'),
(9,'fileStage','2','int'),
(9,'originalFileName','Nira Amalia.docx','string'),
(9,'sourceSubmissionFileId',NULL,'string'),
(9,'submissionFileId','2','int'),
(9,'submissionId','1','int'),
(9,'username','adminojs','string'),
(10,'fileId','2','int'),
(10,'fileStage','2','int'),
(10,'name','Nira Amalia.docx','string'),
(10,'originalFileName','Nira Amalia.docx','string'),
(10,'sourceSubmissionFileId',NULL,'string'),
(10,'submissionFileId','2','int'),
(10,'submissionId','1','int'),
(10,'username','adminojs','string'),
(11,'fileStage','2','int'),
(11,'sourceSubmissionFileId',NULL,'string'),
(11,'submissionFileId','2','int'),
(11,'submissionId','1','int'),
(11,'username','adminojs','string'),
(12,'fileId','3','int'),
(12,'fileStage','2','int'),
(12,'originalFileName','Nira Amalia.docx','string'),
(12,'sourceSubmissionFileId',NULL,'string'),
(12,'submissionFileId','3','int'),
(12,'submissionId','1','int'),
(12,'username','adminojs','string'),
(13,'fileId','3','int'),
(13,'fileStage','2','int'),
(13,'name','Nira Amalia.docx','string'),
(13,'submissionFileId','3','int'),
(13,'submissionId','1','int'),
(13,'username','adminojs','string'),
(14,'fileId','3','int'),
(14,'fileStage','2','int'),
(14,'originalFileName','Nira Amalia.docx','string'),
(14,'sourceSubmissionFileId',NULL,'string'),
(14,'submissionFileId','3','int'),
(14,'submissionId','1','int'),
(14,'username','adminojs','string'),
(15,'fileId','3','int'),
(15,'fileStage','2','int'),
(15,'name','Nira Amalia.docx','string'),
(15,'originalFileName','Nira Amalia.docx','string'),
(15,'sourceSubmissionFileId',NULL,'string'),
(15,'submissionFileId','3','int'),
(15,'submissionId','1','int'),
(15,'username','adminojs','string'),
(19,'name','Najwa Alifa','string'),
(19,'userGroupName','Section editor','string'),
(19,'username','sectioneditor_femind','string'),
(20,'decision','Send to Review','string'),
(20,'editorName','Najwa Alifa','string'),
(20,'submissionId','1','int'),
(21,'fileId','3','int'),
(21,'fileStage','4','int'),
(21,'originalFileName','Nira Amalia.docx','string'),
(21,'sourceSubmissionFileId','3','int'),
(21,'submissionFileId','4','int'),
(21,'submissionId','1','int'),
(21,'username','sectioneditor_femind','string'),
(22,'fileId','3','int'),
(22,'fileStage','4','int'),
(22,'name','Nira Amalia.docx','string'),
(22,'submissionFileId','4','int'),
(22,'submissionId','1','int'),
(22,'username','sectioneditor_femind','string'),
(23,'reviewAssignmentId','1','string'),
(23,'reviewerName','Dr. Wenty Marina Minza, S.PSi., M.A.','string'),
(23,'round','1','int'),
(23,'stageId','3','int'),
(23,'submissionId','1','int'),
(24,'reviewAssignmentId','2','string'),
(24,'reviewerName','Prof. Dr. Elizabeth Kristi Poerwandari, M.Hum.','string'),
(24,'round','1','int'),
(24,'stageId','3','int'),
(24,'submissionId','1','int'),
(25,'reviewAssignmentId','2','int'),
(25,'reviewerName','Prof. Dr. Elizabeth Kristi Poerwandari, M.Hum.','string'),
(25,'round','1','int'),
(25,'submissionId','1','int'),
(26,'reviewAssignmentId','2','int'),
(26,'reviewerName','Prof. Dr. Elizabeth Kristi Poerwandari, M.Hum.','string'),
(26,'round','1','int'),
(26,'submissionId','1','int'),
(27,'reviewAssignmentId','1','int'),
(27,'reviewerName','Dr. Wenty Marina Minza, S.PSi., M.A.','string'),
(27,'round','1','int'),
(27,'submissionId','1','int'),
(28,'reviewAssignmentId','1','int'),
(28,'reviewerName','Dr. Wenty Marina Minza, S.PSi., M.A.','string'),
(28,'round','1','int'),
(28,'submissionId','1','int'),
(29,'decision','Accept Submission','string'),
(29,'editorName','Istia Arinda','string'),
(29,'submissionId','1','int'),
(31,'name','Nisa Aura','string'),
(31,'userGroupName','Layout Editor','string'),
(31,'username','layout_femind','string'),
(32,'decision','Send To Production','string'),
(32,'editorName','Istia Arinda','string'),
(32,'submissionId','1','int'),
(33,'fileId','4','int'),
(33,'fileStage','11','int'),
(33,'originalFileName','Nira％malia.docx','string'),
(33,'sourceSubmissionFileId',NULL,'string'),
(33,'submissionFileId','5','int'),
(33,'submissionId','1','int'),
(33,'username','layout_femind','string'),
(34,'fileId','4','int'),
(34,'fileStage','11','int'),
(34,'name','Nira％malia.docx','string'),
(34,'submissionFileId','5','int'),
(34,'submissionId','1','int'),
(34,'username','layout_femind','string'),
(35,'fileStage','11','int'),
(35,'sourceSubmissionFileId',NULL,'string'),
(35,'submissionFileId','5','int'),
(35,'submissionId','1','int'),
(35,'username','layout_femind','string'),
(36,'fileId','5','int'),
(36,'fileStage','11','int'),
(36,'originalFileName','Nira Amalia.pdf','string'),
(36,'sourceSubmissionFileId',NULL,'string'),
(36,'submissionFileId','6','int'),
(36,'submissionId','1','int'),
(36,'username','layout_femind','string'),
(37,'fileId','5','int'),
(37,'fileStage','11','int'),
(37,'name','Nira Amalia.pdf','string'),
(37,'submissionFileId','6','int'),
(37,'submissionId','1','int'),
(37,'username','layout_femind','string'),
(38,'fileId','5','int'),
(38,'fileStage','11','int'),
(38,'originalFileName','Nira Amalia.pdf','string'),
(38,'sourceSubmissionFileId',NULL,'string'),
(38,'submissionFileId','6','int'),
(38,'submissionId','1','int'),
(38,'username','layout_femind','string'),
(39,'fileId','5','int'),
(39,'fileStage','11','int'),
(39,'name','Nira Amalia.pdf','string'),
(39,'originalFileName','Nira Amalia.pdf','string'),
(39,'sourceSubmissionFileId',NULL,'string'),
(39,'submissionFileId','6','int'),
(39,'submissionId','1','int'),
(39,'username','layout_femind','string'),
(41,'fileId','6','int'),
(41,'fileStage','10','int'),
(41,'originalFileName','Nira Amalia.pdf','string'),
(41,'sourceSubmissionFileId',NULL,'string'),
(41,'submissionFileId','7','int'),
(41,'submissionId','1','int'),
(41,'username','layout_femind','string'),
(42,'fileId','6','int'),
(42,'fileStage','10','int'),
(42,'name','Nira Amalia.pdf','string'),
(42,'submissionFileId','7','int'),
(42,'submissionId','1','int'),
(42,'username','layout_femind','string'),
(43,'fileId','6','int'),
(43,'fileStage','10','int'),
(43,'originalFileName','Nira Amalia.pdf','string'),
(43,'sourceSubmissionFileId',NULL,'string'),
(43,'submissionFileId','7','int'),
(43,'submissionId','1','int'),
(43,'username','layout_femind','string'),
(44,'fileId','6','int'),
(44,'fileStage','10','int'),
(44,'name','Nira Amalia.pdf','string'),
(44,'originalFileName','Nira Amalia.pdf','string'),
(44,'sourceSubmissionFileId',NULL,'string'),
(44,'submissionFileId','7','int'),
(44,'submissionId','1','int'),
(44,'username','layout_femind','string'),
(46,'decision','Accept Submission','string'),
(46,'editorName','Natania Raya','string'),
(46,'submissionId','1','int'),
(47,'fileId','7','int'),
(47,'fileStage','10','int'),
(47,'originalFileName','Nira+Amalia (1).pdf','string'),
(47,'sourceSubmissionFileId',NULL,'string'),
(47,'submissionFileId','8','int'),
(47,'submissionId','1','int'),
(47,'username','journalmanager_femind','string'),
(48,'fileId','7','int'),
(48,'fileStage','10','int'),
(48,'name','Nira+Amalia (1).pdf','string'),
(48,'submissionFileId','8','int'),
(48,'submissionId','1','int'),
(48,'username','journalmanager_femind','string'),
(49,'fileId','7','int'),
(49,'fileStage','10','int'),
(49,'originalFileName','Nira+Amalia (1).pdf','string'),
(49,'sourceSubmissionFileId',NULL,'string'),
(49,'submissionFileId','8','int'),
(49,'submissionId','1','int'),
(49,'username','journalmanager_femind','string'),
(50,'fileId','7','int'),
(50,'fileStage','10','int'),
(50,'name','Nira+Amalia (1).pdf','string'),
(50,'originalFileName','Nira+Amalia (1).pdf','string'),
(50,'sourceSubmissionFileId',NULL,'string'),
(50,'submissionFileId','8','int'),
(50,'submissionId','1','int'),
(50,'username','journalmanager_femind','string'),
(51,'fileStage','10','int'),
(51,'sourceSubmissionFileId',NULL,'string'),
(51,'submissionFileId','7','int'),
(51,'submissionId','1','int'),
(51,'username','journalmanager_femind','string'),
(58,'fileId','8','int'),
(58,'fileStage','2','int'),
(58,'originalFileName','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.docx','string'),
(58,'sourceSubmissionFileId',NULL,'string'),
(58,'submissionFileId','9','int'),
(58,'submissionId','2','int'),
(58,'username','author2_femind','string'),
(59,'fileId','8','int'),
(59,'fileStage','2','int'),
(59,'name','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.docx','string'),
(59,'submissionFileId','9','int'),
(59,'submissionId','2','int'),
(59,'username','author2_femind','string'),
(60,'fileId','8','int'),
(60,'fileStage','2','int'),
(60,'originalFileName','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.docx','string'),
(60,'sourceSubmissionFileId',NULL,'string'),
(60,'submissionFileId','9','int'),
(60,'submissionId','2','int'),
(60,'username','author2_femind','string'),
(61,'fileId','8','int'),
(61,'fileStage','2','int'),
(61,'name','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.docx','string'),
(61,'originalFileName','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.docx','string'),
(61,'sourceSubmissionFileId',NULL,'string'),
(61,'submissionFileId','9','int'),
(61,'submissionId','2','int'),
(61,'username','author2_femind','string'),
(65,'fileId','9','int'),
(65,'fileStage','2','int'),
(65,'originalFileName','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.docx','string'),
(65,'sourceSubmissionFileId',NULL,'string'),
(65,'submissionFileId','10','int'),
(65,'submissionId','3','int'),
(65,'username','author3_femind','string'),
(66,'fileId','9','int'),
(66,'fileStage','2','int'),
(66,'name','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.docx','string'),
(66,'submissionFileId','10','int'),
(66,'submissionId','3','int'),
(66,'username','author3_femind','string'),
(67,'fileId','9','int'),
(67,'fileStage','2','int'),
(67,'originalFileName','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.docx','string'),
(67,'sourceSubmissionFileId',NULL,'string'),
(67,'submissionFileId','10','int'),
(67,'submissionId','3','int'),
(67,'username','author3_femind','string'),
(68,'fileId','9','int'),
(68,'fileStage','2','int'),
(68,'name','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.docx','string'),
(68,'originalFileName','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.docx','string'),
(68,'sourceSubmissionFileId',NULL,'string'),
(68,'submissionFileId','10','int'),
(68,'submissionId','3','int'),
(68,'username','author3_femind','string'),
(72,'fileId','10','int'),
(72,'fileStage','2','int'),
(72,'originalFileName','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.docx','string'),
(72,'sourceSubmissionFileId',NULL,'string'),
(72,'submissionFileId','11','int'),
(72,'submissionId','4','int'),
(72,'username','author4_femind','string'),
(73,'fileId','10','int'),
(73,'fileStage','2','int'),
(73,'name','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.docx','string'),
(73,'submissionFileId','11','int'),
(73,'submissionId','4','int'),
(73,'username','author4_femind','string'),
(74,'fileId','10','int'),
(74,'fileStage','2','int'),
(74,'originalFileName','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.docx','string'),
(74,'sourceSubmissionFileId',NULL,'string'),
(74,'submissionFileId','11','int'),
(74,'submissionId','4','int'),
(74,'username','author4_femind','string'),
(75,'fileId','10','int'),
(75,'fileStage','2','int'),
(75,'name','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.docx','string'),
(75,'originalFileName','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.docx','string'),
(75,'sourceSubmissionFileId',NULL,'string'),
(75,'submissionFileId','11','int'),
(75,'submissionId','4','int'),
(75,'username','author4_femind','string'),
(79,'fileId','11','int'),
(79,'fileStage','2','int'),
(79,'originalFileName','Galley_Artikel_5_Amara_Glass_Ceiling - Copy.docx','string'),
(79,'sourceSubmissionFileId',NULL,'string'),
(79,'submissionFileId','12','int'),
(79,'submissionId','5','int'),
(79,'username','author5_femind','string'),
(80,'fileId','11','int'),
(80,'fileStage','2','int'),
(80,'name','Galley_Artikel_5_Amara_Glass_Ceiling - Copy.docx','string'),
(80,'submissionFileId','12','int'),
(80,'submissionId','5','int'),
(80,'username','author5_femind','string'),
(81,'fileId','11','int'),
(81,'fileStage','2','int'),
(81,'originalFileName','Galley_Artikel_5_Amara_Glass_Ceiling - Copy.docx','string'),
(81,'sourceSubmissionFileId',NULL,'string'),
(81,'submissionFileId','12','int'),
(81,'submissionId','5','int'),
(81,'username','author5_femind','string'),
(82,'fileId','11','int'),
(82,'fileStage','2','int'),
(82,'name','Galley_Artikel_5_Amara_Glass_Ceiling - Copy.docx','string'),
(82,'originalFileName','Galley_Artikel_5_Amara_Glass_Ceiling - Copy.docx','string'),
(82,'sourceSubmissionFileId',NULL,'string'),
(82,'submissionFileId','12','int'),
(82,'submissionId','5','int'),
(82,'username','author5_femind','string'),
(86,'fileId','12','int'),
(86,'fileStage','2','int'),
(86,'originalFileName','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.docx','string'),
(86,'sourceSubmissionFileId',NULL,'string'),
(86,'submissionFileId','13','int'),
(86,'submissionId','6','int'),
(86,'username','author6_femind','string'),
(87,'fileId','12','int'),
(87,'fileStage','2','int'),
(87,'name','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.docx','string'),
(87,'submissionFileId','13','int'),
(87,'submissionId','6','int'),
(87,'username','author6_femind','string'),
(88,'fileId','12','int'),
(88,'fileStage','2','int'),
(88,'originalFileName','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.docx','string'),
(88,'sourceSubmissionFileId',NULL,'string'),
(88,'submissionFileId','13','int'),
(88,'submissionId','6','int'),
(88,'username','author6_femind','string'),
(89,'fileId','12','int'),
(89,'fileStage','2','int'),
(89,'name','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.docx','string'),
(89,'originalFileName','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.docx','string'),
(89,'sourceSubmissionFileId',NULL,'string'),
(89,'submissionFileId','13','int'),
(89,'submissionId','6','int'),
(89,'username','author6_femind','string'),
(92,'name','Najwa Alifa','string'),
(92,'userGroupName','Section editor','string'),
(92,'username','sectioneditor_femind','string'),
(93,'decision','Accept and Skip Review','string'),
(93,'editorName','Istia Arinda','string'),
(93,'submissionId','2','int'),
(94,'decision','Send To Production','string'),
(94,'editorName','Istia Arinda','string'),
(94,'submissionId','2','int'),
(95,'name','Nisa Aura','string'),
(95,'userGroupName','Layout Editor','string'),
(95,'username','layout_femind','string'),
(96,'decision','Send To Production','string'),
(96,'editorName','Istia Arinda','string'),
(96,'submissionId','1','int'),
(97,'decision','Accept and Skip Review','string'),
(97,'editorName','Istia Arinda','string'),
(97,'submissionId','3','int'),
(98,'decision','Send To Production','string'),
(98,'editorName','Istia Arinda','string'),
(98,'submissionId','3','int'),
(99,'name','Nisa Aura','string'),
(99,'userGroupName','Layout Editor','string'),
(99,'username','layout_femind','string'),
(100,'name','Najwa Alifa','string'),
(100,'userGroupName','Section editor','string'),
(100,'username','sectioneditor_femind','string'),
(101,'decision','Accept and Skip Review','string'),
(101,'editorName','Istia Arinda','string'),
(101,'submissionId','4','int'),
(102,'fileId','10','int'),
(102,'fileStage','6','int'),
(102,'originalFileName','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.docx','string'),
(102,'sourceSubmissionFileId','11','int'),
(102,'submissionFileId','14','int'),
(102,'submissionId','4','int'),
(102,'username','managingeditor_femind','string'),
(103,'fileId','10','int'),
(103,'fileStage','6','int'),
(103,'name','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.docx','string'),
(103,'submissionFileId','14','int'),
(103,'submissionId','4','int'),
(103,'username','managingeditor_femind','string'),
(104,'decision','Send To Production','string'),
(104,'editorName','Istia Arinda','string'),
(104,'submissionId','4','int'),
(105,'fileId','10','int'),
(105,'fileStage','11','int'),
(105,'originalFileName','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.docx','string'),
(105,'sourceSubmissionFileId','14','int'),
(105,'submissionFileId','15','int'),
(105,'submissionId','4','int'),
(105,'username','managingeditor_femind','string'),
(106,'fileId','10','int'),
(106,'fileStage','11','int'),
(106,'name','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.docx','string'),
(106,'submissionFileId','15','int'),
(106,'submissionId','4','int'),
(106,'username','managingeditor_femind','string'),
(107,'name','Nisa Aura','string'),
(107,'userGroupName','Layout Editor','string'),
(107,'username','layout_femind','string'),
(108,'decision','Accept and Skip Review','string'),
(108,'editorName','Istia Arinda','string'),
(108,'submissionId','2','int'),
(109,'fileId','8','int'),
(109,'fileStage','6','int'),
(109,'originalFileName','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.docx','string'),
(109,'sourceSubmissionFileId','9','int'),
(109,'submissionFileId','16','int'),
(109,'submissionId','2','int'),
(109,'username','managingeditor_femind','string'),
(110,'fileId','8','int'),
(110,'fileStage','6','int'),
(110,'name','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.docx','string'),
(110,'submissionFileId','16','int'),
(110,'submissionId','2','int'),
(110,'username','managingeditor_femind','string'),
(111,'decision','Send To Production','string'),
(111,'editorName','Istia Arinda','string'),
(111,'submissionId','2','int'),
(112,'fileId','8','int'),
(112,'fileStage','11','int'),
(112,'originalFileName','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.docx','string'),
(112,'sourceSubmissionFileId','16','int'),
(112,'submissionFileId','17','int'),
(112,'submissionId','2','int'),
(112,'username','managingeditor_femind','string'),
(113,'fileId','8','int'),
(113,'fileStage','11','int'),
(113,'name','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.docx','string'),
(113,'submissionFileId','17','int'),
(113,'submissionId','2','int'),
(113,'username','managingeditor_femind','string'),
(114,'name','Najwa Alifa','string'),
(114,'userGroupName','Section editor','string'),
(114,'username','sectioneditor_femind','string'),
(115,'decision','Send to Review','string'),
(115,'editorName','Istia Arinda','string'),
(115,'submissionId','5','int'),
(116,'reviewAssignmentId','3','string'),
(116,'reviewerName','Dr. Wenty Marina Minza, S.PSi., M.A.','string'),
(116,'round','1','int'),
(116,'stageId','3','int'),
(116,'submissionId','5','int'),
(117,'reviewAssignmentId','4','string'),
(117,'reviewerName','Prof. Dr. Elizabeth Kristi Poerwandari, M.Hum.','string'),
(117,'round','1','int'),
(117,'stageId','3','int'),
(117,'submissionId','5','int'),
(118,'name','Najwa Alifa','string'),
(118,'userGroupName','Section editor','string'),
(118,'username','sectioneditor_femind','string'),
(119,'decision','Send to Review','string'),
(119,'editorName','Istia Arinda','string'),
(119,'submissionId','6','int'),
(120,'fileId','12','int'),
(120,'fileStage','4','int'),
(120,'originalFileName','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.docx','string'),
(120,'sourceSubmissionFileId','13','int'),
(120,'submissionFileId','18','int'),
(120,'submissionId','6','int'),
(120,'username','managingeditor_femind','string'),
(121,'fileId','12','int'),
(121,'fileStage','4','int'),
(121,'name','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.docx','string'),
(121,'submissionFileId','18','int'),
(121,'submissionId','6','int'),
(121,'username','managingeditor_femind','string'),
(122,'reviewAssignmentId','5','string'),
(122,'reviewerName','Dr. Wenty Marina Minza, S.PSi., M.A.','string'),
(122,'round','1','int'),
(122,'stageId','3','int'),
(122,'submissionId','6','int'),
(123,'reviewAssignmentId','6','string'),
(123,'reviewerName','Prof. Dr. Elizabeth Kristi Poerwandari, M.Hum.','string'),
(123,'round','1','int'),
(123,'stageId','3','int'),
(123,'submissionId','6','int'),
(124,'reviewAssignmentId','4','int'),
(124,'reviewerName','Prof. Dr. Elizabeth Kristi Poerwandari, M.Hum.','string'),
(124,'round','1','int'),
(124,'submissionId','5','int'),
(125,'reviewAssignmentId','4','int'),
(125,'reviewerName','Prof. Dr. Elizabeth Kristi Poerwandari, M.Hum.','string'),
(125,'round','1','int'),
(125,'submissionId','5','int'),
(126,'reviewAssignmentId','6','int'),
(126,'reviewerName','Prof. Dr. Elizabeth Kristi Poerwandari, M.Hum.','string'),
(126,'round','1','int'),
(126,'submissionId','6','int'),
(127,'reviewAssignmentId','6','int'),
(127,'reviewerName','Prof. Dr. Elizabeth Kristi Poerwandari, M.Hum.','string'),
(127,'round','1','int'),
(127,'submissionId','6','int'),
(128,'reviewAssignmentId','3','int'),
(128,'reviewerName','Dr. Wenty Marina Minza, S.PSi., M.A.','string'),
(128,'round','1','int'),
(128,'submissionId','5','int'),
(129,'reviewAssignmentId','3','int'),
(129,'reviewerName','Dr. Wenty Marina Minza, S.PSi., M.A.','string'),
(129,'round','1','int'),
(129,'submissionId','5','int'),
(130,'reviewAssignmentId','5','int'),
(130,'reviewerName','Dr. Wenty Marina Minza, S.PSi., M.A.','string'),
(130,'round','1','int'),
(130,'submissionId','6','int'),
(131,'reviewAssignmentId','5','int'),
(131,'reviewerName','Dr. Wenty Marina Minza, S.PSi., M.A.','string'),
(131,'round','1','int'),
(131,'submissionId','6','int'),
(132,'decision','Accept Submission','string'),
(132,'editorName','Istia Arinda','string'),
(132,'submissionId','5','int'),
(133,'decision','Accept Submission','string'),
(133,'editorName','Istia Arinda','string'),
(133,'submissionId','6','int'),
(134,'decision','Send To Production','string'),
(134,'editorName','Istia Arinda','string'),
(134,'submissionId','6','int'),
(135,'decision','Send To Production','string'),
(135,'editorName','Istia Arinda','string'),
(135,'submissionId','6','int'),
(136,'name','Nisa Aura','string'),
(136,'userGroupName','Layout Editor','string'),
(136,'username','layout_femind','string'),
(137,'decision','Send To Production','string'),
(137,'editorName','Istia Arinda','string'),
(137,'submissionId','5','int'),
(138,'name','Nisa Aura','string'),
(138,'userGroupName','Layout Editor','string'),
(138,'username','layout_femind','string'),
(139,'fileStage','11','int'),
(139,'sourceSubmissionFileId',NULL,'string'),
(139,'submissionFileId','6','int'),
(139,'submissionId','1','int'),
(139,'username','layout_femind','string'),
(140,'fileId','13','int'),
(140,'fileStage','11','int'),
(140,'originalFileName','Nira Amalia.pdf','string'),
(140,'sourceSubmissionFileId',NULL,'string'),
(140,'submissionFileId','19','int'),
(140,'submissionId','1','int'),
(140,'username','layout_femind','string'),
(141,'fileId','13','int'),
(141,'fileStage','11','int'),
(141,'name','Nira Amalia.pdf','string'),
(141,'submissionFileId','19','int'),
(141,'submissionId','1','int'),
(141,'username','layout_femind','string'),
(142,'fileId','13','int'),
(142,'fileStage','11','int'),
(142,'originalFileName','Nira Amalia.pdf','string'),
(142,'sourceSubmissionFileId',NULL,'string'),
(142,'submissionFileId','19','int'),
(142,'submissionId','1','int'),
(142,'username','layout_femind','string'),
(143,'fileId','13','int'),
(143,'fileStage','11','int'),
(143,'name','Nira Amalia.pdf','string'),
(143,'originalFileName','Nira Amalia.pdf','string'),
(143,'sourceSubmissionFileId',NULL,'string'),
(143,'submissionFileId','19','int'),
(143,'submissionId','1','int'),
(143,'username','layout_femind','string'),
(144,'fileId','14','int'),
(144,'fileStage','11','int'),
(144,'originalFileName','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.pdf','string'),
(144,'sourceSubmissionFileId','16','int'),
(144,'submissionFileId','17','int'),
(144,'submissionId','2','int'),
(144,'username','layout_femind','string'),
(145,'fileId','14','int'),
(145,'fileStage','11','int'),
(145,'name','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.pdf','string'),
(145,'originalFileName','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.pdf','string'),
(145,'sourceSubmissionFileId','16','int'),
(145,'submissionFileId','17','int'),
(145,'submissionId','2','int'),
(145,'username','layout_femind','string'),
(146,'fileId','14','int'),
(146,'fileStage','11','int'),
(146,'originalFileName','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.pdf','string'),
(146,'sourceSubmissionFileId','16','int'),
(146,'submissionFileId','17','int'),
(146,'submissionId','2','int'),
(146,'username','layout_femind','string'),
(147,'fileId','14','int'),
(147,'fileStage','11','int'),
(147,'name','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.pdf','string'),
(147,'originalFileName','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.pdf','string'),
(147,'sourceSubmissionFileId','16','int'),
(147,'submissionFileId','17','int'),
(147,'submissionId','2','int'),
(147,'username','layout_femind','string'),
(148,'fileId','15','int'),
(148,'fileStage','11','int'),
(148,'originalFileName','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(148,'sourceSubmissionFileId',NULL,'string'),
(148,'submissionFileId','20','int'),
(148,'submissionId','3','int'),
(148,'username','layout_femind','string'),
(149,'fileId','15','int'),
(149,'fileStage','11','int'),
(149,'name','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(149,'submissionFileId','20','int'),
(149,'submissionId','3','int'),
(149,'username','layout_femind','string'),
(150,'fileId','15','int'),
(150,'fileStage','11','int'),
(150,'originalFileName','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(150,'sourceSubmissionFileId',NULL,'string'),
(150,'submissionFileId','20','int'),
(150,'submissionId','3','int'),
(150,'username','layout_femind','string'),
(151,'fileId','15','int'),
(151,'fileStage','11','int'),
(151,'name','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(151,'originalFileName','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(151,'sourceSubmissionFileId',NULL,'string'),
(151,'submissionFileId','20','int'),
(151,'submissionId','3','int'),
(151,'username','layout_femind','string'),
(152,'fileId','16','int'),
(152,'fileStage','11','int'),
(152,'originalFileName','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.pdf','string'),
(152,'sourceSubmissionFileId','14','int'),
(152,'submissionFileId','15','int'),
(152,'submissionId','4','int'),
(152,'username','layout_femind','string'),
(153,'fileId','16','int'),
(153,'fileStage','11','int'),
(153,'name','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.pdf','string'),
(153,'originalFileName','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.pdf','string'),
(153,'sourceSubmissionFileId','14','int'),
(153,'submissionFileId','15','int'),
(153,'submissionId','4','int'),
(153,'username','layout_femind','string'),
(154,'fileStage','11','int'),
(154,'sourceSubmissionFileId','14','int'),
(154,'submissionFileId','15','int'),
(154,'submissionId','4','int'),
(154,'username','layout_femind','string'),
(155,'fileId','17','int'),
(155,'fileStage','11','int'),
(155,'originalFileName','Galley_Artikel_4_Arunika_Perceived_Social_Support.pdf','string'),
(155,'sourceSubmissionFileId',NULL,'string'),
(155,'submissionFileId','21','int'),
(155,'submissionId','4','int'),
(155,'username','layout_femind','string'),
(156,'fileId','17','int'),
(156,'fileStage','11','int'),
(156,'name','Galley_Artikel_4_Arunika_Perceived_Social_Support.pdf','string'),
(156,'submissionFileId','21','int'),
(156,'submissionId','4','int'),
(156,'username','layout_femind','string'),
(157,'fileId','17','int'),
(157,'fileStage','11','int'),
(157,'originalFileName','Galley_Artikel_4_Arunika_Perceived_Social_Support.pdf','string'),
(157,'sourceSubmissionFileId',NULL,'string'),
(157,'submissionFileId','21','int'),
(157,'submissionId','4','int'),
(157,'username','layout_femind','string'),
(158,'fileId','17','int'),
(158,'fileStage','11','int'),
(158,'name','Galley_Artikel_4_Arunika_Perceived_Social_Support.pdf','string'),
(158,'originalFileName','Galley_Artikel_4_Arunika_Perceived_Social_Support.pdf','string'),
(158,'sourceSubmissionFileId',NULL,'string'),
(158,'submissionFileId','21','int'),
(158,'submissionId','4','int'),
(158,'username','layout_femind','string'),
(159,'fileId','18','int'),
(159,'fileStage','11','int'),
(159,'originalFileName','Galley_Artikel_5_Amara_Glass_Ceiling.pdf','string'),
(159,'sourceSubmissionFileId',NULL,'string'),
(159,'submissionFileId','22','int'),
(159,'submissionId','5','int'),
(159,'username','layout_femind','string'),
(160,'fileId','18','int'),
(160,'fileStage','11','int'),
(160,'name','Galley_Artikel_5_Amara_Glass_Ceiling.pdf','string'),
(160,'submissionFileId','22','int'),
(160,'submissionId','5','int'),
(160,'username','layout_femind','string'),
(161,'fileId','18','int'),
(161,'fileStage','11','int'),
(161,'originalFileName','Galley_Artikel_5_Amara_Glass_Ceiling.pdf','string'),
(161,'sourceSubmissionFileId',NULL,'string'),
(161,'submissionFileId','22','int'),
(161,'submissionId','5','int'),
(161,'username','layout_femind','string'),
(162,'fileId','18','int'),
(162,'fileStage','11','int'),
(162,'name','Galley_Artikel_5_Amara_Glass_Ceiling.pdf','string'),
(162,'originalFileName','Galley_Artikel_5_Amara_Glass_Ceiling.pdf','string'),
(162,'sourceSubmissionFileId',NULL,'string'),
(162,'submissionFileId','22','int'),
(162,'submissionId','5','int'),
(162,'username','layout_femind','string'),
(163,'fileId','19','int'),
(163,'fileStage','11','int'),
(163,'originalFileName','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.pdf','string'),
(163,'sourceSubmissionFileId',NULL,'string'),
(163,'submissionFileId','23','int'),
(163,'submissionId','6','int'),
(163,'username','layout_femind','string'),
(164,'fileId','19','int'),
(164,'fileStage','11','int'),
(164,'name','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.pdf','string'),
(164,'submissionFileId','23','int'),
(164,'submissionId','6','int'),
(164,'username','layout_femind','string'),
(165,'fileId','19','int'),
(165,'fileStage','11','int'),
(165,'originalFileName','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.pdf','string'),
(165,'sourceSubmissionFileId',NULL,'string'),
(165,'submissionFileId','23','int'),
(165,'submissionId','6','int'),
(165,'username','layout_femind','string'),
(166,'fileId','19','int'),
(166,'fileStage','11','int'),
(166,'name','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.pdf','string'),
(166,'originalFileName','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.pdf','string'),
(166,'sourceSubmissionFileId',NULL,'string'),
(166,'submissionFileId','23','int'),
(166,'submissionId','6','int'),
(166,'username','layout_femind','string'),
(169,'fileId','20','int'),
(169,'fileStage','10','int'),
(169,'originalFileName','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.pdf','string'),
(169,'sourceSubmissionFileId',NULL,'string'),
(169,'submissionFileId','24','int'),
(169,'submissionId','2','int'),
(169,'username','journalmanager_femind','string'),
(170,'fileId','20','int'),
(170,'fileStage','10','int'),
(170,'name','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.pdf','string'),
(170,'submissionFileId','24','int'),
(170,'submissionId','2','int'),
(170,'username','journalmanager_femind','string'),
(171,'fileId','20','int'),
(171,'fileStage','10','int'),
(171,'originalFileName','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.pdf','string'),
(171,'sourceSubmissionFileId',NULL,'string'),
(171,'submissionFileId','24','int'),
(171,'submissionId','2','int'),
(171,'username','journalmanager_femind','string'),
(172,'fileId','20','int'),
(172,'fileStage','10','int'),
(172,'name','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.pdf','string'),
(172,'originalFileName','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.pdf','string'),
(172,'sourceSubmissionFileId',NULL,'string'),
(172,'submissionFileId','24','int'),
(172,'submissionId','2','int'),
(172,'username','journalmanager_femind','string'),
(178,'fileId','21','int'),
(178,'fileStage','10','int'),
(178,'originalFileName','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(178,'sourceSubmissionFileId',NULL,'string'),
(178,'submissionFileId','25','int'),
(178,'submissionId','3','int'),
(178,'username','journalmanager_femind','string'),
(179,'fileId','21','int'),
(179,'fileStage','10','int'),
(179,'name','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(179,'submissionFileId','25','int'),
(179,'submissionId','3','int'),
(179,'username','journalmanager_femind','string'),
(180,'fileId','21','int'),
(180,'fileStage','10','int'),
(180,'originalFileName','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(180,'sourceSubmissionFileId',NULL,'string'),
(180,'submissionFileId','25','int'),
(180,'submissionId','3','int'),
(180,'username','journalmanager_femind','string'),
(181,'fileId','21','int'),
(181,'fileStage','10','int'),
(181,'name','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(181,'originalFileName','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(181,'sourceSubmissionFileId',NULL,'string'),
(181,'submissionFileId','25','int'),
(181,'submissionId','3','int'),
(181,'username','journalmanager_femind','string'),
(185,'fileId','22','int'),
(185,'fileStage','10','int'),
(185,'originalFileName','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(185,'sourceSubmissionFileId',NULL,'string'),
(185,'submissionFileId','26','int'),
(185,'submissionId','4','int'),
(185,'username','journalmanager_femind','string'),
(186,'fileId','22','int'),
(186,'fileStage','10','int'),
(186,'name','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(186,'submissionFileId','26','int'),
(186,'submissionId','4','int'),
(186,'username','journalmanager_femind','string'),
(187,'fileId','22','int'),
(187,'fileStage','10','int'),
(187,'originalFileName','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(187,'sourceSubmissionFileId',NULL,'string'),
(187,'submissionFileId','26','int'),
(187,'submissionId','4','int'),
(187,'username','journalmanager_femind','string'),
(188,'fileId','22','int'),
(188,'fileStage','10','int'),
(188,'name','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(188,'originalFileName','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(188,'sourceSubmissionFileId',NULL,'string'),
(188,'submissionFileId','26','int'),
(188,'submissionId','4','int'),
(188,'username','journalmanager_femind','string'),
(189,'fileStage','10','int'),
(189,'sourceSubmissionFileId',NULL,'string'),
(189,'submissionFileId','26','int'),
(189,'submissionId','4','int'),
(189,'username','journalmanager_femind','string'),
(190,'fileId','23','int'),
(190,'fileStage','10','int'),
(190,'originalFileName','Galley_Artikel_4_Arunika_Perceived_Social_Support.pdf','string'),
(190,'sourceSubmissionFileId',NULL,'string'),
(190,'submissionFileId','27','int'),
(190,'submissionId','4','int'),
(190,'username','journalmanager_femind','string'),
(191,'fileId','23','int'),
(191,'fileStage','10','int'),
(191,'name','Galley_Artikel_4_Arunika_Perceived_Social_Support.pdf','string'),
(191,'submissionFileId','27','int'),
(191,'submissionId','4','int'),
(191,'username','journalmanager_femind','string'),
(192,'fileId','23','int'),
(192,'fileStage','10','int'),
(192,'originalFileName','Galley_Artikel_4_Arunika_Perceived_Social_Support.pdf','string'),
(192,'sourceSubmissionFileId',NULL,'string'),
(192,'submissionFileId','27','int'),
(192,'submissionId','4','int'),
(192,'username','journalmanager_femind','string'),
(193,'fileId','23','int'),
(193,'fileStage','10','int'),
(193,'name','Galley_Artikel_4_Arunika_Perceived_Social_Support.pdf','string'),
(193,'originalFileName','Galley_Artikel_4_Arunika_Perceived_Social_Support.pdf','string'),
(193,'sourceSubmissionFileId',NULL,'string'),
(193,'submissionFileId','27','int'),
(193,'submissionId','4','int'),
(193,'username','journalmanager_femind','string'),
(197,'fileId','24','int'),
(197,'fileStage','10','int'),
(197,'originalFileName','Galley_Artikel_5_Amara_Glass_Ceiling.pdf','string'),
(197,'sourceSubmissionFileId',NULL,'string'),
(197,'submissionFileId','28','int'),
(197,'submissionId','5','int'),
(197,'username','journalmanager_femind','string'),
(198,'fileId','24','int'),
(198,'fileStage','10','int'),
(198,'name','Galley_Artikel_5_Amara_Glass_Ceiling.pdf','string'),
(198,'submissionFileId','28','int'),
(198,'submissionId','5','int'),
(198,'username','journalmanager_femind','string'),
(199,'fileId','24','int'),
(199,'fileStage','10','int'),
(199,'originalFileName','Galley_Artikel_5_Amara_Glass_Ceiling.pdf','string'),
(199,'sourceSubmissionFileId',NULL,'string'),
(199,'submissionFileId','28','int'),
(199,'submissionId','5','int'),
(199,'username','journalmanager_femind','string'),
(200,'fileId','24','int'),
(200,'fileStage','10','int'),
(200,'name','Galley_Artikel_5_Amara_Glass_Ceiling.pdf','string'),
(200,'originalFileName','Galley_Artikel_5_Amara_Glass_Ceiling.pdf','string'),
(200,'sourceSubmissionFileId',NULL,'string'),
(200,'submissionFileId','28','int'),
(200,'submissionId','5','int'),
(200,'username','journalmanager_femind','string'),
(204,'fileId','25','int'),
(204,'fileStage','10','int'),
(204,'originalFileName','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.pdf','string'),
(204,'sourceSubmissionFileId',NULL,'string'),
(204,'submissionFileId','29','int'),
(204,'submissionId','6','int'),
(204,'username','journalmanager_femind','string'),
(205,'fileId','25','int'),
(205,'fileStage','10','int'),
(205,'name','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.pdf','string'),
(205,'submissionFileId','29','int'),
(205,'submissionId','6','int'),
(205,'username','journalmanager_femind','string'),
(206,'fileId','25','int'),
(206,'fileStage','10','int'),
(206,'originalFileName','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.pdf','string'),
(206,'sourceSubmissionFileId',NULL,'string'),
(206,'submissionFileId','29','int'),
(206,'submissionId','6','int'),
(206,'username','journalmanager_femind','string'),
(207,'fileId','25','int'),
(207,'fileStage','10','int'),
(207,'name','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.pdf','string'),
(207,'originalFileName','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.pdf','string'),
(207,'sourceSubmissionFileId',NULL,'string'),
(207,'submissionFileId','29','int'),
(207,'submissionId','6','int'),
(207,'username','journalmanager_femind','string');
/*!40000 ALTER TABLE `event_log_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `files`
--

DROP TABLE IF EXISTS `files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `files` (
  `file_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `path` varchar(255) NOT NULL,
  `mimetype` varchar(255) NOT NULL,
  PRIMARY KEY (`file_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `files`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `files` WRITE;
/*!40000 ALTER TABLE `files` DISABLE KEYS */;
INSERT INTO `files` VALUES
(3,'journals/1/articles/1/6af580d538bfa.docx','application/vnd.openxmlformats-officedocument.wordprocessingml.document'),
(7,'journals/1/articles/1/6b0280ad51e5d.pdf','application/pdf'),
(8,'journals/1/articles/2/6b068c6723131.docx','application/vnd.openxmlformats-officedocument.wordprocessingml.document'),
(9,'journals/1/articles/3/6b0691b9b7424.docx','application/vnd.openxmlformats-officedocument.wordprocessingml.document'),
(10,'journals/1/articles/4/6b06952529e60.docx','application/vnd.openxmlformats-officedocument.wordprocessingml.document'),
(11,'journals/1/articles/5/6b0696b5ce0f4.docx','application/vnd.openxmlformats-officedocument.wordprocessingml.document'),
(12,'journals/1/articles/6/6b06988908901.docx','application/vnd.openxmlformats-officedocument.wordprocessingml.document'),
(13,'journals/1/articles/1/6b06ad09251ad.pdf','application/pdf'),
(14,'journals/1/articles/2/6b06ad45edbfe.pdf','application/pdf'),
(15,'journals/1/articles/3/6b06ad87722a0.pdf','application/pdf'),
(17,'journals/1/articles/4/6b06ae29c73ae.pdf','application/pdf'),
(18,'journals/1/articles/5/6b06ae4a05c10.pdf','application/pdf'),
(19,'journals/1/articles/6/6b06ae672f229.pdf','application/pdf'),
(20,'journals/1/articles/2/6b06b4aceba86.pdf','application/pdf'),
(21,'journals/1/articles/3/6b06b822330a2.pdf','application/pdf'),
(23,'journals/1/articles/4/6b06b8cd8f90c.pdf','application/pdf'),
(24,'journals/1/articles/5/6b06b9454d21b.pdf','application/pdf'),
(25,'journals/1/articles/6/6b06b9a6e3d6f.pdf','application/pdf');
/*!40000 ALTER TABLE `files` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `filter_groups`
--

DROP TABLE IF EXISTS `filter_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `filter_groups` (
  `filter_group_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `symbolic` varchar(255) DEFAULT NULL,
  `display_name` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `input_type` varchar(255) DEFAULT NULL,
  `output_type` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`filter_group_id`),
  UNIQUE KEY `filter_groups_symbolic` (`symbolic`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `filter_groups`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `filter_groups` WRITE;
/*!40000 ALTER TABLE `filter_groups` DISABLE KEYS */;
INSERT INTO `filter_groups` VALUES
(1,'article=>dc11','plugins.metadata.dc11.articleAdapter.displayName','plugins.metadata.dc11.articleAdapter.description','class::classes.submission.Submission','metadata::plugins.metadata.dc11.schema.Dc11Schema(ARTICLE)'),
(2,'issue=>crossref-xml','plugins.importexport.crossref.displayName','plugins.importexport.crossref.description','class::classes.issue.Issue[]','xml::schema(https://www.crossref.org/schemas/crossref4.3.6.xsd)'),
(3,'article=>crossref-xml','plugins.importexport.crossref.displayName','plugins.importexport.crossref.description','class::classes.submission.Submission[]','xml::schema(https://www.crossref.org/schemas/crossref4.3.6.xsd)'),
(4,'issue=>datacite-xml','plugins.importexport.datacite.displayName','plugins.importexport.datacite.description','class::classes.issue.Issue','xml::schema(http://schema.datacite.org/meta/kernel-4/metadata.xsd)'),
(5,'article=>datacite-xml','plugins.importexport.datacite.displayName','plugins.importexport.datacite.description','class::classes.submission.Submission','xml::schema(http://schema.datacite.org/meta/kernel-4/metadata.xsd)'),
(6,'galley=>datacite-xml','plugins.importexport.datacite.displayName','plugins.importexport.datacite.description','class::classes.article.ArticleGalley','xml::schema(http://schema.datacite.org/meta/kernel-4/metadata.xsd)'),
(7,'article=>doaj-xml','plugins.importexport.doaj.displayName','plugins.importexport.doaj.description','class::classes.submission.Submission[]','xml::schema(plugins/importexport/doaj/doajArticles.xsd)'),
(8,'article=>doaj-json','plugins.importexport.doaj.displayName','plugins.importexport.doaj.description','class::classes.submission.Submission','primitive::string'),
(9,'article=>native-xml','plugins.importexport.native.displayName','plugins.importexport.native.description','class::classes.submission.Submission[]','xml::schema(plugins/importexport/native/native.xsd)'),
(10,'native-xml=>article','plugins.importexport.native.displayName','plugins.importexport.native.description','xml::schema(plugins/importexport/native/native.xsd)','class::classes.submission.Submission[]'),
(11,'issue=>native-xml','plugins.importexport.native.displayName','plugins.importexport.native.description','class::classes.issue.Issue[]','xml::schema(plugins/importexport/native/native.xsd)'),
(12,'native-xml=>issue','plugins.importexport.native.displayName','plugins.importexport.native.description','xml::schema(plugins/importexport/native/native.xsd)','class::classes.issue.Issue[]'),
(13,'issuegalley=>native-xml','plugins.importexport.native.displayName','plugins.importexport.native.description','class::classes.issue.IssueGalley[]','xml::schema(plugins/importexport/native/native.xsd)'),
(14,'native-xml=>issuegalley','plugins.importexport.native.displayName','plugins.importexport.native.description','xml::schema(plugins/importexport/native/native.xsd)','class::classes.issue.IssueGalley[]'),
(15,'author=>native-xml','plugins.importexport.native.displayName','plugins.importexport.native.description','class::classes.article.Author[]','xml::schema(plugins/importexport/native/native.xsd)'),
(16,'native-xml=>author','plugins.importexport.native.displayName','plugins.importexport.native.description','xml::schema(plugins/importexport/native/native.xsd)','class::classes.article.Author[]'),
(17,'SubmissionFile=>native-xml','plugins.importexport.native.displayName','plugins.importexport.native.description','class::lib.pkp.classes.submission.SubmissionFile','xml::schema(plugins/importexport/native/native.xsd)'),
(18,'native-xml=>SubmissionFile','plugins.importexport.native.displayName','plugins.importexport.native.description','xml::schema(plugins/importexport/native/native.xsd)','class::lib.pkp.classes.submission.SubmissionFile'),
(19,'article-galley=>native-xml','plugins.importexport.native.displayName','plugins.importexport.native.description','class::classes.article.ArticleGalley','xml::schema(plugins/importexport/native/native.xsd)'),
(20,'native-xml=>ArticleGalley','plugins.importexport.native.displayName','plugins.importexport.native.description','xml::schema(plugins/importexport/native/native.xsd)','class::classes.article.ArticleGalley[]'),
(21,'publication=>native-xml','plugins.importexport.native.displayName','plugins.importexport.native.description','class::classes.publication.Publication','xml::schema(plugins/importexport/native/native.xsd)'),
(22,'native-xml=>Publication','plugins.importexport.native.displayName','plugins.importexport.native.description','xml::schema(plugins/importexport/native/native.xsd)','class::classes.publication.Publication'),
(23,'article=>pubmed-xml','plugins.importexport.pubmed.displayName','plugins.importexport.pubmed.description','class::classes.submission.Submission[]','xml::dtd'),
(24,'user=>user-xml','plugins.importexport.users.displayName','plugins.importexport.users.description','class::lib.pkp.classes.user.User[]','xml::schema(lib/pkp/plugins/importexport/users/pkp-users.xsd)'),
(25,'user-xml=>user','plugins.importexport.users.displayName','plugins.importexport.users.description','xml::schema(lib/pkp/plugins/importexport/users/pkp-users.xsd)','class::classes.users.User[]'),
(26,'usergroup=>user-xml','plugins.importexport.users.displayName','plugins.importexport.users.description','class::lib.pkp.classes.security.UserGroup[]','xml::schema(lib/pkp/plugins/importexport/users/pkp-users.xsd)'),
(27,'user-xml=>usergroup','plugins.importexport.native.displayName','plugins.importexport.native.description','xml::schema(lib/pkp/plugins/importexport/users/pkp-users.xsd)','class::lib.pkp.classes.security.UserGroup[]');
/*!40000 ALTER TABLE `filter_groups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `filter_settings`
--

DROP TABLE IF EXISTS `filter_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `filter_settings` (
  `filter_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL,
  UNIQUE KEY `filter_settings_pkey` (`filter_id`,`locale`,`setting_name`),
  KEY `filter_settings_id` (`filter_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `filter_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `filter_settings` WRITE;
/*!40000 ALTER TABLE `filter_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `filter_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `filters`
--

DROP TABLE IF EXISTS `filters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `filters` (
  `filter_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `filter_group_id` bigint(20) NOT NULL DEFAULT 0,
  `context_id` bigint(20) NOT NULL DEFAULT 0,
  `display_name` varchar(255) DEFAULT NULL,
  `class_name` varchar(255) DEFAULT NULL,
  `is_template` smallint(6) NOT NULL DEFAULT 0,
  `parent_filter_id` bigint(20) NOT NULL DEFAULT 0,
  `seq` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`filter_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `filters`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `filters` WRITE;
/*!40000 ALTER TABLE `filters` DISABLE KEYS */;
INSERT INTO `filters` VALUES
(1,1,0,'Extract metadata from a(n) Submission','plugins.metadata.dc11.filter.Dc11SchemaArticleAdapter',0,0,0),
(2,2,0,'Crossref XML issue export','plugins.importexport.crossref.filter.IssueCrossrefXmlFilter',0,0,0),
(3,3,0,'Crossref XML issue export','plugins.importexport.crossref.filter.ArticleCrossrefXmlFilter',0,0,0),
(4,4,0,'DataCite XML export','plugins.importexport.datacite.filter.DataciteXmlFilter',0,0,0),
(5,5,0,'DataCite XML export','plugins.importexport.datacite.filter.DataciteXmlFilter',0,0,0),
(6,6,0,'DataCite XML export','plugins.importexport.datacite.filter.DataciteXmlFilter',0,0,0),
(7,7,0,'DOAJ XML export','plugins.importexport.doaj.filter.DOAJXmlFilter',0,0,0),
(8,8,0,'DOAJ JSON export','plugins.importexport.doaj.filter.DOAJJsonFilter',0,0,0),
(9,9,0,'Native XML submission export','plugins.importexport.native.filter.ArticleNativeXmlFilter',0,0,0),
(10,10,0,'Native XML submission import','plugins.importexport.native.filter.NativeXmlArticleFilter',0,0,0),
(11,11,0,'Native XML issue export','plugins.importexport.native.filter.IssueNativeXmlFilter',0,0,0),
(12,12,0,'Native XML issue import','plugins.importexport.native.filter.NativeXmlIssueFilter',0,0,0),
(13,13,0,'Native XML issue galley export','plugins.importexport.native.filter.IssueGalleyNativeXmlFilter',0,0,0),
(14,14,0,'Native XML issue galley import','plugins.importexport.native.filter.NativeXmlIssueGalleyFilter',0,0,0),
(15,15,0,'Native XML author export','plugins.importexport.native.filter.AuthorNativeXmlFilter',0,0,0),
(16,16,0,'Native XML author import','plugins.importexport.native.filter.NativeXmlAuthorFilter',0,0,0),
(17,18,0,'Native XML submission file import','plugins.importexport.native.filter.NativeXmlArticleFileFilter',0,0,0),
(18,17,0,'Native XML submission file export','lib.pkp.plugins.importexport.native.filter.SubmissionFileNativeXmlFilter',0,0,0),
(19,19,0,'Native XML representation export','plugins.importexport.native.filter.ArticleGalleyNativeXmlFilter',0,0,0),
(20,20,0,'Native XML representation import','plugins.importexport.native.filter.NativeXmlArticleGalleyFilter',0,0,0),
(21,21,0,'Native XML Publication export','plugins.importexport.native.filter.PublicationNativeXmlFilter',0,0,0),
(22,22,0,'Native XML publication import','plugins.importexport.native.filter.NativeXmlPublicationFilter',0,0,0),
(23,23,0,'ArticlePubMedXmlFilter','plugins.importexport.pubmed.filter.ArticlePubMedXmlFilter',0,0,0),
(24,24,0,'User XML user export','lib.pkp.plugins.importexport.users.filter.PKPUserUserXmlFilter',0,0,0),
(25,25,0,'User XML user import','lib.pkp.plugins.importexport.users.filter.UserXmlPKPUserFilter',0,0,0),
(26,26,0,'Native XML user group export','lib.pkp.plugins.importexport.users.filter.UserGroupNativeXmlFilter',0,0,0),
(27,27,0,'Native XML user group import','lib.pkp.plugins.importexport.users.filter.NativeXmlUserGroupFilter',0,0,0);
/*!40000 ALTER TABLE `filters` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `genre_settings`
--

DROP TABLE IF EXISTS `genre_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `genre_settings` (
  `genre_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL COMMENT '(bool|int|float|string|object)',
  UNIQUE KEY `genre_settings_pkey` (`genre_id`,`locale`,`setting_name`),
  KEY `genre_settings_genre_id` (`genre_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `genre_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `genre_settings` WRITE;
/*!40000 ALTER TABLE `genre_settings` DISABLE KEYS */;
INSERT INTO `genre_settings` VALUES
(1,'en_US','name','Article Text','string'),
(1,'id_ID','name','File Utama Naskah','string'),
(2,'en_US','name','Research Instrument','string'),
(2,'id_ID','name','Instrumen Penelitian','string'),
(3,'en_US','name','Research Materials','string'),
(3,'id_ID','name','Bahan Penelitian','string'),
(4,'en_US','name','Research Results','string'),
(4,'id_ID','name','Hasil Penelitian','string'),
(5,'en_US','name','Transcripts','string'),
(5,'id_ID','name','Transkrip','string'),
(6,'en_US','name','Data Analysis','string'),
(6,'id_ID','name','Analisis Data','string'),
(7,'en_US','name','Data Set','string'),
(7,'id_ID','name','Data Set','string'),
(8,'en_US','name','Source Texts','string'),
(8,'id_ID','name','Teks Sumber','string'),
(9,'en_US','name','Multimedia','string'),
(9,'id_ID','name','Multimedia','string'),
(10,'en_US','name','Image','string'),
(10,'id_ID','name','Gambar','string'),
(11,'en_US','name','HTML Stylesheet','string'),
(11,'id_ID','name','HTML StyleSheet','string'),
(12,'en_US','name','Other','string'),
(12,'id_ID','name','Lainnya','string');
/*!40000 ALTER TABLE `genre_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `genres`
--

DROP TABLE IF EXISTS `genres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `genres` (
  `genre_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `context_id` bigint(20) NOT NULL,
  `seq` bigint(20) NOT NULL,
  `enabled` smallint(6) NOT NULL DEFAULT 1,
  `category` bigint(20) NOT NULL DEFAULT 1,
  `dependent` smallint(6) NOT NULL DEFAULT 0,
  `supplementary` smallint(6) NOT NULL DEFAULT 0,
  `entry_key` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`genre_id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `genres`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `genres` WRITE;
/*!40000 ALTER TABLE `genres` DISABLE KEYS */;
INSERT INTO `genres` VALUES
(1,1,0,1,1,0,0,'SUBMISSION'),
(2,1,1,1,3,0,1,'RESEARCHINSTRUMENT'),
(3,1,2,1,3,0,1,'RESEARCHMATERIALS'),
(4,1,3,1,3,0,1,'RESEARCHRESULTS'),
(5,1,4,1,3,0,1,'TRANSCRIPTS'),
(6,1,5,1,3,0,1,'DATAANALYSIS'),
(7,1,6,1,3,0,1,'DATASET'),
(8,1,7,1,3,0,1,'SOURCETEXTS'),
(9,1,8,1,1,1,1,'MULTIMEDIA'),
(10,1,9,1,2,1,0,'IMAGE'),
(11,1,10,1,1,1,0,'STYLE'),
(12,1,11,1,3,0,1,'OTHER');
/*!40000 ALTER TABLE `genres` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `institutional_subscription_ip`
--

DROP TABLE IF EXISTS `institutional_subscription_ip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `institutional_subscription_ip` (
  `institutional_subscription_ip_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `subscription_id` bigint(20) NOT NULL,
  `ip_string` varchar(40) NOT NULL,
  `ip_start` bigint(20) NOT NULL,
  `ip_end` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`institutional_subscription_ip_id`),
  KEY `institutional_subscription_ip_subscription_id` (`subscription_id`),
  KEY `institutional_subscription_ip_start` (`ip_start`),
  KEY `institutional_subscription_ip_end` (`ip_end`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `institutional_subscription_ip`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `institutional_subscription_ip` WRITE;
/*!40000 ALTER TABLE `institutional_subscription_ip` DISABLE KEYS */;
/*!40000 ALTER TABLE `institutional_subscription_ip` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `institutional_subscriptions`
--

DROP TABLE IF EXISTS `institutional_subscriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `institutional_subscriptions` (
  `institutional_subscription_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `subscription_id` bigint(20) NOT NULL,
  `institution_name` varchar(255) NOT NULL,
  `mailing_address` varchar(255) DEFAULT NULL,
  `domain` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`institutional_subscription_id`),
  KEY `institutional_subscriptions_subscription_id` (`subscription_id`),
  KEY `institutional_subscriptions_domain` (`domain`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `institutional_subscriptions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `institutional_subscriptions` WRITE;
/*!40000 ALTER TABLE `institutional_subscriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `institutional_subscriptions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `issue_files`
--

DROP TABLE IF EXISTS `issue_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `issue_files` (
  `file_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `issue_id` bigint(20) NOT NULL,
  `file_name` varchar(90) NOT NULL,
  `file_type` varchar(255) NOT NULL,
  `file_size` bigint(20) NOT NULL,
  `content_type` bigint(20) NOT NULL,
  `original_file_name` varchar(127) DEFAULT NULL,
  `date_uploaded` datetime NOT NULL,
  `date_modified` datetime NOT NULL,
  PRIMARY KEY (`file_id`),
  KEY `issue_files_issue_id` (`issue_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `issue_files`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `issue_files` WRITE;
/*!40000 ALTER TABLE `issue_files` DISABLE KEYS */;
/*!40000 ALTER TABLE `issue_files` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `issue_galley_settings`
--

DROP TABLE IF EXISTS `issue_galley_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `issue_galley_settings` (
  `galley_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL COMMENT '(bool|int|float|string|object)',
  UNIQUE KEY `issue_galley_settings_pkey` (`galley_id`,`locale`,`setting_name`),
  KEY `issue_galley_settings_galley_id` (`galley_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `issue_galley_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `issue_galley_settings` WRITE;
/*!40000 ALTER TABLE `issue_galley_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `issue_galley_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `issue_galleys`
--

DROP TABLE IF EXISTS `issue_galleys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `issue_galleys` (
  `galley_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `locale` varchar(14) DEFAULT NULL,
  `issue_id` bigint(20) NOT NULL,
  `file_id` bigint(20) NOT NULL,
  `label` varchar(32) DEFAULT NULL,
  `seq` double(8,2) NOT NULL DEFAULT 0.00,
  `url_path` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`galley_id`),
  KEY `issue_galleys_issue_id` (`issue_id`),
  KEY `issue_galleys_url_path` (`url_path`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `issue_galleys`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `issue_galleys` WRITE;
/*!40000 ALTER TABLE `issue_galleys` DISABLE KEYS */;
/*!40000 ALTER TABLE `issue_galleys` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `issue_settings`
--

DROP TABLE IF EXISTS `issue_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `issue_settings` (
  `issue_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL,
  UNIQUE KEY `issue_settings_pkey` (`issue_id`,`locale`,`setting_name`),
  KEY `issue_settings_issue_id` (`issue_id`),
  KEY `issue_settings_name_value` (`setting_name`(50),`setting_value`(150))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `issue_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `issue_settings` WRITE;
/*!40000 ALTER TABLE `issue_settings` DISABLE KEYS */;
INSERT INTO `issue_settings` VALUES
(1,'en_US','coverImage','cover_issue_1_en_US.png','string'),
(1,'en_US','coverImageAltText','','string'),
(1,'en_US','description','<p><strong>Volume 1, Number 1 (November 2026)</strong> of <em>The Femind: Journal of Psychology of Women and Gender</em> (e-ISSN: 2337-4845 | p-ISSN: 2620-7486) presents six peer-reviewed scholarly articles examining social-psychological barriers for women in the workplace, psychological recovery from gender-based violence, postpartum self-acceptance and body image, perceived social support among working mothers, glass ceiling determinants in public service, and gender stereotypes in women\'s self-concept.</p>','string'),
(1,'en_US','title','Inaugural Edition: Women, Gender Identity, and Psychological Well-Being','string'),
(1,'id_ID','description','<p><strong>Volume 1, Nomor 1 (November 2026)</strong> dari <em>The Femind: Journal of Psychology of Women and Gender</em> (e-ISSN: 2337-4845 | p-ISSN: 2620-7486) menyajikan enam artikel ilmiah terelaah sejawat yang mengkaji hambatan psikologis sosial perempuan di tempat kerja, intervensi psikologis penyintas kekerasan, penerimaan diri dan citra tubuh pascamelahirkan, dukungan sosial ibu bekerja, efek glass ceiling pada ASN perempuan, serta stereotip gender terhadap konsep diri perempuan.</p>','string'),
(1,'id_ID','title','Edisi Perdana: Perempuan, Identitas Gender, dan Kesejahteraan Psikologis','string');
/*!40000 ALTER TABLE `issue_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `issues`
--

DROP TABLE IF EXISTS `issues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `issues` (
  `issue_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `journal_id` bigint(20) NOT NULL,
  `volume` smallint(6) DEFAULT NULL,
  `number` varchar(40) DEFAULT NULL,
  `year` smallint(6) DEFAULT NULL,
  `published` smallint(6) NOT NULL DEFAULT 0,
  `current` smallint(6) NOT NULL DEFAULT 0,
  `date_published` datetime DEFAULT NULL,
  `date_notified` datetime DEFAULT NULL,
  `last_modified` datetime DEFAULT NULL,
  `access_status` smallint(6) NOT NULL DEFAULT 1,
  `open_access_date` datetime DEFAULT NULL,
  `show_volume` smallint(6) NOT NULL DEFAULT 0,
  `show_number` smallint(6) NOT NULL DEFAULT 0,
  `show_year` smallint(6) NOT NULL DEFAULT 0,
  `show_title` smallint(6) NOT NULL DEFAULT 0,
  `style_file_name` varchar(90) DEFAULT NULL,
  `original_style_file_name` varchar(255) DEFAULT NULL,
  `url_path` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`issue_id`),
  KEY `issues_journal_id` (`journal_id`),
  KEY `issues_url_path` (`url_path`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `issues`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `issues` WRITE;
/*!40000 ALTER TABLE `issues` DISABLE KEYS */;
INSERT INTO `issues` VALUES
(1,1,1,'1',2026,1,1,'2026-11-22 00:00:00',NULL,'2026-11-25 11:23:49',1,NULL,1,1,1,1,NULL,NULL,'');
/*!40000 ALTER TABLE `issues` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `item_views`
--

DROP TABLE IF EXISTS `item_views`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_views` (
  `assoc_type` bigint(20) NOT NULL,
  `assoc_id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `date_last_viewed` datetime DEFAULT NULL,
  UNIQUE KEY `item_views_pkey` (`assoc_type`,`assoc_id`,`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_views`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `item_views` WRITE;
/*!40000 ALTER TABLE `item_views` DISABLE KEYS */;
INSERT INTO `item_views` VALUES
(516,1,3,'2026-11-20 06:59:07'),
(516,2,3,'2026-11-20 06:59:14');
/*!40000 ALTER TABLE `item_views` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_reserved_at_index` (`queue`,`reserved_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `journal_settings`
--

DROP TABLE IF EXISTS `journal_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `journal_settings` (
  `journal_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` mediumtext DEFAULT NULL,
  `setting_type` varchar(6) DEFAULT NULL,
  UNIQUE KEY `journal_settings_pkey` (`journal_id`,`locale`,`setting_name`),
  KEY `journal_settings_journal_id` (`journal_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `journal_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `journal_settings` WRITE;
/*!40000 ALTER TABLE `journal_settings` DISABLE KEYS */;
INSERT INTO `journal_settings` VALUES
(1,'','agencies','request',NULL),
(1,'','citations','request','string'),
(1,'','contactEmail','rayatania952@gmail.com','string'),
(1,'','contactName','Natania Raya Fauzi (Journal Manager)','string'),
(1,'','contactPhone','+62 21 7270004','string'),
(1,'','copyrightHolderType','author',NULL),
(1,'','copyrightYearBasis','issue',NULL),
(1,'','coverage','request',NULL),
(1,'','defaultReviewMode','2',NULL),
(1,'','disableSubmissions','0',NULL),
(1,'','disciplines','request','string'),
(1,'','emailSignature','<br/>________________________________________________________________________<br/><a href=\"http://localhost/thefemind_ojs/index.php/thefemind\">The Femind: Journal of Psychology of Women and Gender</a> (e-ISSN: 2337-4845 | p-ISSN: 2620-7486)','string'),
(1,'','enableAnnouncements','1',NULL),
(1,'','enableClockss','1','bool'),
(1,'','enableLockss','1','bool'),
(1,'','enableOai','1',NULL),
(1,'','enablePublisherId','[]',NULL),
(1,'','itemsPerPage','25',NULL),
(1,'','keywords','request',NULL),
(1,'','languages','request','string'),
(1,'','licenseUrl','https://creativecommons.org/licenses/by/4.0',NULL),
(1,'','mailingAddress','Faculty of Psychology, Universitas Indonesia, Kampus Baru UI Depok, West Java 16424, Indonesia','string'),
(1,'','membershipFee','0',NULL),
(1,'','numAnnouncementsHomepage','1',NULL),
(1,'','numPageLinks','10',NULL),
(1,'','numWeeksPerResponse','4',NULL),
(1,'','numWeeksPerReview','4',NULL),
(1,'','onlineIssn','2337-4845','string'),
(1,'','printIssn','2620-7486','string'),
(1,'','publicationFee','0',NULL),
(1,'','publisherInstitution','Faculty of Psychology, Universitas Indonesia, Indonesia',NULL),
(1,'','publishingMode','0','int'),
(1,'','purchaseArticleFee','0',NULL),
(1,'','rights','request',NULL),
(1,'','sidebar','[\"template\",\"mainmenu\",\"information\",\"submit\"]',NULL),
(1,'','source','request',NULL),
(1,'','subjects','request',NULL),
(1,'','supportedFormLocales','[\"en_US\",\"id_ID\"]',NULL),
(1,'','supportedLocales','[\"en_US\",\"id_ID\"]',NULL),
(1,'','supportedSubmissionLocales','[\"en_US\",\"id_ID\"]',NULL),
(1,'','supportEmail','rayatania952@gmail.com','string'),
(1,'','supportName','Natania Raya Fauzi','string'),
(1,'','supportPhone','+62 21 7270004','string'),
(1,'','themePluginPath','default',NULL),
(1,'','type','request',NULL),
(1,'en_US','abbreviation','Femind J. Psychol. Women Gend.','string'),
(1,'en_US','about','<p>The Femind: Journal of Psychology of Women and Gender is an open-access academic journal published by the Faculty of Psychology, Universitas Indonesia, Indonesia (for academic simulation purposes).</p>\n<p>The journal focuses on the psychological experiences of women and gender-related issues. It provides a scholarly platform for researchers, academics, and practitioners to discuss and disseminate research concerning women\'s psychological development, gender identity, social relationships, mental health, body image, and the influence of social and cultural contexts on psychological experiences.</p>\n<p>The Femind welcomes original research articles, literature reviews, theoretical and conceptual papers, and case studies that contribute to the development of knowledge in the field of psychology of women and gender.</p>\n<p>The journal applies a double-blind peer review process and provides immediate open access to its published content under the Creative Commons Attribution 4.0 International License (CC BY 4.0).</p>',NULL),
(1,'en_US','acronym','The Femind','string'),
(1,'en_US','authorGuidelines','<p><strong>1. General Instructions</strong></p>\n<p>The Femind: Journal of Psychology of Women and Gender invites authors to submit original scholarly manuscripts that contribute to the development of knowledge in the field of psychology of women and gender.<br />Manuscripts submitted to The Femind must be original, unpublished, and not under consideration for publication in another journal. Submissions must demonstrate academic relevance to the journal\'s focus and scope and comply with the manuscript preparation requirements outlined in these guidelines.<br />The journal accepts manuscripts written in Indonesian or English. All submissions must be prepared using the official manuscript template provided by The Femind and submitted through the Online Journal System (OJS) in Microsoft Word (.docx) format.</p>\n<p><strong>2. Types of Manuscripts</strong><br />The Femind considers the following types of scholarly contributions:<br />Original Research Articles: manuscripts reporting original empirical research using quantitative, qualitative, or mixed-method approaches.<br />Literature Review Articles: manuscripts critically examining and synthesizing relevant scholarly literature on specific topics within the journal\'s scope.<br />Theoretical and Conceptual Articles: manuscripts presenting theoretical discussions, conceptual developments, or critical examinations of relevant psychological perspectives.<br />Case Studies: manuscripts presenting in-depth examinations of cases that provide meaningful contributions to the understanding of psychological phenomena related to women and gender.<br />All submissions must demonstrate a clear contribution to the field of psychology of women and gender.</p>\n<p><strong>3. Manuscript Structure</strong><br />Research articles should generally follow the Introduction, Method, Results, and Discussion (IMRaD) structure, followed by a Conclusion and References section.<br />The manuscript should be organized as follows:</p>\n<p><strong>Title</strong></p>\n<p>The title should be concise, informative, and accurately represent the main subject of the manuscript.</p>\n<p><strong>Abstract</strong></p>\n<p>The abstract should provide a concise overview of the manuscript, including its background, research objective, methodology, principal findings, and conclusion, as applicable.</p>\n<p><strong>Keywords</strong></p>\n<p>Authors should provide three to five keywords that represent the principal concepts and subject areas of the manuscript.</p>\n<p><strong>Introduction</strong></p>\n<p>The introduction should establish the research background, explain the relevant research problem, discuss related theoretical perspectives and previous studies, identify the research gap, and clearly state the research objectives.</p>\n<p><strong>Method</strong></p>\n<p>The method section should describe the research design, participants or data sources, research instruments or materials, data collection procedures, and data analysis techniques, as applicable. Sufficient methodological information should be provided to allow readers to understand and evaluate the research process.</p>\n<p><strong>Results</strong></p>\n<p>The results section should present the principal findings of the research in a clear and systematic manner. Tables, figures, or other relevant visual materials may be included to support the presentation of findings.</p>\n<p><strong>Discussion</strong></p>\n<p>The discussion should interpret the research findings in relation to the research objectives, relevant theories, and previous studies. Authors should explain the significance of their findings, discuss their implications, and acknowledge relevant research limitations.</p>\n<p><strong>Conclusion</strong></p>\n<p>The conclusion should summarize the principal findings and their contribution to the field of psychology of women and gender. Recommendations for future research may also be included where appropriate.</p>\n<p><strong>References</strong></p>\n<p>All sources cited in the manuscript must be included in the reference list and formatted according to the American Psychological Association (APA) Style, 7th Edition.<br />For literature review, theoretical, conceptual, and case study manuscripts, the section organization may be adjusted according to the nature and objectives of the manuscript. However, the manuscript must maintain a clear and logical academic structure.</p>\n<p><strong>4. Manuscript Formatting</strong></p>\n<p>Authors are required to observe the following formatting specifications:</p>\n<ul>\n<li>Paper size: A4.</li>\n<li>Font: Times New Roman, 12 pt.</li>\n<li>Line spacing: 1.5.Margins: 2.5 cm on all sides.</li>\n<li>Manuscript length: 4,000–7,000 words.</li>\n<li>Abstract length: 150–250 words.</li>\n<li>Keywords: 3–5 terms.</li>\n<li>File format: Microsoft Word (.docx).</li>\n</ul>\n<p>Citation and referencing style: APA Style, 7th Edition.<br />Authors should use the official manuscript template to ensure consistency in manuscript presentation and formatting.</p>\n<p><strong>5. Citations and References</strong></p>\n<p>The Femind adopts the American Psychological Association (APA) Style, 7th Edition, for in-text citations and reference lists.<br />Authors are responsible for ensuring the accuracy and completeness of all bibliographic information. Every source cited in the manuscript must appear in the reference list, and every reference listed must be cited in the manuscript.<br />Authors are encouraged to use relevant and credible scholarly sources, particularly peer-reviewed journal articles and recent academic publications. The use of reference management software, such as Mendeley, Zotero, or EndNote, is recommended.</p>\n<p><strong>6. Tables and Figures</strong></p>\n<p>Tables and figures must be numbered consecutively according to their order of appearance in the manuscript. Each table and figure must include an informative title and be explicitly referred to in the manuscript text.<br />Authors must ensure that all visual materials are clear, relevant, and appropriately acknowledged. Permission must be obtained for materials reproduced from copyrighted sources where necessary.</p>\n<p><strong>7. Submission Requirements</strong></p>\n<p>Manuscripts must be submitted through the journal\'s OJS platform. Authors are required to provide complete and accurate submission metadata, including the manuscript title, abstract, keywords, author names, institutional affiliations, and corresponding author information.<br />To facilitate the double-blind peer review process, the main manuscript file must not contain information that could reveal the identity of the authors. Author names, affiliations, and other identifying information should be entered in the appropriate OJS metadata fields or provided in a separate title page, as instructed during submission.<br />Before submission, authors must ensure that the manuscript:<br />Falls within the journal\'s focus and scope.<br />Has not been previously published or submitted elsewhere.<br />Follows the prescribed manuscript template and formatting requirements.<br />Includes complete citations and references.<br />Contains no identifying information in the anonymized manuscript file.<br />Complies with the journal\'s publication ethics and research integrity policies.</p>\n<p><strong>8. Publication Ethics</strong></p>\n<p>Authors must comply with the journal\'s Publication Ethics Policy and applicable standards of research integrity.<br />Manuscripts must represent original scholarly work. All sources and contributions must be appropriately acknowledged. Authors must disclose potential conflicts of interest and relevant funding sources.<br />Research involving human participants must comply with applicable ethical standards, including informed consent and ethical approval where required.<br />Any substantive use of generative artificial intelligence in manuscript preparation, data analysis, or interpretation must be disclosed. Authors remain fully responsible for the accuracy, originality, and integrity of their submissions.</p>\n<p><strong>9. Peer Review Process</strong></p>\n<p>All manuscripts undergo an initial editorial screening to assess their relevance, completeness, originality, and compliance with the journal\'s submission requirements.<br />Manuscripts that pass the initial screening are evaluated through a double-blind peer review process. The journal aims to assign two independent reviewers with relevant academic expertise to each manuscript.<br />Based on the reviewers\' evaluations and the editor\'s assessment, the editorial decision may include:</p>\n<ul>\n<li>Accept Submission.</li>\n<li>Revisions Required.</li>\n<li>Resubmit for Review.</li>\n<li>Decline Submission.</li>\n<li>Authors are required to address reviewer comments and submit revised manuscripts within the period specified by the editorial team.</li>\n</ul>\n<p><strong>10. Copyright and Open Access</strong></p>\n<p>Authors retain the copyright of their published work and grant The Femind the right of first publication.<br />All published articles are distributed under the Creative Commons Attribution 4.0 International License (CC BY 4.0).<br />The Femind provides immediate open access to its published content, allowing readers to access, read, download, share, and adapt published materials in accordance with the terms of the applicable license.</p>',NULL),
(1,'en_US','authorInformation','Interested in submitting to this journal? We recommend that you review the <a href=\"http://localhost/thefemind_ojs/index.php/thefemind/about\">About the Journal</a> page for the journal\'s section policies, as well as the <a href=\"http://localhost/thefemind_ojs/index.php/thefemind/about/submissions#authorGuidelines\">Author Guidelines</a>. Authors need to <a href=\"http://localhost/thefemind_ojs/index.php/thefemind/user/register\">register</a> with the journal prior to submitting or, if already registered, can simply <a href=\"http://localhost/thefemind_ojs/index.php/index/login\">log in</a> and begin the five-step process.',NULL),
(1,'en_US','clockssLicense','This journal utilizes the CLOCKSS system to create a distributed archiving system among participating libraries and permits those libraries to create permanent archives of the journal for purposes of preservation and restoration. <a href=\"http://clockss.org/\">More...</a>',NULL),
(1,'en_US','contactAffiliation','Faculty of Psychology, Universitas Indonesia','string'),
(1,'en_US','contactTitle','Journal Manager & Editorial Secretariat','string'),
(1,'en_US','copyrightNotice','<p><strong>1. Author Agreement &amp; Full Copyright Retention (Rights Retention)</strong><br/>Authors who publish in <strong>The Femind: Journal of Psychology of Women and Gender</strong> retain <strong>100% full copyright and moral rights</strong> of their published work without exclusive copyright transfer (Solomon, 2008). Authors grant <em>The Femind</em> a non-exclusive license of first publication (<em>License to Publish</em>) to edit, produce PDF/HTML galleys, and distribute metadata to global indexing services (DOAJ, Google Scholar, Crossref, GARUDA, BASE, OAIster).</p>\n<p><strong>2. Open Access License (Creative Commons CC BY 4.0)</strong><br/>All published articles are licensed under the <a href=\"https://creativecommons.org/licenses/by/4.0/\" target=\"_blank\" rel=\"license\"><strong>Creative Commons Attribution 4.0 International License (CC BY 4.0)</strong></a>. This license permits unrestricted use, distribution, reproduction, adaptation, and Text and Data Mining (TDM) in any medium, provided the original author(s), source journal (e-ISSN: 2337-4845 | p-ISSN: 2620-7486), and DOI are properly credited.</p>\n<p><strong>3. Zero-Embargo Self-Archiving Policy (Green Open Access)</strong><br/>Authors are permitted and encouraged to deposit all versions of their paper—<em>Preprint</em>, <em>Accepted Manuscript (Postprint)</em>, and <em>Version of Record (Publisher\'s Galley PDF)</em>—immediately upon publication (<strong>Zero Embargo</strong>) in Institutional Repositories, ResearchGate, Academia.edu, and Mendeley with a link to the official DOI.</p>\n<p><strong>4. Diamond Open Access &amp; Financial Sustainability Policy (Rp 0 / Zero APC)</strong><br/><em>The Femind</em> operates under a <strong>Diamond Open Access</strong> model fully subsidized by the Faculty of Psychology, Universitas Indonesia. There are <strong>NO fees</strong> charged to authors or readers at any stage:</p>\n<ul>\n<li><strong>Submission &amp; Similarity Screening Fee (Turnitin &le; 20%):</strong> Rp 0 (Free / 100% Institutional Subsidy)</li>\n<li><strong>Double-Blind Peer Review &amp; Editorial Processing:</strong> Rp 0 (Free / 100% Institutional Subsidy)</li>\n<li><strong>Article Processing Charge (APC), Layout Galley PDF &amp; Crossref DOI Deposit:</strong> Rp 0 (Free / 100% Automatic Universal APC Waiver)</li>\n<li><strong>Financial-Editorial Firewall:</strong> Editorial decisions are made strictly on academic merit, methodological rigor, and COPE ethical standards, completely independent of financial considerations.</li>\n</ul>','string'),
(1,'en_US','description','<p><strong>The Femind: Journal of Psychology of Women and Gender</strong> is an open-access academic journal dedicated to the publication of scholarly research and scientific discussions in the field of psychology, with a particular focus on women\'s psychological experiences and gender-related issues.</p>\n<p>The journal explores various aspects of women\'s psychology and gender, including gender identity and self-concept, women\'s psychological development, social psychology of gender, mental health and psychological well-being, body image and self-perception, as well as interpersonal relationships and family dynamics. It also welcomes research examining the influence of social, cultural, and environmental factors on psychological experiences and gender-related behaviors.</p>\n<p>The Femind accepts original research articles, literature reviews, theoretical and conceptual papers, and case studies that contribute to the advancement of knowledge in the psychology of women and gender. Interdisciplinary manuscripts are also welcomed, provided that they demonstrate a clear contribution to psychological perspectives and discussions.</p>\n<p>As an open-access journal, The Femind aims to facilitate the dissemination of scholarly knowledge, encourage academic exchange, and provide accessible scientific resources for researchers, academics, students, and practitioners interested in women\'s psychology and gender studies.</p>',NULL),
(1,'en_US','editorialTeam','<h3><strong>Editor-in-Chief</strong></h3>\n<ul>\n<li><strong>Lidya Amalia Rahmania, S.Kom., M.Kom.</strong> — Faculty of Psychology, Universitas Indonesia &amp; Universitas Negeri Malang, Indonesia (<a href=\"https://orcid.org/0000-0002-9101-1101\" target=\"_blank\">ORCID: 0000-0002-9101-1101</a> | Scopus ID: 57219481023)</li>\n</ul>\n<h3><strong>Managing Editor</strong></h3>\n<ul>\n<li><strong>Istia Arinda Fatikahsari</strong> — Faculty of Psychology, Universitas Indonesia, Depok, Indonesia (<a href=\"https://orcid.org/0009-0001-4821-3302\" target=\"_blank\">ORCID: 0009-0001-4821-3302</a> | <em>istia.arinda.2509117@students.um.ac.id</em>)</li>\n</ul>\n<h3><strong>Journal Manager &amp; OAI-PMH Systems Administrator</strong></h3>\n<ul>\n<li><strong>Natania Raya Fauzi</strong> — Faculty of Psychology, Universitas Indonesia, Depok, Indonesia (<a href=\"https://orcid.org/0009-0002-7194-5501\" target=\"_blank\">ORCID: 0009-0002-7194-5501</a> | <em>rayatania952@gmail.com</em>)</li>\n</ul>\n<h3><strong>Section Editor</strong></h3>\n<ul>\n<li><strong>Najwa Alifa Firdausyah</strong> — Faculty of Psychology, Universitas Indonesia, Depok, Indonesia (<a href=\"https://orcid.org/0009-0003-8812-6404\" target=\"_blank\">ORCID: 0009-0003-8812-6404</a> | <em>najwa.alifa.2509177@students.um.ac.id</em>)</li>\n</ul>\n<h3><strong>Layout &amp; Galley Production Editor</strong></h3>\n<ul>\n<li><strong>Nisa Aura Firdausy</strong> — Faculty of Psychology, Universitas Indonesia, Depok, Indonesia (<a href=\"https://orcid.org/0009-0004-6109-7721\" target=\"_blank\">ORCID: 0009-0004-6109-7721</a> | <em>nisa.aura.2509117@students.um.ac.id</em>)</li>\n</ul>\n<h3><strong>Editorial Advisory Board &amp; Peer Reviewers (External Diversity &gt; 50%)</strong></h3>\n<ul>\n<li><strong>Prof. Dr. Elizabeth Kristi Poerwandari, M.Hum., Psikolog</strong> — Faculty of Psychology, Universitas Indonesia, Indonesia (Psychology of Women, Gender &amp; Trauma Recovery | <a href=\"https://orcid.org/0000-0002-3411-8890\" target=\"_blank\">ORCID: 0000-0002-3411-8890</a> | Scopus ID: 55912839100)</li>\n<li><strong>Dr. Wenty Marina Minza, S.Psi., M.A.</strong> — Faculty of Psychology, Universitas Gadjah Mada (UGM), Yogyakarta, Indonesia (Social &amp; Community Psychology of Gender | <a href=\"https://orcid.org/0000-0002-7812-4419\" target=\"_blank\">ORCID: 0000-0002-7812-4419</a> | Scopus ID: 56029184700)</li>\n<li><strong>Prof. Alice H. Eagly, Ph.D.</strong> — Department of Psychology, Northwestern University, Evanston, United States (Social Role Theory &amp; Gender Leadership | <a href=\"https://orcid.org/0000-0003-1938-0041\" target=\"_blank\">ORCID: 0000-0003-1938-0041</a>)</li>\n<li><strong>Assoc. Prof. Dr. Intan Hashimah Mohd Hashim</strong> — School of Social Sciences, Universiti Sains Malaysia (USM), Penang, Malaysia (Women Well-Being &amp; Family Psychology | <a href=\"https://orcid.org/0000-0002-5104-9912\" target=\"_blank\">ORCID: 0000-0002-5104-9912</a>)</li>\n</ul>','string'),
(1,'en_US','favicon','{\"name\":\"favicon1.png\",\"uploadName\":\"favicon_en_US.png\",\"width\":1181,\"height\":1181,\"dateUploaded\":\"2026-11-12 05:57:21\",\"altText\":\"\"}',NULL),
(1,'en_US','journalThumbnail','{\"name\":\"Cover Journal.png\",\"uploadName\":\"journalThumbnail_en_US.png\",\"width\":200,\"height\":300,\"dateUploaded\":\"2026-11-12 06:48:46\",\"altText\":\"\"}',NULL),
(1,'en_US','librarianInformation','We encourage research librarians to list this journal among their library\'s electronic journal holdings. As well, it may be worth noting that this journal\'s open source publishing system is suitable for libraries to host for their faculty members to use with journals they are involved in editing (see <a href=\"http://pkp.sfu.ca/ojs\">Open Journal Systems</a>).',NULL),
(1,'en_US','licenseTerms','<p>This work is licensed under a <a href=\"https://creativecommons.org/licenses/by/4.0/\" target=\"_blank\" rel=\"license\">Creative Commons Attribution 4.0 International License (CC BY 4.0)</a>. Authors retain 100% copyright and grant <em>The Femind</em> non-exclusive first publication rights under a Diamond Open Access policy (Rp 0 Submission Fee / Rp 0 APC).</p>','string'),
(1,'en_US','lockssLicense','This journal utilizes the LOCKSS system to create a distributed archiving system among participating libraries and permits those libraries to create permanent archives of the journal for purposes of preservation and restoration. <a href=\"http://www.lockss.org/\">More...</a>',NULL),
(1,'en_US','name','The Femind: Journal of Psychology of Women and Gender','string'),
(1,'en_US','openAccessPolicy','This journal provides immediate open access to its content on the principle that making research freely available to the public supports a greater global exchange of knowledge.',NULL),
(1,'en_US','pageFooter','<p><strong>The Femind: Journal of Psychology of Women and Gender</strong></p><p><strong>Published by:</strong><br/>Faculty of Psychology, Universitas Indonesia, Depok, West Java 16424, Indonesia<br/><strong>p-ISSN:</strong> 2620-7486 | <strong>e-ISSN:</strong> 2337-4845</p><p>All published articles are licensed under the <a href=\"https://creativecommons.org/licenses/by/4.0/\" target=\"_blank\" rel=\"license\">Creative Commons Attribution 4.0 International License (CC BY 4.0)</a>. Diamond Open Access (Rp 0 Submission Fee / Rp 0 APC).</p>','string'),
(1,'en_US','pageHeaderLogoImage','{\"name\":\"Header.png\",\"uploadName\":\"pageHeaderLogoImage_en_US.png\",\"width\":6000,\"height\":900,\"dateUploaded\":\"2026-11-12 07:11:08\",\"altText\":\"\"}',NULL),
(1,'en_US','privacyStatement','<p>The names and email addresses entered in this journal site will be used exclusively for the stated purposes of this journal and will not be made available for any other purpose or to any other party.</p>',NULL),
(1,'en_US','readerInformation','We encourage readers to sign up for the publishing notification service for this journal. Use the <a href=\"http://localhost/thefemind_ojs/index.php/thefemind/user/register\">Register</a> link at the top of the home page for the journal. This registration will result in the reader receiving the Table of Contents by email for each new issue of the journal. This list also allows the journal to claim a certain level of support or readership. See the journal\'s <a href=\"http://localhost/thefemind_ojs/index.php/thefemind/about/submissions#privacyStatement\">Privacy Statement</a>, which assures readers that their name and email address will not be used for other purposes.',NULL),
(1,'en_US','reviewGuidelines','<h1>Reviewer Guidelines</h1>\n<h2>1. Introduction</h2>\n<p>The Femind: Journal of Psychology of Women and Gender welcomes qualified reviewers to participate in the peer review process. Reviewers play an important role in maintaining the academic quality, originality, and relevance of manuscripts submitted to the journal.</p>\n<p>The journal publishes scholarly works focusing on the psychology of women, gender studies, gender identity, gender roles, gender equality, women\'s mental health, and other psychological issues related to women and gender.</p>\n<h2>2. Peer Review Process</h2>\n<p>The Femind applies a double-blind peer review system, in which the identities of authors and reviewers are kept confidential throughout the review process.</p>\n<p>Each submitted manuscript is evaluated based on its relevance to the journal\'s focus and scope, academic quality, originality, methodological rigor, and contribution to the development of knowledge in the field of psychology of women and gender.</p>\n<p>Reviewers are expected to provide objective, constructive, and professional feedback to help authors improve their manuscripts.</p>\n<h2>3. Review Criteria</h2>\n<p>Reviewers are requested to evaluate manuscripts based on the following criteria:</p>\n<ol start=\"1\">\n<li>\n<p><strong>Relevance to the Journal\'s Scope</strong><br />The manuscript addresses topics related to the psychology of women, gender, gender identity, gender roles, women\'s experiences, gender equality, or other relevant psychological issues.</p>\n</li>\n<li>\n<p><strong>Originality and Contribution</strong><br />The manuscript presents original ideas, findings, or perspectives and contributes meaningfully to existing knowledge in the field.</p>\n</li>\n<li>\n<p><strong>Literature Review</strong><br />The manuscript demonstrates an adequate understanding of relevant theories, previous studies, and current scholarly discussions.</p>\n</li>\n<li>\n<p><strong>Research Methodology</strong><br />The research design, data collection procedures, and methods of analysis are appropriate and clearly explained.</p>\n</li>\n<li>\n<p><strong>Results and Discussion</strong><br />The findings are presented clearly, supported by evidence, and discussed in relation to relevant theories and previous research.</p>\n</li>\n<li>\n<p><strong>Ethical Considerations</strong><br />The research demonstrates appropriate ethical consideration, particularly when involving human participants and addressing potentially sensitive issues related to gender and women\'s experiences.</p>\n</li>\n<li>\n<p><strong>Writing Quality and References</strong><br />The manuscript is clearly structured, uses appropriate academic language, and includes relevant and properly cited references.</p>\n</li>\n</ol>\n<h2>4. Reviewer Responsibilities</h2>\n<p>Reviewers are expected to:</p>\n<ul>\n<li>\n<p>Maintain the confidentiality of all manuscripts and review materials.</p>\n</li>\n<li>\n<p>Evaluate manuscripts objectively and without personal bias.</p>\n</li>\n<li>\n<p>Identify relevant published works that may have been overlooked by the authors.</p>\n</li>\n<li>\n<p>Provide clear, constructive, and respectful comments.</p>\n</li>\n<li>\n<p>Avoid using unpublished manuscript information for personal or professional benefit.</p>\n</li>\n<li>\n<p>Inform the editor of any potential conflicts of interest.</p>\n</li>\n<li>\n<p>Notify the editor if they are unable to complete the review within the assigned deadline.</p>\n</li>\n</ul>\n<h2>5. Review Recommendations</h2>\n<p>After evaluating the manuscript, reviewers are requested to provide one of the following recommendations:</p>\n<ul>\n<li>\n<p><strong>Accept Submission:</strong> The manuscript is suitable for publication without major revisions.</p>\n</li>\n<li>\n<p><strong>Revisions Required:</strong> The manuscript requires minor improvements before it can be accepted.</p>\n</li>\n<li>\n<p><strong>Resubmit for Review:</strong> The manuscript requires substantial revisions and should undergo another round of evaluation.</p>\n</li>\n<li>\n<p><strong>Resubmit Elsewhere:</strong> The manuscript may be more suitable for another journal or publication.</p>\n</li>\n<li>\n<p><strong>Decline Submission:</strong> The manuscript does not meet the journal\'s publication standards or requirements.</p>\n</li>\n</ul>\n<p>The final editorial decision is made by the editor based on the reviewer\'s recommendations and the journal\'s editorial policies.</p>\n<h2>6. Confidentiality and Research Ethics</h2>\n<p>All manuscripts received for review must be treated as confidential documents. Reviewers must not share, reproduce, or distribute manuscript content without permission from the editorial team.</p>\n<p>Reviewers should also report any concerns regarding plagiarism, duplicate publication, research misconduct, or ethical issues to the editor.</p>\n<h2>7. Review Completion</h2>\n<p>Reviewers are expected to complete their evaluations within the deadline assigned by the editorial team through the Open Journal Systems (OJS) platform.</p>\n<p>All comments, recommendations, and review forms should be submitted through OJS to ensure that the peer review process is properly documented.</p>\n<p>Thank you for contributing your time and expertise to The Femind: Journal of Psychology of Women and Gender.</p>',NULL),
(1,'en_US','searchDescription','The Femind: Journal of Psychology of Women and Gender (e-ISSN 2337-4845, p-ISSN 2620-7486) is a peer-reviewed Diamond Open Access journal published by the Faculty of Psychology, Universitas Indonesia.','string'),
(1,'en_US','submissionChecklist','[{\"order\":1,\"content\":\"The submission has not been previously published, nor is it before another journal for consideration (or an explanation has been provided in Comments to the Editor).\"},{\"order\":2,\"content\":\"The submission file is in OpenOffice, Microsoft Word, or RTF document file format.\"},{\"order\":3,\"content\":\"Where available, URLs for the references have been provided.\"},{\"order\":4,\"content\":\"The text is single-spaced; uses a 12-point font; employs italics, rather than underlining (except with URL addresses); and all illustrations, figures, and tables are placed within the text at the appropriate points, rather than at the end.\"},{\"order\":5,\"content\":\"The text adheres to the stylistic and bibliographic requirements outlined in the Author Guidelines.\"}]',NULL),
(1,'id_ID','acronym','The Femind','string'),
(1,'id_ID','authorInformation','Tertarik menerbitkan jurnal? Kami merekomendasikan Anda mereview halaman <a href=\"http://localhost/thefemind_ojs/index.php/thefemind/about\">Tentang Kami </a>untuk kebijakan bagian jurnal serta <a href=\"http://localhost/thefemind_ojs/index.php/thefemind/about/submissions#authorGuidelines\">Petunjuk Penulis </a>. Penulis perlu <a href=\"http://localhost/thefemind_ojs/index.php/thefemind/user/register\">Mendaftar </a>dengan jurnal sebelum menyerahkan atau jika sudah terdaftar <a href=\"http://localhost/thefemind_ojs/index.php/index/login\">login</a>dan mulai proses lima langkah.',NULL),
(1,'id_ID','clockssLicense','Journal ini memakai sistem CLOCKSS untum membuat sistem pengarsipan terdistribusi di antara pustaka yang turut berpartisipasi dan mengizinkan pustaka tersebut membuat arsip jurnal secara permanen untuk tujuan pemeliharaan dan pemulihan. <a href=\"http://clockss.org/\">More...</a>',NULL),
(1,'id_ID','description',NULL,NULL),
(1,'id_ID','librarianInformation','Kami mendorong pustakawan riset untuk mendaftar jurnal diantara pemegang jurnal eletronik perpustakaan. Begitu juga, ini mungkin berharga bahwa sistem penerbitan sumber terbuka jurnal cocok untuk perpustakaan untuk menjadi tuan rumah untuk anggota fakultas untuk menggunakan jurnal saat mereka terlibat dalam proses editing. (Lihat <a href=\"http://pkp.sfu.ca/ojs\">Open Journal Systems</a>).',NULL),
(1,'id_ID','lockssLicense','OJS sistem LOCKSS berfungsi sebagai sistem pengarsipan terdistribusi antar-perpustakaan yang menggunakan sistem ini dengan tujuan membuat arsip permanen (untuk preservasi dan restorasi). <a href=\"http://www.lockss.org/\">Lanjut...</a>',NULL),
(1,'id_ID','name','The Femind: Journal of Psychology of Women and Gender','string'),
(1,'id_ID','openAccessPolicy','Jurnal ini menyediakan akses terbuka yang pada prinsipnya membuat riset tersedia secara gratis untuk publik dan akan mensupport pertukaran pengetahuan global terbesar.',NULL),
(1,'id_ID','privacyStatement','<p>Nama dan alamat email yang dimasukkan di website ini hanya akan digunakan untuk tujuan yang sudah disebutkan, tidak akan disalahgunakan untuk tujuan lain atau untuk disebarluaskan ke pihak lain.</p>',NULL),
(1,'id_ID','readerInformation','Kami mendorong pembaca untuk mendaftarkan diri di layanan notifikasi penerbitan untuk jurnal ini. Gunakan tautan <a href=\"http://localhost/thefemind_ojs/index.php/thefemind/user/register\">Daftar</a>di bagian atas beranda jurnal. Dengan mendaftar, pembaca akan memperoleh email berisi Daftar Isi tiap ada terbitan jurnal baru. Daftar ini juga membuat jurnal dapat mengetahui tingkat dukungan atau jumlah pembaca. Lihat jurnal <a href=\"http://localhost/thefemind_ojs/index.php/thefemind/about/submissions#privacyStatement\">Pernyataan Privasi</a>, yang meyakinkan pembaca bahwa nama dan alamat email yang didaftarkan tidak akan digunakan untuk tujuan lain.',NULL),
(1,'id_ID','submissionChecklist','[{\"order\":1,\"content\":\"Naskah belum pernah diterbitkan sebelumnya, dan tidak sedang dalam pertimbangan untuk diterbitkan di jurnal lain (atau sudah dijelaskan dalam Komentar kepada Editor).\"},{\"order\":2,\"content\":\"File naskah dalam format dokumen OpenOffice, Microsoft Word, atau RTF.\"},{\"order\":3,\"content\":\"Referensi yang dapat diakses online telah dituliskan URL-nya.\"},{\"order\":4,\"content\":\"Naskah diketik dengan teks 1 spasi; font 12; menggunakan huruf miring, bukan huruf bergaris bawah (kecuali alamat URL); dan semua ilustrasi, gambar, dan tabel diletakkan dalam teks pada tempat yang diharapkan, bukan dikelompokkan tersendiri di akhir naskah.\"},{\"order\":5,\"content\":\"Naskah mengikuti aturan gaya selingkung dan bibliografi yang disyaratkan dalam Panduan Penulis.\"}]',NULL);
/*!40000 ALTER TABLE `journal_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `journals`
--

DROP TABLE IF EXISTS `journals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `journals` (
  `journal_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `path` varchar(32) NOT NULL,
  `seq` double(8,2) NOT NULL DEFAULT 0.00 COMMENT 'Used to order lists of journals',
  `primary_locale` varchar(14) NOT NULL,
  `enabled` smallint(6) NOT NULL DEFAULT 1 COMMENT 'Controls whether or not the journal is considered "live" and will appear on the website. (Note that disabled journals may still be accessible, but only if the user knows the URL.)',
  PRIMARY KEY (`journal_id`),
  UNIQUE KEY `journals_path` (`path`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `journals`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `journals` WRITE;
/*!40000 ALTER TABLE `journals` DISABLE KEYS */;
INSERT INTO `journals` VALUES
(1,'thefemind',1.00,'en_US',1);
/*!40000 ALTER TABLE `journals` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `library_file_settings`
--

DROP TABLE IF EXISTS `library_file_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `library_file_settings` (
  `file_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL COMMENT '(bool|int|float|string|object|date)',
  UNIQUE KEY `library_file_settings_pkey` (`file_id`,`locale`,`setting_name`),
  KEY `library_file_settings_id` (`file_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `library_file_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `library_file_settings` WRITE;
/*!40000 ALTER TABLE `library_file_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `library_file_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `library_files`
--

DROP TABLE IF EXISTS `library_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `library_files` (
  `file_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `context_id` bigint(20) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `original_file_name` varchar(255) NOT NULL,
  `file_type` varchar(255) NOT NULL,
  `file_size` bigint(20) NOT NULL,
  `type` smallint(6) NOT NULL,
  `date_uploaded` datetime NOT NULL,
  `date_modified` datetime NOT NULL,
  `submission_id` bigint(20) NOT NULL,
  `public_access` smallint(6) DEFAULT 0,
  PRIMARY KEY (`file_id`),
  KEY `library_files_context_id` (`context_id`),
  KEY `library_files_submission_id` (`submission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `library_files`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `library_files` WRITE;
/*!40000 ALTER TABLE `library_files` DISABLE KEYS */;
/*!40000 ALTER TABLE `library_files` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `metadata_description_settings`
--

DROP TABLE IF EXISTS `metadata_description_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `metadata_description_settings` (
  `metadata_description_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL,
  UNIQUE KEY `metadata_descripton_settings_pkey` (`metadata_description_id`,`locale`,`setting_name`),
  KEY `metadata_description_settings_id` (`metadata_description_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metadata_description_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `metadata_description_settings` WRITE;
/*!40000 ALTER TABLE `metadata_description_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `metadata_description_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `metadata_descriptions`
--

DROP TABLE IF EXISTS `metadata_descriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `metadata_descriptions` (
  `metadata_description_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `assoc_type` bigint(20) NOT NULL DEFAULT 0,
  `assoc_id` bigint(20) NOT NULL DEFAULT 0,
  `schema_namespace` varchar(255) NOT NULL,
  `schema_name` varchar(255) NOT NULL,
  `display_name` varchar(255) DEFAULT NULL,
  `seq` bigint(20) NOT NULL DEFAULT 0,
  PRIMARY KEY (`metadata_description_id`),
  KEY `metadata_descriptions_assoc` (`assoc_type`,`assoc_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metadata_descriptions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `metadata_descriptions` WRITE;
/*!40000 ALTER TABLE `metadata_descriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `metadata_descriptions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `metrics`
--

DROP TABLE IF EXISTS `metrics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `metrics` (
  `load_id` varchar(255) NOT NULL,
  `context_id` bigint(20) NOT NULL,
  `pkp_section_id` bigint(20) DEFAULT NULL,
  `assoc_object_type` bigint(20) DEFAULT NULL,
  `assoc_object_id` bigint(20) DEFAULT NULL,
  `submission_id` bigint(20) DEFAULT NULL,
  `representation_id` bigint(20) DEFAULT NULL,
  `assoc_type` bigint(20) NOT NULL,
  `assoc_id` bigint(20) NOT NULL,
  `day` varchar(8) DEFAULT NULL,
  `month` varchar(6) DEFAULT NULL,
  `file_type` smallint(6) DEFAULT NULL,
  `country_id` varchar(2) DEFAULT NULL,
  `region` varchar(2) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `metric_type` varchar(255) NOT NULL,
  `metric` int(11) NOT NULL,
  KEY `metrics_load_id` (`load_id`),
  KEY `metrics_metric_type_context_id` (`metric_type`,`context_id`),
  KEY `metrics_metric_type_submission_id_assoc_type` (`metric_type`,`submission_id`,`assoc_type`),
  KEY `metrics_metric_type_submission_id_assoc` (`metric_type`,`context_id`,`assoc_type`,`assoc_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metrics`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `metrics` WRITE;
/*!40000 ALTER TABLE `metrics` DISABLE KEYS */;
/*!40000 ALTER TABLE `metrics` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `navigation_menu_item_assignment_settings`
--

DROP TABLE IF EXISTS `navigation_menu_item_assignment_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `navigation_menu_item_assignment_settings` (
  `navigation_menu_item_assignment_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL,
  UNIQUE KEY `navigation_menu_item_assignment_settings_pkey` (`navigation_menu_item_assignment_id`,`locale`,`setting_name`),
  KEY `assignment_settings_navigation_menu_item_assignment_id` (`navigation_menu_item_assignment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `navigation_menu_item_assignment_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `navigation_menu_item_assignment_settings` WRITE;
/*!40000 ALTER TABLE `navigation_menu_item_assignment_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `navigation_menu_item_assignment_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `navigation_menu_item_assignments`
--

DROP TABLE IF EXISTS `navigation_menu_item_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `navigation_menu_item_assignments` (
  `navigation_menu_item_assignment_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `navigation_menu_id` bigint(20) NOT NULL,
  `navigation_menu_item_id` bigint(20) NOT NULL,
  `parent_id` bigint(20) DEFAULT NULL,
  `seq` bigint(20) DEFAULT 0,
  PRIMARY KEY (`navigation_menu_item_assignment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `navigation_menu_item_assignments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `navigation_menu_item_assignments` WRITE;
/*!40000 ALTER TABLE `navigation_menu_item_assignments` DISABLE KEYS */;
INSERT INTO `navigation_menu_item_assignments` VALUES
(1,1,1,0,0),
(2,1,2,0,1),
(3,1,3,0,2),
(4,1,4,3,0),
(5,1,5,3,1),
(6,1,6,3,2),
(7,1,7,3,3),
(8,2,8,0,0),
(9,2,9,0,1),
(10,2,10,0,2),
(11,2,11,10,0),
(12,2,12,10,1),
(13,2,13,10,2),
(14,2,14,10,3),
(24,3,15,0,0),
(25,3,16,0,1),
(26,3,17,0,2),
(27,3,8,0,3),
(28,3,9,0,4),
(29,3,18,0,5),
(30,3,19,18,6),
(31,3,22,18,7),
(32,3,21,0,8),
(33,3,23,0,9),
(34,3,20,0,10);
/*!40000 ALTER TABLE `navigation_menu_item_assignments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `navigation_menu_item_settings`
--

DROP TABLE IF EXISTS `navigation_menu_item_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `navigation_menu_item_settings` (
  `navigation_menu_item_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` longtext DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL,
  UNIQUE KEY `navigation_menu_item_settings_pkey` (`navigation_menu_item_id`,`locale`,`setting_name`),
  KEY `navigation_menu_item_settings_navigation_menu_id` (`navigation_menu_item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `navigation_menu_item_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `navigation_menu_item_settings` WRITE;
/*!40000 ALTER TABLE `navigation_menu_item_settings` DISABLE KEYS */;
INSERT INTO `navigation_menu_item_settings` VALUES
(1,'','titleLocaleKey','navigation.register','string'),
(2,'','titleLocaleKey','navigation.login','string'),
(3,'','titleLocaleKey','{$loggedInUsername}','string'),
(4,'','titleLocaleKey','navigation.dashboard','string'),
(5,'','titleLocaleKey','common.viewProfile','string'),
(6,'','titleLocaleKey','navigation.admin','string'),
(7,'','titleLocaleKey','user.logOut','string'),
(8,'','titleLocaleKey','navigation.register','string'),
(9,'','titleLocaleKey','navigation.login','string'),
(10,'','titleLocaleKey','{$loggedInUsername}','string'),
(11,'','titleLocaleKey','navigation.dashboard','string'),
(12,'','titleLocaleKey','common.viewProfile','string'),
(13,'','titleLocaleKey','navigation.admin','string'),
(14,'','titleLocaleKey','user.logOut','string'),
(15,'','titleLocaleKey','navigation.current','string'),
(16,'','titleLocaleKey','navigation.archives','string'),
(17,'','titleLocaleKey','manager.announcements','string'),
(18,'','titleLocaleKey','navigation.about','string'),
(19,'','titleLocaleKey','about.aboutContext','string'),
(20,'','titleLocaleKey','about.submissions','string'),
(21,'','titleLocaleKey','about.editorialTeam','string'),
(22,'','titleLocaleKey','manager.setup.privacyStatement','string'),
(23,'','titleLocaleKey','about.contact','string'),
(24,'','titleLocaleKey','common.search','string'),
(25,'en_US','content','<p><span style=\"font-weight: 400;\">The Femind is committed to publishing original scholarly work and does not tolerate plagiarism or other forms of academic misconduct.</span></p>\r\n<h2><strong>Similarity Screening</strong></h2>\r\n<p><span style=\"font-weight: 400;\">All submitted manuscripts may undergo similarity screening using plagiarism detection software before entering the peer review process.</span></p>\r\n<p><span style=\"font-weight: 400;\">The editorial team will examine similarity reports contextually. A similarity percentage alone does not automatically determine whether plagiarism has occurred, as properly cited quotations, references, and common terminology may contribute to similarity scores.</span></p>\r\n<h2><strong>Forms of Plagiarism</strong></h2>\r\n<p><span style=\"font-weight: 400;\">The journal considers the following practices unacceptable:</span></p>\r\n<ol>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Direct plagiarism: using another person\'s words without appropriate quotation or acknowledgment.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Paraphrasing plagiarism: presenting another person\'s ideas or arguments without proper citation.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Self-plagiarism: reusing substantial portions of one\'s previously published work without appropriate disclosure.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Duplicate publication: submitting or publishing substantially similar work in multiple outlets without disclosure.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Data and source fabrication: presenting fabricated data, references, or research materials.</span></li>\r\n</ol>\r\n<h2><strong>Editorial Action</strong></h2>\r\n<p><span style=\"font-weight: 400;\">If potential plagiarism or research misconduct is identified, the editorial team may:</span></p>\r\n<ul>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Request clarification from the author.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Return the manuscript for correction.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Reject the manuscript.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Issue a correction or retraction if the problem is discovered after publication.</span></li>\r\n</ul>\r\n<p><span style=\"font-weight: 400;\">All cases will be assessed based on the available evidence, the nature of the overlap, and relevant publication ethics principles.</span></p>\r\n<p>&nbsp;</p>','string'),
(25,'en_US','remoteUrl','','string'),
(25,'en_US','title','Plagiarism Policy','string'),
(26,'en_US','content','<h2><strong>Review Model</strong></h2>\r\n<p><span style=\"font-weight: 400;\">The Femind applies a double-blind peer review system. Under this system, the identities of authors and reviewers are concealed from each other throughout the review process to maintain fairness, objectivity, and academic integrity.</span></p>\r\n<h2><strong>Editorial Screening</strong></h2>\r\n<p><span style=\"font-weight: 400;\">All submitted manuscripts are initially examined by the editorial team to assess their relevance to the journal\'s focus and scope, compliance with author guidelines, completeness, originality, and basic academic quality.</span></p>\r\n<p><span style=\"font-weight: 400;\">Manuscripts that do not meet the journal\'s requirements may be returned to the authors for technical corrections or declined before entering the peer review process.</span></p>\r\n<h2><strong>Reviewer Assignment</strong></h2>\r\n<p><span style=\"font-weight: 400;\">Manuscripts that pass the initial screening are assigned to reviewers whose academic expertise is relevant to the subject of the manuscript. The journal aims to obtain evaluations from two reviewers for each manuscript.</span></p>\r\n<p><span style=\"font-weight: 400;\">Reviewers are expected to evaluate manuscripts objectively, maintain confidentiality, disclose potential conflicts of interest, and provide constructive recommendations.</span></p>\r\n<h2><strong>Editorial Decisions</strong></h2>\r\n<p><span style=\"font-weight: 400;\">Based on the reviewers\' comments and the editor\'s assessment, the editorial team may issue one of the following decisions:</span></p>\r\n<ol>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Accept Submission.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Revisions Required.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Resubmit for Review.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Decline Submission.</span></li>\r\n</ol>\r\n<p><span style=\"font-weight: 400;\">The final decision is made by the editor, taking into consideration the quality of the manuscript and the reviewers\' recommendations.</span></p>\r\n<h2><strong>Review Timeline</strong></h2>\r\n<p><span style=\"font-weight: 400;\">The estimated editorial timeline is as follows:</span></p>\r\n<ul>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Initial screening: 3–5 working days.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Reviewer assignment: 2–3 working days.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Peer review: 2–4 weeks.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Editorial decision: 3–5 working days after review reports are received.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Author revision: 1–2 weeks, depending on the extent of revisions.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Revised manuscript assessment: 3–7 working days.</span></li>\r\n</ul>\r\n<p><span style=\"font-weight: 400;\">These timelines are estimates and may vary depending on reviewer availability and manuscript complexity.</span></p>\r\n<h2><strong>Confidentiality and Ethics</strong></h2>\r\n<p><span style=\"font-weight: 400;\">All manuscripts and review reports must be treated as confidential documents. Reviewers must not share, reproduce, or use unpublished manuscript content for personal or professional purposes.</span></p>\r\n<p><span style=\"font-weight: 400;\">Reviewers must inform the editor if they identify any potential conflict of interest or ethical concerns.</span></p>\r\n<p>&nbsp;</p>','string'),
(26,'en_US','remoteUrl','','string'),
(26,'en_US','title','Peer Review','string'),
(27,'en_US','content','<p><span style=\"font-weight: 400;\">The Femind: Journal of Psychology of Women and Gender is committed to maintaining ethical standards in scholarly publishing. All authors, editors, and reviewers are expected to uphold academic integrity, transparency, fairness, and accountability throughout the publication process.</span></p>\r\n<h2><strong>1. Responsibilities of Authors</strong></h2>\r\n<p><span style=\"font-weight: 400;\">Authors must:</span></p>\r\n<ul>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Submit original work that has not been previously published or submitted to another journal simultaneously.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Ensure that all sources are properly cited and acknowledged.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Provide accurate research data and findings.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Obtain appropriate ethical approval and informed consent when research involves human participants, where applicable.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Disclose potential conflicts of interest and sources of funding.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Ensure that all listed authors have made meaningful scholarly contributions.</span></li>\r\n</ul>\r\n<h2><strong>2. Responsibilities of Editors</strong></h2>\r\n<p><span style=\"font-weight: 400;\">Editors must:</span></p>\r\n<ul>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Evaluate manuscripts based on academic quality, relevance, and originality.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Maintain confidentiality throughout the editorial process.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Avoid discrimination based on personal background, gender, institutional affiliation, or other irrelevant characteristics.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Manage conflicts of interest objectively.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Make editorial decisions independently and responsibly.</span></li>\r\n</ul>\r\n<h2><strong>3. Responsibilities of Reviewers</strong></h2>\r\n<p><span style=\"font-weight: 400;\">Reviewers must:</span></p>\r\n<ul>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Provide objective, constructive, and evidence-based evaluations.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Maintain the confidentiality of manuscripts.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Avoid personal criticism or discriminatory comments.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Disclose potential conflicts of interest.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Complete reviews within the agreed timeline.</span></li>\r\n</ul>\r\n<h2><strong>4. Plagiarism and Research Misconduct</strong></h2>\r\n<p><span style=\"font-weight: 400;\">The journal does not tolerate plagiarism, data fabrication, data falsification, duplicate publication, or other forms of research misconduct. Suspected violations will be examined by the editorial team and may result in rejection, correction, or retraction where appropriate.</span></p>\r\n<h2><strong>5. Use of Artificial Intelligence</strong></h2>\r\n<p><span style=\"font-weight: 400;\">Authors remain fully responsible for the accuracy, originality, and integrity of their manuscripts. The use of generative AI tools for substantive content development, data analysis, or interpretation must be disclosed. AI tools cannot be listed as authors.</span></p>\r\n<h2><strong>6. Corrections and Retractions</strong></h2>\r\n<p><span style=\"font-weight: 400;\">The editorial team may issue corrections, expressions of concern, or retractions when significant errors or ethical violations are identified after publication.</span></p>\r\n<p><span style=\"font-weight: 400;\">The Femind follows established scholarly publishing ethics principles, including guidance from the Committee on Publication Ethics (COPE).</span></p>','string'),
(27,'en_US','remoteUrl','','string'),
(27,'en_US','title','Publication Ethics','string');
/*!40000 ALTER TABLE `navigation_menu_item_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `navigation_menu_items`
--

DROP TABLE IF EXISTS `navigation_menu_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `navigation_menu_items` (
  `navigation_menu_item_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `context_id` bigint(20) NOT NULL,
  `path` varchar(255) DEFAULT '',
  `type` varchar(255) DEFAULT '',
  PRIMARY KEY (`navigation_menu_item_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `navigation_menu_items`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `navigation_menu_items` WRITE;
/*!40000 ALTER TABLE `navigation_menu_items` DISABLE KEYS */;
INSERT INTO `navigation_menu_items` VALUES
(1,0,NULL,'NMI_TYPE_USER_REGISTER'),
(2,0,NULL,'NMI_TYPE_USER_LOGIN'),
(3,0,NULL,'NMI_TYPE_USER_DASHBOARD'),
(4,0,NULL,'NMI_TYPE_USER_DASHBOARD'),
(5,0,NULL,'NMI_TYPE_USER_PROFILE'),
(6,0,NULL,'NMI_TYPE_ADMINISTRATION'),
(7,0,NULL,'NMI_TYPE_USER_LOGOUT'),
(8,1,NULL,'NMI_TYPE_USER_REGISTER'),
(9,1,NULL,'NMI_TYPE_USER_LOGIN'),
(10,1,NULL,'NMI_TYPE_USER_DASHBOARD'),
(11,1,NULL,'NMI_TYPE_USER_DASHBOARD'),
(12,1,NULL,'NMI_TYPE_USER_PROFILE'),
(13,1,NULL,'NMI_TYPE_ADMINISTRATION'),
(14,1,NULL,'NMI_TYPE_USER_LOGOUT'),
(15,1,NULL,'NMI_TYPE_CURRENT'),
(16,1,NULL,'NMI_TYPE_ARCHIVES'),
(17,1,NULL,'NMI_TYPE_ANNOUNCEMENTS'),
(18,1,NULL,'NMI_TYPE_ABOUT'),
(19,1,NULL,'NMI_TYPE_ABOUT'),
(20,1,NULL,'NMI_TYPE_SUBMISSIONS'),
(21,1,NULL,'NMI_TYPE_EDITORIAL_TEAM'),
(22,1,NULL,'NMI_TYPE_PRIVACY'),
(23,1,NULL,'NMI_TYPE_CONTACT'),
(24,1,NULL,'NMI_TYPE_SEARCH'),
(25,1,'PlagiarismPolicy','NMI_TYPE_CUSTOM'),
(26,1,'PeerReview','NMI_TYPE_CUSTOM'),
(27,1,'PublicationEthics','NMI_TYPE_CUSTOM');
/*!40000 ALTER TABLE `navigation_menu_items` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `navigation_menus`
--

DROP TABLE IF EXISTS `navigation_menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `navigation_menus` (
  `navigation_menu_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `context_id` bigint(20) NOT NULL,
  `area_name` varchar(255) DEFAULT '',
  `title` varchar(255) NOT NULL,
  PRIMARY KEY (`navigation_menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `navigation_menus`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `navigation_menus` WRITE;
/*!40000 ALTER TABLE `navigation_menus` DISABLE KEYS */;
INSERT INTO `navigation_menus` VALUES
(1,0,'user','User Navigation Menu'),
(2,1,'user','User Navigation Menu'),
(3,1,'primary','Primary Navigation Menu');
/*!40000 ALTER TABLE `navigation_menus` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `notes`
--

DROP TABLE IF EXISTS `notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notes` (
  `note_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `assoc_type` bigint(20) NOT NULL,
  `assoc_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `date_created` datetime NOT NULL,
  `date_modified` datetime DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `contents` text DEFAULT NULL,
  PRIMARY KEY (`note_id`),
  KEY `notes_assoc` (`assoc_type`,`assoc_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `notes` WRITE;
/*!40000 ALTER TABLE `notes` DISABLE KEYS */;
INSERT INTO `notes` VALUES
(1,1048586,1,4,'2026-11-12 10:28:30','2026-11-12 10:28:30',NULL,NULL),
(2,1048586,2,4,'2026-11-12 10:29:57','2026-11-12 10:29:57',NULL,NULL),
(3,1048586,3,4,'2026-11-12 10:40:34','2026-11-12 10:40:34',NULL,NULL),
(4,1048586,4,4,'2026-11-12 10:41:56','2026-11-12 10:41:56',NULL,NULL),
(5,1048586,5,4,'2026-11-12 11:02:47','2026-11-12 11:02:47','[The Femind] Editorial Assignment','<p>Najwa Alifa:<br><br>The submission, \"Barriers for women in the workplace: A social psychological perspective,\" to The Femind: Journal of Psycology of women and Gender has been assigned to you to see through the editorial process in your role as Section Editor.<br><br>Submission URL: <a href=\'http://localhost/thefemind_ojs/index.php/thefemind/workflow/access/1\' class=\'submissionUrl-style-class\'>http://localhost/thefemind_ojs/index.php/thefemind/workflow/access/1</a><br>Username: sectioneditor_femind<br><br>Thank you.</p><br/><br/>\n________________________________________________________________________<br/>\n<a href=\"http://localhost/thefemind_ojs/index.php/thefemind\">The Femind: Journal of Psycology of women and Gender</a>'),
(6,1048586,6,8,'2026-11-12 13:02:40','2026-11-12 13:02:40',NULL,NULL),
(7,1048586,7,4,'2026-11-12 13:19:35','2026-11-12 13:19:35',NULL,NULL),
(8,1048586,8,4,'2026-11-12 13:34:13','2026-11-12 13:34:13','[The Femind] Request Galleys','<p>Nisa Aura: Nisa Aura<br><br>The submission \"Barriers for women in the workplace: A social psychological perspective\" to The Femind: Journal of Psycology of women and Gender now needs galleys laid out by following these steps.<br>1. Click on the Submission URL below.<br>2. Log into the journal and use the Production Ready files to create the galleys according to the journal\'s standards.<br>3. Upload the galleys to the Galley Files section.<br>4. Notify the Editor using Production Discussions that the galleys are uploaded and ready.<br><br>The Femind: Journal of Psycology of women and Gender URL: <a class=\"contextUrl-style-class\" href=\"http://localhost/thefemind_ojs/index.php/thefemind\">http://localhost/thefemind_ojs/index.php/thefemind</a><br>Submission URL: <a href=\'http://localhost/thefemind_ojs/index.php/thefemind/workflow/access/1\' class=\'submissionUrl-style-class\'>http://localhost/thefemind_ojs/index.php/thefemind/workflow/access/1</a><br>Username: layout_femind<br><br>If you are unable to undertake this work at this time or have any questions, please contact me. Thank you for your contribution to this journal.</p><br/><br/>\n________________________________________________________________________<br/>\n<a href=\"http://localhost/thefemind_ojs/index.php/thefemind\">The Femind: Journal of Psycology of women and Gender</a>');
/*!40000 ALTER TABLE `notes` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `notification_mail_list`
--

DROP TABLE IF EXISTS `notification_mail_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_mail_list` (
  `notification_mail_list_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `email` varchar(90) NOT NULL,
  `confirmed` smallint(6) NOT NULL DEFAULT 0,
  `token` varchar(40) NOT NULL,
  `context` bigint(20) NOT NULL,
  PRIMARY KEY (`notification_mail_list_id`),
  UNIQUE KEY `notification_mail_list_email_context` (`email`,`context`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_mail_list`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `notification_mail_list` WRITE;
/*!40000 ALTER TABLE `notification_mail_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `notification_mail_list` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `notification_settings`
--

DROP TABLE IF EXISTS `notification_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_settings` (
  `notification_id` bigint(20) NOT NULL,
  `locale` varchar(14) DEFAULT NULL,
  `setting_name` varchar(64) NOT NULL,
  `setting_value` text NOT NULL,
  `setting_type` varchar(6) NOT NULL COMMENT '(bool|int|float|string|object)',
  UNIQUE KEY `notification_settings_pkey` (`notification_id`,`locale`,`setting_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `notification_settings` WRITE;
/*!40000 ALTER TABLE `notification_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `notification_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `notification_subscription_settings`
--

DROP TABLE IF EXISTS `notification_subscription_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_subscription_settings` (
  `setting_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `setting_name` varchar(64) NOT NULL,
  `setting_value` text NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `context` bigint(20) NOT NULL,
  `setting_type` varchar(6) NOT NULL COMMENT '(bool|int|float|string|object)',
  PRIMARY KEY (`setting_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_subscription_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `notification_subscription_settings` WRITE;
/*!40000 ALTER TABLE `notification_subscription_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `notification_subscription_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `notification_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `context_id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `level` bigint(20) NOT NULL,
  `type` bigint(20) NOT NULL,
  `date_created` datetime NOT NULL,
  `date_read` datetime DEFAULT NULL,
  `assoc_type` bigint(20) DEFAULT NULL,
  `assoc_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`notification_id`),
  KEY `notifications_context_id_user_id` (`context_id`,`user_id`,`level`),
  KEY `notifications_context_id` (`context_id`,`level`),
  KEY `notifications_assoc` (`assoc_type`,`assoc_id`),
  KEY `notifications_user_id_level` (`user_id`,`level`)
) ENGINE=InnoDB AUTO_INCREMENT=231 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES
(25,1,4,2,16777217,'2026-11-12 10:12:51',NULL,1048585,1),
(27,1,0,2,16777243,'2026-11-12 10:12:54',NULL,1048585,1),
(28,1,0,2,16777245,'2026-11-12 10:12:54',NULL,1048585,1),
(32,1,5,3,16777255,'2026-11-12 11:02:45',NULL,1048585,1),
(36,1,0,2,16777236,'2026-11-12 12:00:23','2026-11-12 12:00:28',523,1),
(45,1,4,2,16777219,'2026-11-12 13:03:37',NULL,517,2),
(47,1,5,2,16777219,'2026-11-12 13:03:39',NULL,517,2),
(50,1,4,2,16777219,'2026-11-12 13:07:23',NULL,517,1),
(52,1,5,2,16777219,'2026-11-12 13:07:25',NULL,517,1),
(59,1,2,3,16777241,'2026-11-12 13:34:11',NULL,1048585,1),
(80,1,9,2,268435477,'2026-11-22 06:48:43',NULL,259,1),
(82,1,6,2,268435477,'2026-11-22 06:48:46',NULL,259,1),
(84,1,8,2,268435477,'2026-11-22 06:48:48',NULL,259,1),
(86,1,1,2,268435477,'2026-11-22 06:48:50',NULL,259,1),
(88,1,5,2,268435477,'2026-11-22 06:48:52',NULL,259,1),
(90,1,11,2,268435477,'2026-11-22 06:48:54',NULL,259,1),
(92,1,13,2,268435477,'2026-11-22 06:48:56',NULL,259,1),
(94,1,4,2,268435477,'2026-11-22 06:48:58',NULL,259,1),
(96,1,12,2,268435477,'2026-11-22 06:49:00',NULL,259,1),
(98,1,2,2,268435477,'2026-11-22 06:49:02',NULL,259,1),
(100,1,10,2,268435477,'2026-11-22 06:49:04',NULL,259,1),
(102,1,14,2,268435477,'2026-11-22 06:49:06',NULL,259,1),
(104,1,3,2,268435477,'2026-11-22 06:49:08',NULL,259,1),
(109,1,4,2,16777217,'2026-11-25 08:34:25',NULL,1048585,2),
(111,1,0,2,16777243,'2026-11-25 08:34:28',NULL,1048585,2),
(112,1,0,2,16777245,'2026-11-25 08:34:28',NULL,1048585,2),
(114,1,4,2,16777217,'2026-11-25 08:49:44',NULL,1048585,3),
(116,1,0,2,16777243,'2026-11-25 08:49:46',NULL,1048585,3),
(117,1,0,2,16777245,'2026-11-25 08:49:46',NULL,1048585,3),
(119,1,4,2,16777217,'2026-11-25 08:59:52',NULL,1048585,4),
(121,1,0,2,16777243,'2026-11-25 08:59:54',NULL,1048585,4),
(122,1,0,2,16777245,'2026-11-25 08:59:54',NULL,1048585,4),
(124,1,4,2,16777217,'2026-11-25 09:07:10',NULL,1048585,5),
(126,1,0,2,16777243,'2026-11-25 09:07:12',NULL,1048585,5),
(127,1,0,2,16777245,'2026-11-25 09:07:12',NULL,1048585,5),
(129,1,4,2,16777217,'2026-11-25 09:17:37',NULL,1048585,6),
(131,1,0,2,16777243,'2026-11-25 09:17:39',NULL,1048585,6),
(132,1,0,2,16777245,'2026-11-25 09:17:39',NULL,1048585,6),
(145,1,1,2,16777235,'2026-11-25 09:28:11',NULL,1048585,1),
(150,1,11,2,16777235,'2026-11-25 09:30:44',NULL,1048585,3),
(159,1,12,2,16777235,'2026-11-25 09:33:51',NULL,1048585,4),
(168,1,10,2,16777235,'2026-11-25 09:35:36',NULL,1048585,2),
(170,1,0,2,16777236,'2026-11-25 09:36:58','2026-11-25 09:37:04',523,2),
(179,1,0,2,16777236,'2026-11-25 09:40:16','2026-11-25 09:40:20',523,3),
(188,1,4,2,16777219,'2026-11-25 09:45:23',NULL,517,4),
(190,1,5,2,16777219,'2026-11-25 09:45:25',NULL,517,4),
(193,1,4,2,16777219,'2026-11-25 09:46:09',NULL,517,6),
(195,1,5,2,16777219,'2026-11-25 09:46:11',NULL,517,6),
(198,1,4,2,16777219,'2026-11-25 09:47:59',NULL,517,3),
(200,1,5,2,16777219,'2026-11-25 09:48:01',NULL,517,3),
(203,1,4,2,16777219,'2026-11-25 09:48:44',NULL,517,5),
(205,1,5,2,16777219,'2026-11-25 09:48:46',NULL,517,5),
(220,1,14,2,16777235,'2026-11-25 09:54:05',NULL,1048585,6),
(223,1,13,2,16777235,'2026-11-25 09:55:10',NULL,1048585,5);
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `oai_resumption_tokens`
--

DROP TABLE IF EXISTS `oai_resumption_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `oai_resumption_tokens` (
  `token` varchar(32) NOT NULL,
  `expire` bigint(20) NOT NULL,
  `record_offset` int(11) NOT NULL,
  `params` text DEFAULT NULL,
  UNIQUE KEY `oai_resumption_tokens_pkey` (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oai_resumption_tokens`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `oai_resumption_tokens` WRITE;
/*!40000 ALTER TABLE `oai_resumption_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `oai_resumption_tokens` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `plugin_settings`
--

DROP TABLE IF EXISTS `plugin_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `plugin_settings` (
  `plugin_name` varchar(80) NOT NULL,
  `context_id` bigint(20) NOT NULL,
  `setting_name` varchar(80) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL COMMENT '(bool|int|float|string|object)',
  UNIQUE KEY `plugin_settings_pkey` (`plugin_name`,`context_id`,`setting_name`),
  KEY `plugin_settings_plugin_name` (`plugin_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plugin_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `plugin_settings` WRITE;
/*!40000 ALTER TABLE `plugin_settings` DISABLE KEYS */;
INSERT INTO `plugin_settings` VALUES
('acronplugin',0,'crontab','[{\"className\":\"plugins.generic.usageStats.UsageStatsLoader\",\"frequency\":{\"hour\":24},\"args\":[\"autoStage\"]},{\"className\":\"plugins.generic.usageStats.UsageStatsLoader\",\"frequency\":{\"hour\":24},\"args\":[\"autoStage\"]},{\"className\":\"plugins.importexport.crossref.CrossrefInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.importexport.datacite.DataciteInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.importexport.doaj.DOAJInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.generic.usageStats.UsageStatsLoader\",\"frequency\":{\"hour\":24},\"args\":[\"autoStage\"]},{\"className\":\"plugins.importexport.crossref.CrossrefInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.importexport.datacite.DataciteInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.importexport.doaj.DOAJInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.generic.usageStats.UsageStatsLoader\",\"frequency\":{\"hour\":24},\"args\":[\"autoStage\"]},{\"className\":\"plugins.importexport.crossref.CrossrefInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.importexport.datacite.DataciteInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.importexport.doaj.DOAJInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.generic.usageStats.UsageStatsLoader\",\"frequency\":{\"hour\":24},\"args\":[\"autoStage\"]},{\"className\":\"plugins.importexport.crossref.CrossrefInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.importexport.datacite.DataciteInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.importexport.doaj.DOAJInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.generic.usageStats.UsageStatsLoader\",\"frequency\":{\"hour\":24},\"args\":[\"autoStage\"]},{\"className\":\"plugins.importexport.crossref.CrossrefInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.importexport.datacite.DataciteInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"plugins.importexport.doaj.DOAJInfoSender\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"lib.pkp.classes.task.ReviewReminder\",\"frequency\":{\"hour\":24},\"args\":[]},{\"className\":\"lib.pkp.classes.task.StatisticsReport\",\"frequency\":{\"day\":\"1\"},\"args\":[]},{\"className\":\"classes.tasks.SubscriptionExpiryReminder\",\"frequency\":{\"day\":\"1\"},\"args\":[]}]','object'),
('acronplugin',0,'enabled','1','bool'),
('additionalmenu',1,'blockTitle','{\"en_US\":\"additionalmenu\"}','object'),
('additionalmenu',1,'showName','1','string'),
('citationstylelanguageplugin',1,'enabled','1','bool'),
('customblockmanagerplugin',1,'blocks','{\"1\":\"template\",\"2\":\"mainmenu\",\"3\":\"information\",\"7\":\"submit\"}','object'),
('customblockmanagerplugin',1,'enabled','1','bool'),
('defaultthemeplugin',0,'enabled','1','bool'),
('defaultthemeplugin',1,'baseColour','#C54B8C','string'),
('defaultthemeplugin',1,'enabled','1','bool'),
('defaultthemeplugin',1,'showDescriptionInJournalIndex','false','string'),
('defaultthemeplugin',1,'typography','notoSans','string'),
('defaultthemeplugin',1,'useHomepageImageAsHeader','false','string'),
('developedbyblockplugin',0,'enabled','0','bool'),
('developedbyblockplugin',0,'seq','0','int'),
('developedbyblockplugin',1,'enabled','0','bool'),
('developedbyblockplugin',1,'seq','0','int'),
('doipubidplugin',1,'doiIssueSuffixPattern',NULL,'string'),
('doipubidplugin',1,'doiPrefix','10.0000','string'),
('doipubidplugin',1,'doiPublicationSuffixPattern',NULL,'string'),
('doipubidplugin',1,'doiRepresentationSuffixPattern',NULL,'string'),
('doipubidplugin',1,'doiSuffix','default','string'),
('doipubidplugin',1,'enabled','1','bool'),
('doipubidplugin',1,'enableIssueDoi','1','bool'),
('doipubidplugin',1,'enablePublicationDoi','1','bool'),
('doipubidplugin',1,'enableRepresentationDoi','1','bool'),
('dublincoremetaplugin',1,'enabled','1','bool'),
('focus-and-scoupe',1,'blockTitle','{\"en_US\":\"focusandscoupe\"}','object'),
('focus-and-scoupe',1,'showName','1','string'),
('googlescholarplugin',1,'enabled','1','bool'),
('htmlarticlegalleyplugin',1,'enabled','1','bool'),
('indexing',1,'blockTitle','{\"en_US\":\"indexing\"}','object'),
('indexing',1,'showName','1','string'),
('information',1,'blockContent','{\"en_US\":\"<p><a href=\"/index.php/thefemind/PublicationFrequency\">Publication Frequency</a></p>\r\n<p><a href=\"/index.php/thefemind/AuthorAgreement\">Author Agreement &amp; Zero APC Policy</a></p>\"}','object'),
('information',1,'blockTitle','{\"en_US\":\"information\"}','object'),
('information',1,'enabled','1','bool'),
('information',1,'showName','1','string'),
('informationblockplugin',1,'enabled','1','bool'),
('informationblockplugin',1,'seq','7','int'),
('languagetoggleblockplugin',0,'enabled','1','bool'),
('languagetoggleblockplugin',0,'seq','4','int'),
('languagetoggleblockplugin',1,'enabled','1','bool'),
('languagetoggleblockplugin',1,'seq','4','int'),
('lensgalleyplugin',1,'enabled','1','bool'),
('mainmenu',1,'blockContent','{\"en_US\":\"<p><a href=\"/index.php/thefemind/FocusandScoupe\">Focus and Scope</a></p>\r\n<p><a href=\"/index.php/thefemind/PlagiarismPolicy\">Plagiarism Policy</a></p>\r\n<p><a href=\"/index.php/thefemind/Reviewers\">Reviewer Board</a></p>\r\n<p><a href=\"/index.php/thefemind/PeerReview\">Peer Review Process</a></p>\r\n<p><a href=\"/index.php/thefemind/PublicationEthics\">Publication Ethics</a></p>\"}','object'),
('mainmenu',1,'blockTitle','{\"en_US\":\"main menu\"}','object'),
('mainmenu',1,'enabled','1','bool'),
('mainmenu',1,'showName','1','string'),
('pdfjsviewerplugin',1,'enabled','1','bool'),
('resolverplugin',1,'enabled','1','bool'),
('staticpagesplugin',1,'enabled','1','bool'),
('submit',1,'blockContent','{\"en_US\":\"&lt;br data-mce-bogus=\\\"1\\\"&gt;\"}','object'),
('submit',1,'blockTitle','{\"en_US\":\"submit\"}','object'),
('submit',1,'enabled','1','bool'),
('submit',1,'showName','1','string'),
('subscriptionblockplugin',1,'enabled','1','bool'),
('subscriptionblockplugin',1,'seq','2','int'),
('template',1,'blockContent','{\"en_US\":\"<p><a href=\\\"https:\\/\\/drive.google.com\\/drive\\/folders\\/1hK0M31ip93EznxKnMLJETpky3MMJKY9W?usp=drive_link\\\">Template Artikel<\\/a><\\/p>\"}','object'),
('template',1,'blockTitle','{\"en_US\":\"template\"}','object'),
('template',1,'enabled','1','bool'),
('template',1,'showName','1','string'),
('tinymceplugin',0,'enabled','1','bool'),
('tinymceplugin',1,'enabled','1','bool'),
('tools',1,'blockTitle','{\"en_US\":\"tools\"}','object'),
('tools',1,'showName',NULL,'string'),
('usageeventplugin',0,'enabled','1','bool'),
('usageeventplugin',0,'uniqueSiteId','6af413e46c55e','string'),
('usagestatsplugin',0,'accessLogFileParseRegex','/^(?P<ip>\\S+) \\S+ \\S+ \\[(?P<date>.*?)\\] \"\\S+ (?P<url>\\S+).*?\" (?P<returnCode>\\S+) \\S+ \".*?\" \"(?P<userAgent>.*?)\"/','string'),
('usagestatsplugin',0,'chartType','bar','string'),
('usagestatsplugin',0,'createLogFiles','1','bool'),
('usagestatsplugin',0,'datasetMaxCount','4','string'),
('usagestatsplugin',0,'enabled','1','bool'),
('usagestatsplugin',0,'optionalColumns','[\"city\",\"region\"]','object'),
('visitor',1,'blockTitle','{\"en_US\":\"Visitor\"}','object'),
('visitor',1,'showName','1','string'),
('webfeedplugin',1,'displayItems','1','bool'),
('webfeedplugin',1,'displayPage','homepage','string'),
('webfeedplugin',1,'enabled','1','bool');
/*!40000 ALTER TABLE `plugin_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `publication_categories`
--

DROP TABLE IF EXISTS `publication_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_categories` (
  `publication_id` bigint(20) NOT NULL,
  `category_id` bigint(20) NOT NULL,
  UNIQUE KEY `publication_categories_id` (`publication_id`,`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `publication_categories`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `publication_categories` WRITE;
/*!40000 ALTER TABLE `publication_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `publication_categories` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `publication_galley_settings`
--

DROP TABLE IF EXISTS `publication_galley_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_galley_settings` (
  `galley_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  UNIQUE KEY `publication_galley_settings_pkey` (`galley_id`,`locale`,`setting_name`),
  KEY `publication_galley_settings_galley_id` (`galley_id`),
  KEY `publication_galley_settings_name_value` (`setting_name`(50),`setting_value`(150))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `publication_galley_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `publication_galley_settings` WRITE;
/*!40000 ALTER TABLE `publication_galley_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `publication_galley_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `publication_galleys`
--

DROP TABLE IF EXISTS `publication_galleys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_galleys` (
  `galley_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `locale` varchar(14) DEFAULT NULL,
  `publication_id` bigint(20) NOT NULL,
  `label` varchar(255) DEFAULT NULL,
  `submission_file_id` bigint(20) unsigned DEFAULT NULL,
  `seq` double(8,2) NOT NULL DEFAULT 0.00,
  `remote_url` varchar(2047) DEFAULT NULL,
  `is_approved` smallint(6) NOT NULL DEFAULT 0,
  `url_path` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`galley_id`),
  KEY `publication_galleys_publication_id` (`publication_id`),
  KEY `publication_galleys_url_path` (`url_path`),
  KEY `publication_galleys_submission_file_id_foreign` (`submission_file_id`),
  CONSTRAINT `publication_galleys_submission_file_id_foreign` FOREIGN KEY (`submission_file_id`) REFERENCES `submission_files` (`submission_file_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `publication_galleys`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `publication_galleys` WRITE;
/*!40000 ALTER TABLE `publication_galleys` DISABLE KEYS */;
INSERT INTO `publication_galleys` VALUES
(2,'en_US',1,'PDF',8,0.00,'',0,''),
(3,'en_US',2,'PDF',24,0.00,'',0,''),
(4,'en_US',3,'PDF',25,0.00,'',0,''),
(6,'en_US',4,'PDF',27,0.00,'',0,''),
(7,'en_US',5,'PDF',28,0.00,'',0,''),
(8,'en_US',6,'PDF',29,0.00,'',0,'');
/*!40000 ALTER TABLE `publication_galleys` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `publication_settings`
--

DROP TABLE IF EXISTS `publication_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `publication_settings` (
  `publication_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  UNIQUE KEY `publication_settings_pkey` (`publication_id`,`locale`,`setting_name`),
  KEY `publication_settings_publication_id` (`publication_id`),
  KEY `publication_settings_name_value` (`setting_name`(50),`setting_value`(150))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `publication_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `publication_settings` WRITE;
/*!40000 ALTER TABLE `publication_settings` DISABLE KEYS */;
INSERT INTO `publication_settings` VALUES
(1,'','categoryIds','[]'),
(1,'','citationsRaw','Alonso-Almeida, M. M., Perramon, J., & Bagur-Femenias, L. (2017). Leadership styles and corporate social responsibility management: Analysis from a gender perspective. Business Ethics, the Environment & Responsibility, 26(2), 147-161. https://doi.org/10.1111/beer.12139\nEagly, A. H., & Karau, S. J. (2002). Role congruity theory of prejudice toward female leaders. Psychological Review, 109(3), 573-598. https://doi.org/10.1037/0033-295X.109.3.573\nEagly, A. H., & Koenig, A. M. (2021). The vicious cycle linking stereotypes and social roles. Current Directions in Psychological Science, 30(4), 343-350. https://doi.org/10.1177/09637214211013775\nHeilman, M. E. (2012). Gender stereotypes and workplace bias. Research in Organizational Behavior, 32, 113-135. https://doi.org/10.1016/j.riob.2012.11.003\nRudman, L. A., Moss-Racusin, C. A., Phelan, J. E., & Nauts, S. (2012). Status incongruity and backlash effects: Defending the gender hierarchy motivates prejudice against female leaders. Journal of Experimental Social Psychology, 48(1), 165-179. https://doi.org/10.1016/j.jesp.2011.10.008'),
(1,'','copyrightYear','2026'),
(1,'','issueId','1'),
(1,'','licenseUrl','https://creativecommons.org/licenses/by/4.0'),
(1,'','pages','4-23'),
(1,'','pub-id::doi','10.0000/thefemind.v1i1.1'),
(1,'en_US','abstract','<p>We present a social psychological perspective on the barri- ers that women face in the workplace. We begin by review- ing the prevailing theories of gender differences such as social role theory, role congruity theory, and prescriptive gender norms and stereotypes and then extrapolate from these social psychological mechanisms for gender differ- ences in organizations to explain various barriers, including discrimination, prejudice, performance devaluation, back- lash, and more. The genesis of many of these barriers thus result from the prescriptive, at times constrictive, social expectations that influence both the external social sanc- tions applied to women\'s behavior as well as women\'s indi- vidual preferences. We then review four domains in which women and men differ in their preferences and behavior in the workplace: leadership, decision-making, negotiation, and influence. Finally, we acknowledge how the concept of gender is continuing to evolve, discuss its implications for economic inequality, and pose questions that will update our understanding of women in the workplace in the future.</p>'),
(1,'en_US','copyrightHolder','Nira Amalia'),
(1,'en_US','coverage','Amerika Serikat; data ketenagakerjaan 1979–2022'),
(1,'en_US','prefix',''),
(1,'en_US','rights','Copyright (c) 2026 Nira Amalia. Licensed under Creative Commons Attribution 4.0 International (CC BY 4.0).'),
(1,'en_US','source','The Femind: Journal of Psychology of Women and Gender; Vol. 1 No. 1 (2026); 4-23; e-ISSN: 2337-4845; p-ISSN: 2620-7486'),
(1,'en_US','subtitle',''),
(1,'en_US','title','Barriers for women in the workplace: A social psychological perspective'),
(1,'en_US','type','Peer-reviewed Article; Literature Review Article'),
(2,'','categoryIds','[]'),
(2,'','citationsRaw','Akhtar, S., & Barlow, J. (2018). Forgiveness Therapy for the Promotion of Mental Well-Being: A Systematic Review and Meta-Analysis. Trauma, Violence, & Abuse, 19, 107-122. https://doi.org/10.1177/1524838016637079\nChu, Y.-C., Wang, H.-H., Chou, F., Hsu, Y.-F., & Liao, K.-L. (2023). Outcomes of trauma-informed care on the psychological health of women experiencing intimate partner violence. Journal of Psychiatric and Mental Health Nursing. https://doi.org/10.1111/jpm.12976\nDokkedahl, S., Kirubakaran, R., Bech-Hansen, D., Kristensen, T., & Elklit, A. (2022). The psychological subtype of intimate partner violence and its effect on mental health. Systematic Reviews, 11. https://doi.org/10.1186/s13643-022-02025-z\nSardinha, L., Maheu-Giroux, M., Stockl, H., Meyer, S., & Garcia-Moreno, C. (2022). Global, regional, and national prevalence estimates of physical or sexual intimate partner violence against women. The Lancet, 399, 803-813. https://doi.org/10.1016/s0140-6736(21)02664-7'),
(2,'','copyrightYear','2026'),
(2,'','issueId','1'),
(2,'','licenseUrl','https://creativecommons.org/licenses/by/4.0'),
(2,'','pages','21-36'),
(2,'','pub-id::doi','10.0000/thefemind.v1i1.2'),
(2,'en_US','abstract','<p>Violence against women is a complex global issue involving human rights violations and gender inequality. In Indonesia, recorded cases of violence against women reached 23,529 in 2024, covering physical, psychological, sexual, and economic violence. However, many cases go unreported because of social stigma, cultural pressure, and threats from perpetrators. This study aims to explore the psychological challenges faced by victims of violence and the recovery strategies that can be applied. A qualitative approach with a literature review method was used to analyse data from relevant sources published in the last ten years. The research process consisted of data collection, analysis, and synthesis of findings, focusing on psychological, social, and legal interventions. The findings reveal significant physical, psychological, and economic impacts of violence, including mental health disorders such as PTSD, depression, and anxiety. The proposed interventions include psychological therapies such as Cognitive Behavioral Therapy (CBT), humanistic therapy, and the psychosocial readiness model. In addition, preventive measures such as gender equality education, fair law enforcement, and the provision of counselling services are the main recommendations. This study contributes to the development of more effective policies for preventing and handling violence against women, with the hope of creating a safe environment that supports victims\' recovery.</p>'),
(2,'en_US','copyrightHolder','Isabella Grace'),
(2,'en_US','coverage','Indonesia; literatur 10 tahun terakhir'),
(2,'en_US','rights','Copyright (c) 2026 Isabella Grace. Licensed under Creative Commons Attribution 4.0 International (CC BY 4.0).'),
(2,'en_US','source','The Femind: Journal of Psychology of Women and Gender; Vol. 1 No. 1 (2026); 21-36; e-ISSN: 2337-4845; p-ISSN: 2620-7486'),
(2,'en_US','title','Kekerasan terhadap Perempuan: Tantangan dan Solusi Psikologis'),
(2,'en_US','type','Peer-reviewed Article; Original Research Article'),
(3,'','categoryIds','[]'),
(3,'','citationsRaw','Cash, T. F., & Smolak, L. (2011). Body image: A handbook of science, practice, and prevention (2nd ed.). The Guilford Press.\nHodgkinson, E. L., Smith, D. M., & Wittkowski, A. (2014). Women\'s experiences of their pregnancy and postpartum body image: A systematic review and meta-synthesis. BMC Pregnancy and Childbirth, 14(1), 1-11. https://doi.org/10.1186/1471-2393-14-330\nHoman, K. J., & Tylka, T. L. (2018). Development and exploration of the gratitude model of body appreciation in women. Body Image, 25, 14-22. https://doi.org/10.1016/j.bodyim.2018.01.008\nTylka, T. L., & Wood-Barcalow, N. L. (2015). What is and what is not positive body image? Conceptual foundations and construct definition. Body Image, 14, 118-129. https://doi.org/10.1016/j.bodyim.2015.04.001'),
(3,'','copyrightYear','2026'),
(3,'','issueId','1'),
(3,'','licenseUrl','https://creativecommons.org/licenses/by/4.0'),
(3,'','pages','37-46'),
(3,'','pub-id::doi','10.0000/thefemind.v1i1.3'),
(3,'en_US','abstract','<p>The process of giving birth gives rise to feelings of happiness, but often there are feelings of body dissatisfaction and an inability to accept oneself. Previous studies examined body image and self-acceptance but with different subjects and different variable positions. This research aims to determine the relationship between self-acceptance and body image in women who have given birth. The method used is quantitative correlational. The sample was 389 women aged 22–40 years who had given birth to children aged 0–36 months. The sampling technique is purposive sampling. Research data was collected through the Self-Acceptance Scale and Body Image Scale. Research data was analyzed using Spearman\'s rho correlation test IBM SPSS 26.0 for Windows program. The results show that self-acceptance has a significant, strong, and positive relationship (p &lt; .001; r = .659) with body image. Meaning, the higher the self-acceptance, the higher the body image. On the other hand, the lower the self-acceptance, the lower the body image. The results of this research contribute to psychological science, especially regarding the relationship between self-acceptance and body image in women who have given birth. The results of the research also open up a new perspective in women who have given birth that self-acceptance after giving birth will help create a positive body image.</p>'),
(3,'en_US','copyrightHolder','Jasmine Althea'),
(3,'en_US','coverage','Bali, Indonesia (Denpasar, Badung, Gianyar, Tabanan, Negara)'),
(3,'en_US','prefix',''),
(3,'en_US','rights','Copyright (c) 2026 Jasmine Althea. Licensed under Creative Commons Attribution 4.0 International (CC BY 4.0).'),
(3,'en_US','source','The Femind: Journal of Psychology of Women and Gender; Vol. 1 No. 1 (2026); 37-46; e-ISSN: 2337-4845; p-ISSN: 2620-7486'),
(3,'en_US','subtitle',''),
(3,'en_US','title','Keterkaitan Self-Acceptance dan Body Image pada Perempuan yang Telah Melahirkan'),
(3,'en_US','type','Peer-reviewed Article; Original Research Article'),
(3,'id_ID','abstract',''),
(3,'id_ID','prefix',''),
(3,'id_ID','subtitle',''),
(3,'id_ID','title',''),
(4,'','categoryIds','[]'),
(4,'','citationsRaw','Arfianto, M. A., Mustikasari, M., & Wardani, I. Y. (2020). Is social support related to psychological wellbeing in working mother? Jurnal Keperawatan Jiwa, 8(4), 505-514. https://doi.org/10.26714/jkj.8.4.2020.505-514\nCutrona, C. E., & Russell, D. (1987). The provisions of social relationships and adaptation to stress. Advances in Personal Relationships, 1, 37-67.\nObrenovic, B., Jianguo, D., Khudaykulov, A., & Khan, M. A. S. (2020). Work-Family Conflict Impact on Psychological Safety and Psychological Well-Being. Frontiers in Psychology, 11, 475. https://doi.org/10.3389/fpsyg.2020.00475\nRyff, C. D. (2014). Psychological well-being revisited: Advances in the science and practice of eudaimonia. Psychotherapy and Psychosomatics, 83(1), 10-28. https://doi.org/10.1159/000353263'),
(4,'','copyrightYear','2026'),
(4,'','issueId','1'),
(4,'','licenseUrl','https://creativecommons.org/licenses/by/4.0'),
(4,'','pages','47-58'),
(4,'','pub-id::doi','10.0000/thefemind.v1i1.4'),
(4,'en_US','abstract','<p>Working mothers in Indonesia are expected to balance their professional duties while consistently fulfilling their domestic obligations. Hence, their psychological well-being is crucial to maintaining the sustainability of both roles. Although support from family and the workplace are considered influential to working mother’s psychological well-being, there is limited research examining the relationship between the two. This study aims to investigate the relationship between perceived social support and psychological well-being among working mothers in Indonesia. This research used a quantitative non-experimental method and a correlational study design. A sample of 617 working mothers in Indonesia was taken using a purposive sampling technique. The instruments used involved the Psychological Well-being (PWB) scale by Ryff and the Social Provision Scales (SPS) by Cutrona and Russell. The results of the study indicate that the majority of respondents have high levels of psychological well-being and perceived social support. Spearman correlation tests confirm a strong and significant positive relationship between perceived social support and the psychological well-being of working mothers (r = .654, p &lt; .01). These findings highlight the importance of perceived social support in enhancing the psychological well-being of working mothers.</p>'),
(4,'en_US','copyrightHolder','Selena Arunika'),
(4,'en_US','coverage','Indonesia (ibu bekerja, survei daring)'),
(4,'en_US','prefix',''),
(4,'en_US','rights','Copyright (c) 2026 Selena Arunika. Licensed under Creative Commons Attribution 4.0 International (CC BY 4.0).'),
(4,'en_US','source','The Femind: Journal of Psychology of Women and Gender; Vol. 1 No. 1 (2026); 47-58; e-ISSN: 2337-4845; p-ISSN: 2620-7486'),
(4,'en_US','subtitle',''),
(4,'en_US','title','Hubungan Perceived Social Support dengan Psychological Well-Being pada Ibu Bekerja'),
(4,'en_US','type','Peer-reviewed Article; Original Research Article'),
(4,'id_ID','abstract',''),
(4,'id_ID','prefix',''),
(4,'id_ID','subtitle',''),
(4,'id_ID','title',''),
(5,'','categoryIds','[]'),
(5,'','citationsRaw','Bandura, A. (1998). Personal and collective efficacy in human adaptation and change. Advances in Psychological Science, 1, 51-71.\nCotter, D. A., Hermsen, J. M., Ovadia, S., & Vanneman, R. (2007). The glass ceiling effect. Social Forces, 80(2), 655-681. https://doi.org/10.1353/sof.2001.0091\nPurcell, D., MacArthur, K. R., & Samblanet, S. (2010). Gender and the glass ceiling at work. Sociology Compass, 4(9), 705-717. https://doi.org/10.1111/j.1751-9020.2010.00304.x\nSoleymanpour Omran, M., Alizadeh, H., & Esmaeeli, B. (2019). The analysis of glass ceiling phenomenon in the promotion of women\'s abilities in organizations. International Journal of Organizational Leadership, 4(3), 315-323. https://doi.org/10.33844/ijol.2015.60323'),
(5,'','copyrightYear','2026'),
(5,'','issueId','1'),
(5,'','licenseUrl','https://creativecommons.org/licenses/by/4.0'),
(5,'','pages','59-64'),
(5,'','pub-id::doi','10.0000/thefemind.v1i1.5'),
(5,'en_US','abstract','<p>Glass ceiling refers to the obstruction of opportunities for female employees to get promoted to higher positions, despite being qualified and having achievements, due to gender discrimination. This study aimed to identify the relationship between gender stereotypes and self-efficacy with the glass ceiling phenomenon experienced by female civil servants in Central Java. Sixty female civil servants were involved as samples. This study used three instruments: glass ceiling scale (α = 0.855), gender stereotypes scale (α = 0.933), and self-efficacy scale (α = 0.879). The data was processed using linear regression analysis. The findings revealed that there was a strong correlation (r = 0.803) between gender stereotypes (β1 = 0.377) and self-efficacy (β2 = -0.431) with the glass ceiling phenomenon experienced by female civil servants in Central Java.</p>'),
(5,'en_US','copyrightHolder','Keisha Amara'),
(5,'en_US','coverage','Bappeda Provinsi Jawa Tengah, Indonesia'),
(5,'en_US','prefix',''),
(5,'en_US','rights','Copyright (c) 2026 Keisha Amara. Licensed under Creative Commons Attribution 4.0 International (CC BY 4.0).'),
(5,'en_US','source','The Femind: Journal of Psychology of Women and Gender; Vol. 1 No. 1 (2026); 59-64; e-ISSN: 2337-4845; p-ISSN: 2620-7486'),
(5,'en_US','subtitle',''),
(5,'en_US','title','Gender Stereotypes and Self-Efficacy as Determinants of the Glass Ceiling Effect: A Study of Female Civil Servants in Central Java'),
(5,'en_US','type','Peer-reviewed Article; Original Research Article'),
(5,'id_ID','abstract',''),
(5,'id_ID','prefix',''),
(5,'id_ID','subtitle',''),
(5,'id_ID','title',''),
(6,'','categoryIds','[]'),
(6,'','citationsRaw','Burns, R. B. (1993). Konsep diri: Teori, pengukuran, perkembangan, dan perilaku. Arcan.\nCalhoun, J. F., & Acocella, J. R. (1995). Psikologi tentang penyesuaian diri dan hubungan kemanusiaan. IKIP Semarang Press.\nHurlock, E. B. (1999). Psikologi perkembangan: Suatu pendekatan sepanjang rentang kehidupan. Erlangga.\nRakhmat, J. (2007). Psikologi komunikasi (Cet. ke-25). Remaja Rosdakarya.'),
(6,'','copyrightYear','2026'),
(6,'','issueId','1'),
(6,'','licenseUrl','https://creativecommons.org/licenses/by/4.0'),
(6,'','pages','65-71'),
(6,'','pub-id::doi','10.0000/thefemind.v1i1.6'),
(6,'en_US','abstract','<p>Stereotypes about women\'s lower self-concept than men not only found in everyday speaking, but is also supported by the results of research and scientific studies. Some stereotypes that have rooted and considered as absolutely truth in the society like women not independent, timid, indecisive, not suitable to be a leader, and irrational. These kinds of stereotypes cause some impacts on women perceptions themselves. Actually this is a form of self-concept that inadvertently learned and eventually internalized in women. In other words, a stereotype has been shackled feelings, thoughts and perspectives of women against themselves which affects the low self-esteem.</p>'),
(6,'en_US','copyrightHolder','Alya Maharani'),
(6,'en_US','coverage','Indonesia (kajian pustaka)'),
(6,'en_US','prefix',''),
(6,'en_US','rights','Copyright (c) 2026 Alya Maharani. Licensed under Creative Commons Attribution 4.0 International (CC BY 4.0).'),
(6,'en_US','source','The Femind: Journal of Psychology of Women and Gender; Vol. 1 No. 1 (2026); 65-71; e-ISSN: 2337-4845; p-ISSN: 2620-7486'),
(6,'en_US','subtitle',''),
(6,'en_US','title','Pengaruh Stereotype Gender terhadap Konsep Diri Perempuan'),
(6,'en_US','type','Peer-reviewed Article; Conceptual and Theoretical Article'),
(6,'id_ID','abstract',''),
(6,'id_ID','prefix',''),
(6,'id_ID','subtitle',''),
(6,'id_ID','title','');
/*!40000 ALTER TABLE `publication_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `publications`
--

DROP TABLE IF EXISTS `publications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `publications` (
  `publication_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `access_status` bigint(20) DEFAULT 0,
  `date_published` date DEFAULT NULL,
  `last_modified` datetime DEFAULT NULL,
  `locale` varchar(14) DEFAULT NULL,
  `primary_contact_id` bigint(20) DEFAULT NULL,
  `section_id` bigint(20) DEFAULT NULL,
  `seq` double(8,2) NOT NULL DEFAULT 0.00,
  `submission_id` bigint(20) NOT NULL,
  `status` smallint(6) NOT NULL DEFAULT 1,
  `url_path` varchar(64) DEFAULT NULL,
  `version` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`publication_id`),
  KEY `publications_submission_id` (`submission_id`),
  KEY `publications_section_id` (`section_id`),
  KEY `publications_url_path` (`url_path`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `publications`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `publications` WRITE;
/*!40000 ALTER TABLE `publications` DISABLE KEYS */;
INSERT INTO `publications` VALUES
(1,0,'2026-11-22','2026-11-25 11:11:44','en_US',1,1,1.00,1,3,NULL,1),
(2,0,'2026-11-25','2026-11-25 11:16:13','en_US',3,1,2.00,2,3,NULL,1),
(3,0,'2026-11-25','2026-11-25 11:28:09','en_US',4,1,3.00,3,3,NULL,1),
(4,0,'2026-11-25','2026-11-25 11:31:03','en_US',5,1,4.00,4,3,NULL,1),
(5,0,'2026-11-25','2026-11-25 11:32:56','en_US',6,1,5.00,5,3,NULL,1),
(6,0,'2026-11-25','2026-11-25 11:34:31','en_US',7,1,6.00,6,3,NULL,1);
/*!40000 ALTER TABLE `publications` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `queries`
--

DROP TABLE IF EXISTS `queries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `queries` (
  `query_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `assoc_type` bigint(20) NOT NULL,
  `assoc_id` bigint(20) NOT NULL,
  `stage_id` smallint(6) NOT NULL,
  `seq` double(8,2) NOT NULL DEFAULT 0.00,
  `date_posted` datetime DEFAULT NULL,
  `date_modified` datetime DEFAULT NULL,
  `closed` smallint(6) NOT NULL DEFAULT 0,
  PRIMARY KEY (`query_id`),
  KEY `queries_assoc_id` (`assoc_type`,`assoc_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `queries`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `queries` WRITE;
/*!40000 ALTER TABLE `queries` DISABLE KEYS */;
INSERT INTO `queries` VALUES
(5,1048585,1,1,1.00,NULL,NULL,0),
(8,1048585,1,5,2.00,NULL,NULL,0);
/*!40000 ALTER TABLE `queries` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `query_participants`
--

DROP TABLE IF EXISTS `query_participants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `query_participants` (
  `query_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  UNIQUE KEY `query_participants_pkey` (`query_id`,`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `query_participants`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `query_participants` WRITE;
/*!40000 ALTER TABLE `query_participants` DISABLE KEYS */;
INSERT INTO `query_participants` VALUES
(5,4),
(5,5),
(8,2),
(8,4);
/*!40000 ALTER TABLE `query_participants` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `queued_payments`
--

DROP TABLE IF EXISTS `queued_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `queued_payments` (
  `queued_payment_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `date_created` datetime NOT NULL,
  `date_modified` datetime NOT NULL,
  `expiry_date` date DEFAULT NULL,
  `payment_data` text DEFAULT NULL,
  PRIMARY KEY (`queued_payment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `queued_payments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `queued_payments` WRITE;
/*!40000 ALTER TABLE `queued_payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `queued_payments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `review_assignments`
--

DROP TABLE IF EXISTS `review_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_assignments` (
  `review_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `submission_id` bigint(20) NOT NULL,
  `reviewer_id` bigint(20) NOT NULL,
  `competing_interests` text DEFAULT NULL,
  `recommendation` smallint(6) DEFAULT NULL,
  `date_assigned` datetime DEFAULT NULL,
  `date_notified` datetime DEFAULT NULL,
  `date_confirmed` datetime DEFAULT NULL,
  `date_completed` datetime DEFAULT NULL,
  `date_acknowledged` datetime DEFAULT NULL,
  `date_due` datetime DEFAULT NULL,
  `date_response_due` datetime DEFAULT NULL,
  `last_modified` datetime DEFAULT NULL,
  `reminder_was_automatic` smallint(6) NOT NULL DEFAULT 0,
  `declined` smallint(6) NOT NULL DEFAULT 0,
  `cancelled` smallint(6) NOT NULL DEFAULT 0,
  `reviewer_file_id` bigint(20) DEFAULT NULL,
  `date_rated` datetime DEFAULT NULL,
  `date_reminded` datetime DEFAULT NULL,
  `quality` smallint(6) DEFAULT NULL,
  `review_round_id` bigint(20) NOT NULL,
  `stage_id` smallint(6) NOT NULL,
  `review_method` smallint(6) NOT NULL DEFAULT 1,
  `round` smallint(6) NOT NULL DEFAULT 1,
  `step` smallint(6) NOT NULL DEFAULT 1,
  `review_form_id` bigint(20) DEFAULT NULL,
  `unconsidered` smallint(6) DEFAULT NULL,
  PRIMARY KEY (`review_id`),
  KEY `review_assignments_submission_id` (`submission_id`),
  KEY `review_assignments_reviewer_id` (`reviewer_id`),
  KEY `review_assignments_form_id` (`review_form_id`),
  KEY `review_assignments_reviewer_review` (`reviewer_id`,`review_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review_assignments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `review_assignments` WRITE;
/*!40000 ALTER TABLE `review_assignments` DISABLE KEYS */;
INSERT INTO `review_assignments` VALUES
(1,1,9,NULL,1,'2026-11-12 12:10:05','2026-11-12 12:10:05','2026-11-12 13:06:41','2026-11-12 13:07:27',NULL,'2026-12-10 00:00:00','2026-12-10 00:00:00','2026-11-12 13:07:27',0,0,0,NULL,NULL,NULL,NULL,1,3,2,1,4,NULL,0),
(2,1,8,NULL,1,'2026-11-12 12:14:13','2026-11-12 12:14:13','2026-11-12 12:31:05','2026-11-12 13:03:41',NULL,'2026-12-10 00:00:00','2026-12-10 00:00:00','2026-11-12 13:03:41',0,0,0,NULL,NULL,NULL,NULL,1,3,2,1,4,NULL,0),
(3,5,9,NULL,1,'2026-11-25 09:37:54','2026-11-25 09:37:54','2026-11-25 09:47:40','2026-11-25 09:48:03',NULL,'2026-12-23 00:00:00','2026-12-23 00:00:00','2026-11-25 09:48:03',0,0,0,NULL,NULL,NULL,NULL,2,3,2,1,4,NULL,0),
(4,5,8,NULL,1,'2026-11-25 09:38:25','2026-11-25 09:38:25','2026-11-25 09:44:40','2026-11-25 09:45:27',NULL,'2026-12-23 00:00:00','2026-12-23 00:00:00','2026-11-25 09:45:27',0,0,0,NULL,NULL,NULL,NULL,2,3,2,1,4,NULL,0),
(5,6,9,NULL,1,'2026-11-25 09:40:33','2026-11-25 09:40:33','2026-11-25 09:48:28','2026-11-25 09:48:48',NULL,'2026-12-23 00:00:00','2026-12-23 00:00:00','2026-11-25 09:48:48',0,0,0,NULL,NULL,NULL,NULL,3,3,2,1,4,NULL,0),
(6,6,8,NULL,1,'2026-11-25 09:41:46','2026-11-25 09:41:46','2026-11-25 09:45:49','2026-11-25 09:46:13',NULL,'2026-12-23 00:00:00','2026-12-23 00:00:00','2026-11-25 09:46:13',0,0,0,NULL,NULL,NULL,NULL,3,3,2,1,4,NULL,0);
/*!40000 ALTER TABLE `review_assignments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `review_files`
--

DROP TABLE IF EXISTS `review_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_files` (
  `review_id` bigint(20) NOT NULL,
  `submission_file_id` bigint(20) unsigned NOT NULL,
  UNIQUE KEY `review_files_pkey` (`review_id`,`submission_file_id`),
  KEY `review_files_review_id` (`review_id`),
  KEY `review_files_submission_file_id_foreign` (`submission_file_id`),
  CONSTRAINT `review_files_submission_file_id_foreign` FOREIGN KEY (`submission_file_id`) REFERENCES `submission_files` (`submission_file_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review_files`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `review_files` WRITE;
/*!40000 ALTER TABLE `review_files` DISABLE KEYS */;
INSERT INTO `review_files` VALUES
(1,4),
(2,4),
(5,18),
(6,18);
/*!40000 ALTER TABLE `review_files` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `review_form_element_settings`
--

DROP TABLE IF EXISTS `review_form_element_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_form_element_settings` (
  `review_form_element_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL,
  UNIQUE KEY `review_form_element_settings_pkey` (`review_form_element_id`,`locale`,`setting_name`),
  KEY `review_form_element_settings_review_form_element_id` (`review_form_element_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review_form_element_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `review_form_element_settings` WRITE;
/*!40000 ALTER TABLE `review_form_element_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `review_form_element_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `review_form_elements`
--

DROP TABLE IF EXISTS `review_form_elements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_form_elements` (
  `review_form_element_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `review_form_id` bigint(20) NOT NULL,
  `seq` double(8,2) DEFAULT NULL,
  `element_type` bigint(20) DEFAULT NULL,
  `required` smallint(6) DEFAULT NULL,
  `included` smallint(6) DEFAULT NULL,
  PRIMARY KEY (`review_form_element_id`),
  KEY `review_form_elements_review_form_id` (`review_form_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review_form_elements`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `review_form_elements` WRITE;
/*!40000 ALTER TABLE `review_form_elements` DISABLE KEYS */;
/*!40000 ALTER TABLE `review_form_elements` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `review_form_responses`
--

DROP TABLE IF EXISTS `review_form_responses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_form_responses` (
  `review_form_element_id` bigint(20) NOT NULL,
  `review_id` bigint(20) NOT NULL,
  `response_type` varchar(6) DEFAULT NULL,
  `response_value` text DEFAULT NULL,
  KEY `review_form_responses_pkey` (`review_form_element_id`,`review_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review_form_responses`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `review_form_responses` WRITE;
/*!40000 ALTER TABLE `review_form_responses` DISABLE KEYS */;
/*!40000 ALTER TABLE `review_form_responses` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `review_form_settings`
--

DROP TABLE IF EXISTS `review_form_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_form_settings` (
  `review_form_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL,
  UNIQUE KEY `review_form_settings_pkey` (`review_form_id`,`locale`,`setting_name`),
  KEY `review_form_settings_review_form_id` (`review_form_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review_form_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `review_form_settings` WRITE;
/*!40000 ALTER TABLE `review_form_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `review_form_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `review_forms`
--

DROP TABLE IF EXISTS `review_forms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_forms` (
  `review_form_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `assoc_type` bigint(20) NOT NULL,
  `assoc_id` bigint(20) NOT NULL,
  `seq` double(8,2) DEFAULT NULL,
  `is_active` smallint(6) DEFAULT NULL,
  PRIMARY KEY (`review_form_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review_forms`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `review_forms` WRITE;
/*!40000 ALTER TABLE `review_forms` DISABLE KEYS */;
/*!40000 ALTER TABLE `review_forms` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `review_round_files`
--

DROP TABLE IF EXISTS `review_round_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_round_files` (
  `submission_id` bigint(20) NOT NULL,
  `review_round_id` bigint(20) NOT NULL,
  `stage_id` smallint(6) NOT NULL,
  `submission_file_id` bigint(20) unsigned NOT NULL,
  UNIQUE KEY `review_round_files_pkey` (`submission_id`,`review_round_id`,`submission_file_id`),
  KEY `review_round_files_submission_id` (`submission_id`),
  KEY `review_round_files_submission_file_id_foreign` (`submission_file_id`),
  CONSTRAINT `review_round_files_submission_file_id_foreign` FOREIGN KEY (`submission_file_id`) REFERENCES `submission_files` (`submission_file_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review_round_files`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `review_round_files` WRITE;
/*!40000 ALTER TABLE `review_round_files` DISABLE KEYS */;
INSERT INTO `review_round_files` VALUES
(1,1,3,4),
(6,3,3,18);
/*!40000 ALTER TABLE `review_round_files` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `review_rounds`
--

DROP TABLE IF EXISTS `review_rounds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `review_rounds` (
  `review_round_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `submission_id` bigint(20) NOT NULL,
  `stage_id` bigint(20) DEFAULT NULL,
  `round` smallint(6) NOT NULL,
  `review_revision` bigint(20) DEFAULT NULL,
  `status` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`review_round_id`),
  UNIQUE KEY `review_rounds_submission_id_stage_id_round_pkey` (`submission_id`,`stage_id`,`round`),
  KEY `review_rounds_submission_id` (`submission_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review_rounds`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `review_rounds` WRITE;
/*!40000 ALTER TABLE `review_rounds` DISABLE KEYS */;
INSERT INTO `review_rounds` VALUES
(1,1,3,1,NULL,4),
(2,5,3,1,NULL,4),
(3,6,3,1,NULL,4);
/*!40000 ALTER TABLE `review_rounds` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `scheduled_tasks`
--

DROP TABLE IF EXISTS `scheduled_tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `scheduled_tasks` (
  `class_name` varchar(255) NOT NULL,
  `last_run` datetime DEFAULT NULL,
  UNIQUE KEY `scheduled_tasks_pkey` (`class_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scheduled_tasks`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `scheduled_tasks` WRITE;
/*!40000 ALTER TABLE `scheduled_tasks` DISABLE KEYS */;
INSERT INTO `scheduled_tasks` VALUES
('classes.tasks.SubscriptionExpiryReminder','2026-11-11 08:06:21'),
('lib.pkp.classes.task.ReviewReminder','2026-11-25 07:19:04'),
('lib.pkp.classes.task.StatisticsReport','2026-11-11 08:06:19'),
('plugins.generic.usageStats.UsageStatsLoader','2026-11-25 07:18:17'),
('plugins.importexport.crossref.CrossrefInfoSender','2026-11-25 07:19:01'),
('plugins.importexport.datacite.DataciteInfoSender','2026-11-25 07:19:04'),
('plugins.importexport.doaj.DOAJInfoSender','2026-11-25 07:19:04');
/*!40000 ALTER TABLE `scheduled_tasks` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `section_settings`
--

DROP TABLE IF EXISTS `section_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `section_settings` (
  `section_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL COMMENT '(bool|int|float|string|object)',
  UNIQUE KEY `section_settings_pkey` (`section_id`,`locale`,`setting_name`),
  KEY `section_settings_section_id` (`section_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `section_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `section_settings` WRITE;
/*!40000 ALTER TABLE `section_settings` DISABLE KEYS */;
INSERT INTO `section_settings` VALUES
(1,'en_US','abbrev','ART','string'),
(1,'en_US','policy','<p>Publishes original empirical research articles, systematic literature reviews, and theoretical papers in the psychology of women and gender. All submissions undergo Double-Blind Peer Review (2 independent reviewers, Turnitin similarity &le; 20%) and are published under Diamond Open Access (Rp 0 APC, CC BY 4.0).</p>','string'),
(1,'en_US','title','Articles','string');
/*!40000 ALTER TABLE `section_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sections`
--

DROP TABLE IF EXISTS `sections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sections` (
  `section_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `journal_id` bigint(20) NOT NULL,
  `review_form_id` bigint(20) DEFAULT NULL,
  `seq` double(8,2) NOT NULL DEFAULT 0.00,
  `editor_restricted` smallint(6) NOT NULL DEFAULT 0,
  `meta_indexed` smallint(6) NOT NULL DEFAULT 0,
  `meta_reviewed` smallint(6) NOT NULL DEFAULT 1,
  `abstracts_not_required` smallint(6) NOT NULL DEFAULT 0,
  `hide_title` smallint(6) NOT NULL DEFAULT 0,
  `hide_author` smallint(6) NOT NULL DEFAULT 0,
  `is_inactive` smallint(6) NOT NULL DEFAULT 0,
  `abstract_word_count` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`section_id`),
  KEY `sections_journal_id` (`journal_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sections`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sections` WRITE;
/*!40000 ALTER TABLE `sections` DISABLE KEYS */;
INSERT INTO `sections` VALUES
(1,1,0,0.00,0,1,1,0,0,0,0,0);
/*!40000 ALTER TABLE `sections` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `session_id` varchar(128) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `ip_address` varchar(39) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created` bigint(20) NOT NULL DEFAULT 0,
  `last_used` bigint(20) NOT NULL DEFAULT 0,
  `remember` smallint(6) NOT NULL DEFAULT 0,
  `data` text NOT NULL,
  `domain` varchar(255) DEFAULT NULL,
  UNIQUE KEY `sessions_pkey` (`session_id`),
  KEY `sessions_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES
('k4kglf7ogguo2v18hi9uj8ndor',NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36',1795587490,1795587575,0,'csrf|a:2:{s:9:\"timestamp\";i:1795587575;s:5:\"token\";s:32:\"4fd08951777b38554068b74407b7b4b5\";}','localhost'),
('lvgmp295in055uj04uo79idj7a',NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36',1795589259,1795600015,0,'csrf|a:2:{s:9:\"timestamp\";i:1795600015;s:5:\"token\";s:32:\"fb5f8d0171ef5e3531722976d7bb6006\";}username|s:13:\"layout_femind\";','localhost'),
('o0b8kngv2tfsr4bradbk5qinau',3,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36',1795324264,1795603540,1,'csrf|a:2:{s:9:\"timestamp\";i:1795603538;s:5:\"token\";s:32:\"10dc0d499815733bd7f979657b2feba4\";}username|s:21:\"journalmanager_femind\";userId|i:3;','localhost');
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `site`
--

DROP TABLE IF EXISTS `site`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `site` (
  `redirect` bigint(20) NOT NULL DEFAULT 0 COMMENT 'If not 0, redirect to the specified journal/conference/... site.',
  `primary_locale` varchar(14) NOT NULL COMMENT 'Primary locale for the site.',
  `min_password_length` smallint(6) NOT NULL DEFAULT 6,
  `installed_locales` varchar(1024) NOT NULL DEFAULT 'en_US' COMMENT 'Locales for which support has been installed.',
  `supported_locales` varchar(1024) DEFAULT NULL COMMENT 'Locales supported by the site (for hosted journals/conferences/...).',
  `original_style_file_name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `site`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `site` WRITE;
/*!40000 ALTER TABLE `site` DISABLE KEYS */;
INSERT INTO `site` VALUES
(0,'en_US',6,'[\"en_US\",\"id_ID\"]','[\"en_US\",\"id_ID\"]',NULL);
/*!40000 ALTER TABLE `site` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `site_settings`
--

DROP TABLE IF EXISTS `site_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_settings` (
  `setting_name` varchar(255) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_value` text DEFAULT NULL,
  UNIQUE KEY `site_settings_pkey` (`setting_name`,`locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `site_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `site_settings` WRITE;
/*!40000 ALTER TABLE `site_settings` DISABLE KEYS */;
INSERT INTO `site_settings` VALUES
('contactEmail','en_US','natania.raya.2509117@students.um.ac.id'),
('contactName','en_US','Open Journal Systems'),
('contactName','id_ID','Open Journal Systems'),
('themePluginPath','','default');
/*!40000 ALTER TABLE `site_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `stage_assignments`
--

DROP TABLE IF EXISTS `stage_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stage_assignments` (
  `stage_assignment_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `submission_id` bigint(20) NOT NULL,
  `user_group_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `date_assigned` datetime NOT NULL,
  `recommend_only` smallint(6) NOT NULL DEFAULT 0,
  `can_change_metadata` smallint(6) NOT NULL DEFAULT 0,
  PRIMARY KEY (`stage_assignment_id`),
  UNIQUE KEY `stage_assignment` (`submission_id`,`user_group_id`,`user_id`),
  KEY `stage_assignments_submission_id` (`submission_id`),
  KEY `stage_assignments_user_group_id` (`user_group_id`),
  KEY `stage_assignments_user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stage_assignments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `stage_assignments` WRITE;
/*!40000 ALTER TABLE `stage_assignments` DISABLE KEYS */;
INSERT INTO `stage_assignments` VALUES
(1,1,14,1,'2026-11-12 09:54:19',0,0),
(2,1,3,4,'2026-11-12 10:12:51',0,1),
(3,1,5,5,'2026-11-12 11:02:43',0,1),
(4,1,11,2,'2026-11-12 13:34:09',0,1),
(5,2,14,10,'2026-11-25 08:19:40',0,0),
(6,2,3,4,'2026-11-25 08:34:25',0,1),
(7,3,14,11,'2026-11-25 08:43:42',0,0),
(8,3,3,4,'2026-11-25 08:49:44',0,1),
(9,4,14,12,'2026-11-25 08:58:15',0,0),
(10,4,3,4,'2026-11-25 08:59:52',0,1),
(11,5,14,13,'2026-11-25 09:04:54',0,0),
(12,5,3,4,'2026-11-25 09:07:10',0,1),
(13,6,14,14,'2026-11-25 09:12:47',0,0),
(14,6,3,4,'2026-11-25 09:17:37',0,1),
(15,2,5,5,'2026-11-25 09:22:39',0,1),
(16,2,11,2,'2026-11-25 09:27:08',0,0),
(17,3,11,2,'2026-11-25 09:31:15',0,0),
(18,4,5,5,'2026-11-25 09:32:40',0,1),
(19,4,11,2,'2026-11-25 09:34:20',0,0),
(20,5,5,5,'2026-11-25 09:36:39',0,1),
(21,6,5,5,'2026-11-25 09:39:59',0,1),
(22,6,11,2,'2026-11-25 09:54:30',0,0),
(23,5,11,2,'2026-11-25 09:55:37',0,0);
/*!40000 ALTER TABLE `stage_assignments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `static_page_settings`
--

DROP TABLE IF EXISTS `static_page_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `static_page_settings` (
  `static_page_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` longtext DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL COMMENT '(bool|int|float|string|object)',
  UNIQUE KEY `static_page_settings_pkey` (`static_page_id`,`locale`,`setting_name`),
  KEY `static_page_settings_static_page_id` (`static_page_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `static_page_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `static_page_settings` WRITE;
/*!40000 ALTER TABLE `static_page_settings` DISABLE KEYS */;
INSERT INTO `static_page_settings` VALUES
(1,'en_US','content','<p><strong>Focus</strong></p>\r\n<p><span style=\"font-weight: 400;\">The Femind: Journal of Psychology of Women and Gender is an open-access academic journal that focuses on the psychological experiences of women and gender-related issues. The journal aims to provide a scholarly platform for researchers, academics, and practitioners to discuss and disseminate research findings concerning women\'s psychological development, gender identity, social relationships, mental health, and the influence of social and cultural contexts on psychological experiences.</span></p>\r\n<p><span style=\"font-weight: 400;\">The journal encourages critical, interdisciplinary, and evidence-based perspectives that contribute to the development of knowledge in the field of psychology of women and gender.</span></p>\r\n<p><strong>Scope</strong></p>\r\n<p><span style=\"font-weight: 400;\">The Femind welcomes manuscripts covering, but not limited to, the following topics:</span></p>\r\n<ol>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Psychology of Women and Gender.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Gender Identity and Self-Concept.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Women\'s Developmental Psychology.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Women\'s Mental Health and Psychological Well-Being.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Body Image and Self-Perception.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Gender Stereotypes and Social Expectations.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Gender-Based Discrimination and Violence.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Social Psychology of Gender.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Family, Relationships, and Gender Roles.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Cultural and Social Influences on Women\'s Psychological Experiences.</span></li>\r\n</ol>\r\n<p><strong>Article Types</strong></p>\r\n<p><span style=\"font-weight: 400;\">The journal accepts the following manuscript types:</span></p>\r\n<ul>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Original research articles.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Literature review articles.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Theoretical and conceptual papers.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Case studies with relevant psychological contributions.</span></li>\r\n</ul>\r\n<p><span style=\"font-weight: 400;\">Manuscripts from interdisciplinary fields are also welcome, provided that they demonstrate a clear contribution to the psychology of women and gender.</span></p>','string'),
(1,'en_US','title','Focus and Scope','string'),
(2,'en_US','content','<h3><strong>Reviewer Board</strong></h3>\r\n<p><span style=\"font-weight: 400;\">The Femind involves reviewers with relevant academic expertise in the field of psychology of women and gender. The following names are listed as proposed reviewers for the journal simulation.</span></p>\r\n<ol>\r\n<li><strong> Prof. Dr. Elizabeth Kristi Poerwandari, M.Hum.</strong></li>\r\n</ol>\r\n<p><strong>Affiliation:</strong><span style=\"font-weight: 400;\"> Faculty of Psychology, Universitas Indonesia, Indonesia.</span></p>\r\n<p><strong>Areas of Expertise:</strong></p>\r\n<ul>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Psychology of Women and Gender.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Violence Against Women.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Women\'s Mental Health.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Qualitative Research Methods.</span></li>\r\n</ul>\r\n<ol start=\"2\">\r\n<li><strong> Dr. Wenty Marina Minza, S.Psi., M.A.</strong></li>\r\n</ol>\r\n<p><strong>Affiliation:</strong><span style=\"font-weight: 400;\"> Faculty of Psychology, Universitas Gadjah Mada, Indonesia.</span></p>\r\n<p><strong>Areas of Expertise:</strong></p>\r\n<ul>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Social Psychology.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Gender Psychology.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Community Psychology.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Gender Identity and Social Relations.</span></li>\r\n</ul>\r\n<h3><strong>Reviewer Responsibilities</strong></h3>\r\n<p><span style=\"font-weight: 400;\">Reviewers are responsible for evaluating submitted manuscripts based on their academic relevance, originality, theoretical foundation, research methodology, quality of analysis, and contribution to the field of psychology of women and gender.</span></p>\r\n<p><span style=\"font-weight: 400;\">All reviewers are expected to maintain confidentiality, provide objective and constructive feedback, disclose potential conflicts of interest, and follow the journal\'s peer review policy.</span></p>\r\n<p><em><span style=\"font-weight: 400;\">Note: The individuals listed above are proposed reviewer identities for an academic journal simulation. Their inclusion does not imply formal appointment, consent, or participation in the journal\'s actual review process.</span></em></p>\r\n<p>&nbsp;</p>','string'),
(2,'en_US','title','Reviewers','string'),
(3,'en_US','content','<p><span style=\"font-weight: 400;\">The Femind is committed to publishing original scholarly work and does not tolerate plagiarism or other forms of academic misconduct.</span></p>\r\n<h2><strong>Similarity Screening</strong></h2>\r\n<p><span style=\"font-weight: 400;\">All submitted manuscripts may undergo similarity screening using plagiarism detection software before entering the peer review process.</span></p>\r\n<p><span style=\"font-weight: 400;\">The editorial team will examine similarity reports contextually. A similarity percentage alone does not automatically determine whether plagiarism has occurred, as properly cited quotations, references, and common terminology may contribute to similarity scores.</span></p>\r\n<h2><strong>Forms of Plagiarism</strong></h2>\r\n<p><span style=\"font-weight: 400;\">The journal considers the following practices unacceptable:</span></p>\r\n<ol>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Direct plagiarism: using another person\'s words without appropriate quotation or acknowledgment.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Paraphrasing plagiarism: presenting another person\'s ideas or arguments without proper citation.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Self-plagiarism: reusing substantial portions of one\'s previously published work without appropriate disclosure.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Duplicate publication: submitting or publishing substantially similar work in multiple outlets without disclosure.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Data and source fabrication: presenting fabricated data, references, or research materials.</span></li>\r\n</ol>\r\n<h2><strong>Editorial Action</strong></h2>\r\n<p><span style=\"font-weight: 400;\">If potential plagiarism or research misconduct is identified, the editorial team may:</span></p>\r\n<ul>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Request clarification from the author.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Return the manuscript for correction.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Reject the manuscript.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Issue a correction or retraction if the problem is discovered after publication.</span></li>\r\n</ul>\r\n<p><span style=\"font-weight: 400;\">All cases will be assessed based on the available evidence, the nature of the overlap, and relevant publication ethics principles.</span></p>\r\n<p>&nbsp;</p>','string'),
(3,'en_US','title','Plagiarism Policy','string'),
(4,'en_US','content','<h2><strong>Review Model</strong></h2>\r\n<p><span style=\"font-weight: 400;\">The Femind applies a double-blind peer review system. Under this system, the identities of authors and reviewers are concealed from each other throughout the review process to maintain fairness, objectivity, and academic integrity.</span></p>\r\n<h2><strong>Editorial Screening</strong></h2>\r\n<p><span style=\"font-weight: 400;\">All submitted manuscripts are initially examined by the editorial team to assess their relevance to the journal\'s focus and scope, compliance with author guidelines, completeness, originality, and basic academic quality.</span></p>\r\n<p><span style=\"font-weight: 400;\">Manuscripts that do not meet the journal\'s requirements may be returned to the authors for technical corrections or declined before entering the peer review process.</span></p>\r\n<h2><strong>Reviewer Assignment</strong></h2>\r\n<p><span style=\"font-weight: 400;\">Manuscripts that pass the initial screening are assigned to reviewers whose academic expertise is relevant to the subject of the manuscript. The journal aims to obtain evaluations from two reviewers for each manuscript.</span></p>\r\n<p><span style=\"font-weight: 400;\">Reviewers are expected to evaluate manuscripts objectively, maintain confidentiality, disclose potential conflicts of interest, and provide constructive recommendations.</span></p>\r\n<h2><strong>Editorial Decisions</strong></h2>\r\n<p><span style=\"font-weight: 400;\">Based on the reviewers\' comments and the editor\'s assessment, the editorial team may issue one of the following decisions:</span></p>\r\n<ol>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Accept Submission.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Revisions Required.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Resubmit for Review.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Decline Submission.</span></li>\r\n</ol>\r\n<p><span style=\"font-weight: 400;\">The final decision is made by the editor, taking into consideration the quality of the manuscript and the reviewers\' recommendations.</span></p>\r\n<h2><strong>Review Timeline</strong></h2>\r\n<p><span style=\"font-weight: 400;\">The estimated editorial timeline is as follows:</span></p>\r\n<ul>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Initial screening: 3–5 working days.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Reviewer assignment: 2–3 working days.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Peer review: 2–4 weeks.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Editorial decision: 3–5 working days after review reports are received.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Author revision: 1–2 weeks, depending on the extent of revisions.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Revised manuscript assessment: 3–7 working days.</span></li>\r\n</ul>\r\n<p><span style=\"font-weight: 400;\">These timelines are estimates and may vary depending on reviewer availability and manuscript complexity.</span></p>\r\n<h2><strong>Confidentiality and Ethics</strong></h2>\r\n<p><span style=\"font-weight: 400;\">All manuscripts and review reports must be treated as confidential documents. Reviewers must not share, reproduce, or use unpublished manuscript content for personal or professional purposes.</span></p>\r\n<p><span style=\"font-weight: 400;\">Reviewers must inform the editor if they identify any potential conflict of interest or ethical concerns.</span></p>\r\n<p>&nbsp;</p>','string'),
(4,'en_US','title','Peer Review','string'),
(5,'en_US','content','<p><span style=\"font-weight: 400;\">The Femind: Journal of Psychology of Women and Gender is committed to maintaining ethical standards in scholarly publishing. All authors, editors, and reviewers are expected to uphold academic integrity, transparency, fairness, and accountability throughout the publication process.</span></p>\r\n<h2><strong>1. Responsibilities of Authors</strong></h2>\r\n<p><span style=\"font-weight: 400;\">Authors must:</span></p>\r\n<ul>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Submit original work that has not been previously published or submitted to another journal simultaneously.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Ensure that all sources are properly cited and acknowledged.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Provide accurate research data and findings.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Obtain appropriate ethical approval and informed consent when research involves human participants, where applicable.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Disclose potential conflicts of interest and sources of funding.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Ensure that all listed authors have made meaningful scholarly contributions.</span></li>\r\n</ul>\r\n<h2><strong>2. Responsibilities of Editors</strong></h2>\r\n<p><span style=\"font-weight: 400;\">Editors must:</span></p>\r\n<ul>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Evaluate manuscripts based on academic quality, relevance, and originality.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Maintain confidentiality throughout the editorial process.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Avoid discrimination based on personal background, gender, institutional affiliation, or other irrelevant characteristics.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Manage conflicts of interest objectively.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Make editorial decisions independently and responsibly.</span></li>\r\n</ul>\r\n<h2><strong>3. Responsibilities of Reviewers</strong></h2>\r\n<p><span style=\"font-weight: 400;\">Reviewers must:</span></p>\r\n<ul>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Provide objective, constructive, and evidence-based evaluations.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Maintain the confidentiality of manuscripts.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Avoid personal criticism or discriminatory comments.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Disclose potential conflicts of interest.</span></li>\r\n<li style=\"font-weight: 400;\" aria-level=\"1\"><span style=\"font-weight: 400;\">Complete reviews within the agreed timeline.</span></li>\r\n</ul>\r\n<h2><strong>4. Plagiarism and Research Misconduct</strong></h2>\r\n<p><span style=\"font-weight: 400;\">The journal does not tolerate plagiarism, data fabrication, data falsification, duplicate publication, or other forms of research misconduct. Suspected violations will be examined by the editorial team and may result in rejection, correction, or retraction where appropriate.</span></p>\r\n<h2><strong>5. Use of Artificial Intelligence</strong></h2>\r\n<p><span style=\"font-weight: 400;\">Authors remain fully responsible for the accuracy, originality, and integrity of their manuscripts. The use of generative AI tools for substantive content development, data analysis, or interpretation must be disclosed. AI tools cannot be listed as authors.</span></p>\r\n<h2><strong>6. Corrections and Retractions</strong></h2>\r\n<p><span style=\"font-weight: 400;\">The editorial team may issue corrections, expressions of concern, or retractions when significant errors or ethical violations are identified after publication.</span></p>\r\n<p><span style=\"font-weight: 400;\">The Femind follows established scholarly publishing ethics principles, including guidance from the Committee on Publication Ethics (COPE).</span></p>','string'),
(5,'en_US','title','Publication Ethics','string'),
(6,'en_US','content','<h1>Reviewer Guidelines</h1>\r\n<h2>1. Introduction</h2>\r\n<p>The Femind: Journal of Psychology of Women and Gender welcomes qualified reviewers to participate in the peer review process. Reviewers play an important role in maintaining the academic quality, originality, and relevance of manuscripts submitted to the journal.</p>\r\n<p>The journal publishes scholarly works focusing on the psychology of women, gender studies, gender identity, gender roles, gender equality, women\'s mental health, and other psychological issues related to women and gender.</p>\r\n<h2>2. Peer Review Process</h2>\r\n<p>The Femind applies a double-blind peer review system, in which the identities of authors and reviewers are kept confidential throughout the review process.</p>\r\n<p>Each submitted manuscript is evaluated based on its relevance to the journal\'s focus and scope, academic quality, originality, methodological rigor, and contribution to the development of knowledge in the field of psychology of women and gender.</p>\r\n<p>Reviewers are expected to provide objective, constructive, and professional feedback to help authors improve their manuscripts.</p>\r\n<h2>3. Review Criteria</h2>\r\n<p>Reviewers are requested to evaluate manuscripts based on the following criteria:</p>\r\n<ol start=\"1\">\r\n<li>\r\n<p><strong>Relevance to the Journal\'s Scope</strong><br>The manuscript addresses topics related to the psychology of women, gender, gender identity, gender roles, women\'s experiences, gender equality, or other relevant psychological issues.</p>\r\n</li>\r\n<li>\r\n<p><strong>Originality and Contribution</strong><br>The manuscript presents original ideas, findings, or perspectives and contributes meaningfully to existing knowledge in the field.</p>\r\n</li>\r\n<li>\r\n<p><strong>Literature Review</strong><br>The manuscript demonstrates an adequate understanding of relevant theories, previous studies, and current scholarly discussions.</p>\r\n</li>\r\n<li>\r\n<p><strong>Research Methodology</strong><br>The research design, data collection procedures, and methods of analysis are appropriate and clearly explained.</p>\r\n</li>\r\n<li>\r\n<p><strong>Results and Discussion</strong><br>The findings are presented clearly, supported by evidence, and discussed in relation to relevant theories and previous research.</p>\r\n</li>\r\n<li>\r\n<p><strong>Ethical Considerations</strong><br>The research demonstrates appropriate ethical consideration, particularly when involving human participants and addressing potentially sensitive issues related to gender and women\'s experiences.</p>\r\n</li>\r\n<li>\r\n<p><strong>Writing Quality and References</strong><br>The manuscript is clearly structured, uses appropriate academic language, and includes relevant and properly cited references.</p>\r\n</li>\r\n</ol>\r\n<h2>4. Reviewer Responsibilities</h2>\r\n<p>Reviewers are expected to:</p>\r\n<ul>\r\n<li>\r\n<p>Maintain the confidentiality of all manuscripts and review materials.</p>\r\n</li>\r\n<li>\r\n<p>Evaluate manuscripts objectively and without personal bias.</p>\r\n</li>\r\n<li>\r\n<p>Identify relevant published works that may have been overlooked by the authors.</p>\r\n</li>\r\n<li>\r\n<p>Provide clear, constructive, and respectful comments.</p>\r\n</li>\r\n<li>\r\n<p>Avoid using unpublished manuscript information for personal or professional benefit.</p>\r\n</li>\r\n<li>\r\n<p>Inform the editor of any potential conflicts of interest.</p>\r\n</li>\r\n<li>\r\n<p>Notify the editor if they are unable to complete the review within the assigned deadline.</p>\r\n</li>\r\n</ul>\r\n<h2>5. Review Recommendations</h2>\r\n<p>After evaluating the manuscript, reviewers are requested to provide one of the following recommendations:</p>\r\n<ul>\r\n<li>\r\n<p><strong>Accept Submission:</strong> The manuscript is suitable for publication without major revisions.</p>\r\n</li>\r\n<li>\r\n<p><strong>Revisions Required:</strong> The manuscript requires minor improvements before it can be accepted.</p>\r\n</li>\r\n<li>\r\n<p><strong>Resubmit for Review:</strong> The manuscript requires substantial revisions and should undergo another round of evaluation.</p>\r\n</li>\r\n<li>\r\n<p><strong>Resubmit Elsewhere:</strong> The manuscript may be more suitable for another journal or publication.</p>\r\n</li>\r\n<li>\r\n<p><strong>Decline Submission:</strong> The manuscript does not meet the journal\'s publication standards or requirements.</p>\r\n</li>\r\n</ul>\r\n<p>The final editorial decision is made by the editor based on the reviewer\'s recommendations and the journal\'s editorial policies.</p>\r\n<h2>6. Confidentiality and Research Ethics</h2>\r\n<p>All manuscripts received for review must be treated as confidential documents. Reviewers must not share, reproduce, or distribute manuscript content without permission from the editorial team.</p>\r\n<p>Reviewers should also report any concerns regarding plagiarism, duplicate publication, research misconduct, or ethical issues to the editor.</p>\r\n<h2>7. Review Completion</h2>\r\n<p>Reviewers are expected to complete their evaluations within the deadline assigned by the editorial team through the Open Journal Systems (OJS) platform.</p>\r\n<p>All comments, recommendations, and review forms should be submitted through OJS to ensure that the peer review process is properly documented.</p>\r\n<p>Thank you for contributing your time and expertise to The Femind: Journal of Psychology of Women and Gender.</p>','string'),
(6,'en_US','title','Reviewer Guidelines','string'),
(7,'en_US','content','<h3 data-pm-slice=\"1 1 []\">Publication Frequency</h3>\r\n<p>The Femind: Journal of Psychology of Women and Gender is published twice a year (biannually), in May and November.</p>\r\n<p>The journal\'s first publication (Volume 1, Issue 1) is scheduled for November 2026.</p>\r\n<p>The journal accepts manuscript submissions throughout the year. All submitted manuscripts will undergo an editorial screening and peer-review process before being considered for publication.</p>\r\n<p>Each issue is expected to publish approximately 5–8 articles.</p>','string'),
(7,'en_US','title','Publication Frequency','string'),
(8,'en_US','content','<h1 style=\"text-align: justify;\" data-pm-slice=\"1 3 []\">&nbsp;AUTHOR AGREEMENT</h1>\r\n<p style=\"text-align: justify;\"><strong>The Femind: Journal of Psychology of Women and Gender</strong></p>\r\n<p style=\"text-align: justify;\">By submitting a manuscript to The Femind: Journal of Psychology of Women and Gender, the author(s) agree to the following terms and conditions:</p>\r\n<ol style=\"text-align: justify;\" start=\"1\" data-spread=\"true\">\r\n<li>\r\n<p><strong>Originality of Manuscript</strong><br>The author(s) confirm that the submitted manuscript is an original work, has not been published previously, and is not currently under consideration by another journal.</p>\r\n</li>\r\n<li>\r\n<p><strong>Authorship Responsibility</strong><br>All individuals listed as authors have made significant contributions to the research and writing of the manuscript. All authors have approved the final version and agreed to its submission.</p>\r\n</li>\r\n<li>\r\n<p><strong>Copyright and Publication Rights</strong><br>The author(s) retain the copyright of their work and grant The Femind: Journal of Psychology of Women and Gender the right to publish and distribute the accepted article.</p>\r\n</li>\r\n<li>\r\n<p><strong>Plagiarism and Research Ethics</strong><br>The author(s) confirm that the manuscript is free from plagiarism and complies with applicable research ethics standards. Any use of other people\'s ideas, data, or work has been properly acknowledged and cited.</p>\r\n</li>\r\n<li>\r\n<p><strong>Conflicts of Interest</strong><br>The author(s) agree to disclose any potential conflicts of interest that may influence the research or its publication.</p>\r\n</li>\r\n<li>\r\n<p><strong>Publication and Peer Review</strong><br>The author(s) understand that all submitted manuscripts are subject to editorial screening and peer review. Submission does not guarantee acceptance or publication.</p>\r\n</li>\r\n<li>\r\n<p><strong>Publication Fees</strong><br>The author(s) acknowledge that The Femind: Journal of Psychology of Women and Gender does not charge any submission, processing, or publication fees.</p>\r\n</li>\r\n</ol>\r\n<p>All articles are published free of charge to support accessible scholarly communication and provide equal opportunities for researchers, academics, and students to publish their work.</p>\r\n<p style=\"text-align: justify;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; • Submission Fee: Free</p>\r\n<p style=\"text-align: justify;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; • Article Processing Charge (APC): Rp0</p>\r\n<p style=\"text-align: justify;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; • Publication Fee: Free</p>\r\n<p style=\"text-align: justify;\"><strong>&nbsp; &nbsp; &nbsp; </strong>8.<strong> Author Agreement</strong></p>\r\n<p style=\"text-align: justify;\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;By submitting the manuscript, the author(s) confirm that they have read, understood, and agreed to all the terms stated in this agreement.</p>','string'),
(8,'en_US','title','Author Agreement','string');
/*!40000 ALTER TABLE `static_page_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `static_pages`
--

DROP TABLE IF EXISTS `static_pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `static_pages` (
  `static_page_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `path` varchar(255) NOT NULL,
  `context_id` bigint(20) NOT NULL,
  PRIMARY KEY (`static_page_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `static_pages`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `static_pages` WRITE;
/*!40000 ALTER TABLE `static_pages` DISABLE KEYS */;
INSERT INTO `static_pages` VALUES
(1,'FocusandScoupe',1),
(2,'Reviewers',1),
(3,'PlagiarismPolicy',1),
(4,'PeerReview',1),
(5,'PublicationEthics',1),
(6,'ReviewerGuidline',1),
(7,'PublicationFrequency',1),
(8,'AuthorAgreement',1);
/*!40000 ALTER TABLE `static_pages` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `subeditor_submission_group`
--

DROP TABLE IF EXISTS `subeditor_submission_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `subeditor_submission_group` (
  `context_id` bigint(20) NOT NULL,
  `assoc_id` bigint(20) NOT NULL,
  `assoc_type` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  UNIQUE KEY `section_editors_pkey` (`context_id`,`assoc_id`,`assoc_type`,`user_id`),
  KEY `section_editors_context_id` (`context_id`),
  KEY `subeditor_submission_group_assoc_id` (`assoc_id`,`assoc_type`),
  KEY `subeditor_submission_group_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subeditor_submission_group`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `subeditor_submission_group` WRITE;
/*!40000 ALTER TABLE `subeditor_submission_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `subeditor_submission_group` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `submission_comments`
--

DROP TABLE IF EXISTS `submission_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `submission_comments` (
  `comment_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `comment_type` bigint(20) DEFAULT NULL,
  `role_id` bigint(20) NOT NULL,
  `submission_id` bigint(20) NOT NULL,
  `assoc_id` bigint(20) NOT NULL,
  `author_id` bigint(20) NOT NULL,
  `comment_title` text NOT NULL,
  `comments` text DEFAULT NULL,
  `date_posted` datetime DEFAULT NULL,
  `date_modified` datetime DEFAULT NULL,
  `viewable` smallint(6) DEFAULT NULL,
  PRIMARY KEY (`comment_id`),
  KEY `submission_comments_submission_id` (`submission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `submission_comments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `submission_comments` WRITE;
/*!40000 ALTER TABLE `submission_comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `submission_comments` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `submission_file_revisions`
--

DROP TABLE IF EXISTS `submission_file_revisions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `submission_file_revisions` (
  `revision_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `submission_file_id` bigint(20) unsigned NOT NULL,
  `file_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`revision_id`),
  KEY `submission_file_revisions_submission_file_id_foreign` (`submission_file_id`),
  KEY `submission_file_revisions_file_id_foreign` (`file_id`),
  CONSTRAINT `submission_file_revisions_file_id_foreign` FOREIGN KEY (`file_id`) REFERENCES `files` (`file_id`),
  CONSTRAINT `submission_file_revisions_submission_file_id_foreign` FOREIGN KEY (`submission_file_id`) REFERENCES `submission_files` (`submission_file_id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `submission_file_revisions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `submission_file_revisions` WRITE;
/*!40000 ALTER TABLE `submission_file_revisions` DISABLE KEYS */;
INSERT INTO `submission_file_revisions` VALUES
(3,3,3),
(4,4,3),
(8,8,7),
(9,9,8),
(10,10,9),
(11,11,10),
(12,12,11),
(13,13,12),
(14,14,10),
(16,16,8),
(17,17,8),
(18,18,12),
(19,19,13),
(20,17,14),
(21,20,15),
(23,21,17),
(24,22,18),
(25,23,19),
(26,24,20),
(27,25,21),
(29,27,23),
(30,28,24),
(31,29,25);
/*!40000 ALTER TABLE `submission_file_revisions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `submission_file_settings`
--

DROP TABLE IF EXISTS `submission_file_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `submission_file_settings` (
  `submission_file_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL DEFAULT 'string' COMMENT '(bool|int|float|string|object|date)',
  UNIQUE KEY `submission_file_settings_pkey` (`submission_file_id`,`locale`,`setting_name`),
  KEY `submission_file_settings_id` (`submission_file_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `submission_file_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `submission_file_settings` WRITE;
/*!40000 ALTER TABLE `submission_file_settings` DISABLE KEYS */;
INSERT INTO `submission_file_settings` VALUES
(3,'en_US','name','Nira Amalia.docx','string'),
(4,'en_US','name','Nira Amalia.docx','string'),
(8,'en_US','name','Galley_Artikel_1_Amalia_Barriers_for_Women_in_the_Workplace.pdf','string'),
(9,'en_US','name','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.docx','string'),
(10,'en_US','name','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.docx','string'),
(11,'en_US','name','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.docx','string'),
(12,'en_US','name','Galley_Artikel_5_Amara_Glass_Ceiling - Copy.docx','string'),
(13,'en_US','name','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.docx','string'),
(14,'en_US','name','Galley_Artikel_4_Arunika_Kustimah_Perceived_Social_Support.docx','string'),
(16,'en_US','name','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.docx','string'),
(17,'en_US','name','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.pdf','string'),
(17,'id_ID','name','','string'),
(18,'en_US','name','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.docx','string'),
(19,'en_US','name','Nira Amalia.pdf','string'),
(19,'id_ID','name','','string'),
(20,'en_US','name','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(20,'id_ID','name','','string'),
(21,'en_US','name','Galley_Artikel_4_Arunika_Perceived_Social_Support.pdf','string'),
(21,'id_ID','name','','string'),
(22,'en_US','name','Galley_Artikel_5_Amara_Glass_Ceiling.pdf','string'),
(22,'id_ID','name','','string'),
(23,'en_US','name','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.pdf','string'),
(23,'id_ID','name','','string'),
(24,'en_US','name','Galley_Artikel_2_Grace_Kekerasan_terhadap_Perempuan.pdf','string'),
(24,'id_ID','name','','string'),
(25,'en_US','name','Galley_Artikel_3_Althea_Self-Acceptance_Body_Image.pdf','string'),
(25,'id_ID','name','','string'),
(27,'en_US','name','Galley_Artikel_4_Arunika_Perceived_Social_Support.pdf','string'),
(27,'id_ID','name','','string'),
(28,'en_US','name','Galley_Artikel_5_Amara_Glass_Ceiling.pdf','string'),
(28,'id_ID','name','','string'),
(29,'en_US','name','Galley_Artikel_6_Maharani_Stereotype_Gender_Konsep_Diri.pdf','string'),
(29,'id_ID','name','','string');
/*!40000 ALTER TABLE `submission_file_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `submission_files`
--

DROP TABLE IF EXISTS `submission_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `submission_files` (
  `submission_file_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `submission_id` bigint(20) NOT NULL,
  `file_id` bigint(20) unsigned NOT NULL,
  `source_submission_file_id` bigint(20) DEFAULT NULL,
  `genre_id` bigint(20) DEFAULT NULL,
  `file_stage` bigint(20) NOT NULL,
  `direct_sales_price` varchar(255) DEFAULT NULL,
  `sales_type` varchar(255) DEFAULT NULL,
  `viewable` smallint(6) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `uploader_user_id` bigint(20) DEFAULT NULL,
  `assoc_type` bigint(20) DEFAULT NULL,
  `assoc_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`submission_file_id`),
  KEY `submission_files_submission_id` (`submission_id`),
  KEY `submission_files_stage_assoc` (`file_stage`,`assoc_type`,`assoc_id`),
  KEY `submission_files_file_id_foreign` (`file_id`),
  CONSTRAINT `submission_files_file_id_foreign` FOREIGN KEY (`file_id`) REFERENCES `files` (`file_id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `submission_files`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `submission_files` WRITE;
/*!40000 ALTER TABLE `submission_files` DISABLE KEYS */;
INSERT INTO `submission_files` VALUES
(3,1,3,NULL,1,2,NULL,NULL,NULL,'2026-11-12 10:03:17','2026-11-12 10:03:21',1,NULL,NULL),
(4,1,3,3,1,4,NULL,NULL,1,'2026-11-12 12:00:23','2026-11-12 12:00:23',1,NULL,NULL),
(8,1,13,NULL,1,10,NULL,NULL,NULL,'2026-11-22 06:42:05','2026-11-25 11:11:44',3,521,2),
(9,2,8,NULL,1,2,NULL,NULL,NULL,'2026-11-25 08:21:11','2026-11-25 08:21:16',10,NULL,NULL),
(10,3,9,NULL,1,2,NULL,NULL,NULL,'2026-11-25 08:43:53','2026-11-25 08:43:57',11,NULL,NULL),
(11,4,10,NULL,1,2,NULL,NULL,NULL,'2026-11-25 08:58:30','2026-11-25 08:58:32',12,NULL,NULL),
(12,5,11,NULL,1,2,NULL,NULL,NULL,'2026-11-25 09:05:09','2026-11-25 09:05:11',13,NULL,NULL),
(13,6,12,NULL,1,2,NULL,NULL,NULL,'2026-11-25 09:12:57','2026-11-25 09:12:59',14,NULL,NULL),
(14,4,10,11,1,6,NULL,NULL,NULL,'2026-11-25 09:33:26','2026-11-25 09:33:26',12,NULL,NULL),
(16,2,8,9,1,6,NULL,NULL,NULL,'2026-11-25 09:35:14','2026-11-25 09:35:14',10,NULL,NULL),
(17,2,14,16,1,11,NULL,NULL,NULL,'2026-11-25 09:35:33','2026-11-25 10:41:35',2,NULL,NULL),
(18,6,12,13,1,4,NULL,NULL,1,'2026-11-25 09:40:16','2026-11-25 09:40:16',14,NULL,NULL),
(19,1,13,NULL,1,11,NULL,NULL,NULL,'2026-11-25 10:40:25','2026-11-25 10:40:30',2,NULL,NULL),
(20,3,15,NULL,1,11,NULL,NULL,NULL,'2026-11-25 10:42:31','2026-11-25 10:42:36',2,NULL,NULL),
(21,4,17,NULL,1,11,NULL,NULL,NULL,'2026-11-25 10:45:13','2026-11-25 10:45:18',2,NULL,NULL),
(22,5,18,NULL,1,11,NULL,NULL,NULL,'2026-11-25 10:45:46','2026-11-25 10:45:50',2,NULL,NULL),
(23,6,19,NULL,1,11,NULL,NULL,NULL,'2026-11-25 10:46:15','2026-11-25 10:46:19',2,NULL,NULL),
(24,2,20,NULL,1,10,NULL,NULL,NULL,'2026-11-25 11:13:00','2026-11-25 11:13:04',3,521,3),
(25,3,21,NULL,1,10,NULL,NULL,NULL,'2026-11-25 11:27:46','2026-11-25 11:27:50',3,521,4),
(27,4,23,NULL,1,10,NULL,NULL,NULL,'2026-11-25 11:30:37','2026-11-25 11:30:41',3,521,6),
(28,5,24,NULL,1,10,NULL,NULL,NULL,'2026-11-25 11:32:37','2026-11-25 11:32:40',3,521,7),
(29,6,25,NULL,1,10,NULL,NULL,NULL,'2026-11-25 11:34:14','2026-11-25 11:34:18',3,521,8);
/*!40000 ALTER TABLE `submission_files` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `submission_search_keyword_list`
--

DROP TABLE IF EXISTS `submission_search_keyword_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `submission_search_keyword_list` (
  `keyword_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `keyword_text` varchar(60) NOT NULL,
  PRIMARY KEY (`keyword_id`),
  UNIQUE KEY `submission_search_keyword_text` (`keyword_text`)
) ENGINE=InnoDB AUTO_INCREMENT=381 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `submission_search_keyword_list`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `submission_search_keyword_list` WRITE;
/*!40000 ALTER TABLE `submission_search_keyword_list` DISABLE KEYS */;
INSERT INTO `submission_search_keyword_list` VALUES
(223,'0–36'),
(82,'1979–2022'),
(221,'22–40'),
(356,'absolutely'),
(207,'accept'),
(327,'achievements'),
(62,'acknowledge'),
(161,'addition'),
(376,'affects'),
(220,'aged'),
(329,'aimed'),
(114,'aims'),
(191,'althea'),
(343,'alya'),
(2,'amalia'),
(310,'amara'),
(78,'amerika'),
(125,'analyse'),
(135,'analysis'),
(230,'analyzed'),
(149,'anxiety'),
(48,'applied'),
(122,'approach'),
(258,'arunika'),
(37,'back-'),
(253,'badung'),
(269,'balance'),
(251,'bali'),
(339,'bappeda'),
(10,'barri-'),
(3,'barriers'),
(13,'begin'),
(50,'behavior'),
(154,'behavioral'),
(265,'bekerja'),
(201,'birth'),
(194,'body'),
(102,'cases'),
(156,'cbt'),
(314,'ceiling'),
(319,'central'),
(116,'challenges'),
(222,'children'),
(317,'civil'),
(153,'cognitive'),
(228,'collected'),
(134,'collection'),
(93,'complex'),
(63,'concept'),
(303,'confirm'),
(22,'congruity'),
(281,'considered'),
(133,'consisted'),
(272,'consistently'),
(42,'constrictive'),
(64,'continuing'),
(247,'contribute'),
(174,'contributes'),
(233,'correlation'),
(218,'correlational'),
(170,'counselling'),
(104,'covering'),
(250,'create'),
(181,'creating'),
(276,'crucial'),
(109,'cultural'),
(295,'cutrona'),
(89,'dan'),
(308,'daring'),
(80,'data'),
(59,'decision-making'),
(262,'dengan'),
(252,'denpasar'),
(148,'depression'),
(288,'design'),
(312,'determinants'),
(215,'determine'),
(36,'devaluation'),
(175,'development'),
(57,'differ'),
(28,'differ-'),
(19,'differences'),
(348,'diri'),
(33,'discrimination'),
(66,'discuss'),
(146,'disorders'),
(205,'dissatisfaction'),
(55,'domains'),
(274,'domestic'),
(328,'due'),
(271,'duties'),
(68,'economic'),
(165,'education'),
(315,'effect'),
(176,'effective'),
(324,'employees'),
(29,'ences'),
(168,'enforcement'),
(306,'enhancing'),
(183,'environment'),
(164,'equality'),
(11,'ers'),
(370,'eventually'),
(351,'everyday'),
(65,'evolve'),
(211,'examined'),
(285,'examining'),
(43,'expectations'),
(268,'expected'),
(332,'experienced'),
(31,'explain'),
(115,'explore'),
(45,'external'),
(26,'extrapolate'),
(12,'face'),
(117,'faced'),
(166,'fair'),
(280,'family'),
(203,'feelings'),
(316,'female'),
(61,'finally'),
(137,'findings'),
(138,'focusing'),
(367,'form'),
(350,'found'),
(273,'fulfilling'),
(74,'future'),
(76,'gaps'),
(18,'gender'),
(39,'genesis'),
(254,'gianyar'),
(200,'giving'),
(313,'glass'),
(94,'global'),
(84,'grace'),
(245,'hand'),
(179,'handling'),
(204,'happiness'),
(145,'health'),
(299,'high'),
(244,'higher'),
(304,'highlight'),
(180,'hope'),
(259,'hubungan'),
(97,'human'),
(157,'humanistic'),
(235,'ibm'),
(264,'ibu'),
(330,'identify'),
(195,'image'),
(143,'impacts'),
(67,'implications'),
(305,'importance'),
(206,'inability'),
(368,'inadvertently'),
(151,'include'),
(32,'including'),
(361,'indecisive'),
(359,'independent'),
(51,'indi-'),
(100,'indonesia'),
(69,'inequality'),
(44,'influence'),
(282,'influential'),
(15,'ing'),
(289,'instruments'),
(371,'internalized'),
(185,'intervention'),
(140,'interventions'),
(286,'investigate'),
(290,'involved'),
(96,'involving'),
(364,'irrational'),
(83,'isabella'),
(95,'issue'),
(190,'jasmine'),
(320,'java'),
(341,'jawa'),
(379,'kajian'),
(309,'keisha'),
(85,'kekerasan'),
(81,'ketenagakerjaan'),
(192,'keterkaitan'),
(365,'kinds'),
(347,'konsep'),
(38,'lash'),
(167,'law'),
(363,'leader'),
(58,'leadership'),
(369,'learned'),
(139,'legal'),
(300,'levels'),
(284,'limited'),
(336,'linear'),
(187,'literatur'),
(123,'literature'),
(377,'low'),
(246,'lower'),
(344,'maharani'),
(172,'main'),
(277,'maintaining'),
(297,'majority'),
(243,'meaning'),
(163,'measures'),
(27,'mechanisms'),
(199,'melahirkan'),
(56,'men'),
(144,'mental'),
(124,'method'),
(160,'model'),
(224,'months'),
(267,'mothers'),
(283,'mother’s'),
(256,'negara'),
(60,'negotiation'),
(1,'nira'),
(287,'non-experimental'),
(24,'norms'),
(275,'obligations'),
(322,'obstruction'),
(208,'oneself'),
(249,'open'),
(323,'opportunities'),
(75,'organizational'),
(30,'organizations'),
(196,'pada'),
(345,'pengaruh'),
(260,'perceived'),
(366,'perceptions'),
(87,'perempuan'),
(35,'performance'),
(112,'perpetrators'),
(8,'perspective'),
(375,'perspectives'),
(331,'phenomenon'),
(105,'physical'),
(177,'policies'),
(70,'pose'),
(214,'positions'),
(242,'positive'),
(53,'preferences'),
(34,'prejudice'),
(23,'prescriptive'),
(9,'present'),
(110,'pressure'),
(16,'prevailing'),
(178,'preventing'),
(162,'preventive'),
(209,'previous'),
(132,'process'),
(335,'processed'),
(270,'professional'),
(238,'program'),
(325,'promoted'),
(150,'proposed'),
(340,'provinsi'),
(169,'provision'),
(91,'psikologis'),
(7,'psychological'),
(158,'psychosocial'),
(147,'ptsd'),
(128,'published'),
(227,'purposive'),
(380,'pustaka'),
(291,'pwb'),
(326,'qualified'),
(121,'qualitative'),
(217,'quantitative'),
(71,'questions'),
(103,'reached'),
(159,'readiness'),
(173,'recommendations'),
(101,'recorded'),
(119,'recovery'),
(321,'refers'),
(337,'regression'),
(216,'relationship'),
(126,'relevant'),
(131,'research'),
(298,'respondents'),
(40,'result'),
(239,'results'),
(141,'reveal'),
(338,'revealed'),
(54,'review'),
(14,'review-'),
(232,'rho'),
(98,'rights'),
(202,'rise'),
(20,'role'),
(279,'roles'),
(355,'rooted'),
(296,'russell'),
(292,'ryff'),
(182,'safe'),
(219,'sample'),
(334,'samples'),
(225,'sampling'),
(46,'sanc-'),
(229,'scale'),
(293,'scales'),
(248,'science'),
(354,'scientific'),
(257,'selena'),
(193,'self-acceptance'),
(349,'self-concept'),
(311,'self-efficacy'),
(378,'self-esteem'),
(79,'serikat'),
(318,'servants'),
(171,'services'),
(106,'sexual'),
(373,'shackled'),
(240,'show'),
(142,'significant'),
(333,'sixty'),
(6,'social'),
(358,'society'),
(90,'solusi'),
(127,'sources'),
(352,'speaking'),
(301,'spearman'),
(231,'spearmans'),
(294,'sps'),
(236,'spss'),
(346,'stereotype'),
(25,'stereotypes'),
(108,'stigma'),
(120,'strategies'),
(186,'strategy'),
(241,'strong'),
(210,'studies'),
(113,'study'),
(212,'subjects'),
(362,'suitable'),
(261,'support'),
(353,'supported'),
(184,'supports'),
(307,'survei'),
(278,'sustainability'),
(136,'synthesis'),
(255,'tabanan'),
(188,'tahun'),
(88,'tantangan'),
(226,'technique'),
(198,'telah'),
(129,'ten'),
(342,'tengah'),
(189,'terakhir'),
(86,'terhadap'),
(234,'test'),
(302,'tests'),
(77,'text'),
(17,'theories'),
(21,'theory'),
(152,'therapies'),
(155,'therapy'),
(374,'thoughts'),
(111,'threats'),
(41,'times'),
(360,'timid'),
(47,'tions'),
(357,'truth'),
(73,'understanding'),
(107,'unreported'),
(72,'update'),
(213,'variable'),
(118,'victims'),
(52,'vidual'),
(99,'violations'),
(92,'violence'),
(263,'well-being'),
(237,'windows'),
(4,'women'),
(49,'womens'),
(372,'words'),
(266,'working'),
(5,'workplace'),
(197,'yang'),
(130,'years');
/*!40000 ALTER TABLE `submission_search_keyword_list` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `submission_search_object_keywords`
--

DROP TABLE IF EXISTS `submission_search_object_keywords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `submission_search_object_keywords` (
  `object_id` bigint(20) NOT NULL,
  `keyword_id` bigint(20) NOT NULL,
  `pos` int(11) NOT NULL COMMENT 'Word position of the keyword in the object.',
  UNIQUE KEY `submission_search_object_keywords_pkey` (`object_id`,`pos`),
  KEY `submission_search_object_keywords_keyword_id` (`keyword_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `submission_search_object_keywords`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `submission_search_object_keywords` WRITE;
/*!40000 ALTER TABLE `submission_search_object_keywords` DISABLE KEYS */;
INSERT INTO `submission_search_object_keywords` VALUES
(9,1,0),
(9,2,1),
(10,3,0),
(11,3,35),
(11,3,44),
(10,4,1),
(11,4,6),
(11,4,65),
(11,4,89),
(19,4,1),
(19,4,15),
(19,4,118),
(21,4,1),
(27,4,28),
(27,4,34),
(27,4,96),
(27,4,102),
(29,4,3),
(51,4,19),
(51,4,29),
(51,4,37),
(51,4,44),
(10,5,2),
(11,5,8),
(11,5,70),
(11,5,90),
(35,5,19),
(10,6,3),
(11,6,1),
(11,6,16),
(11,6,27),
(11,6,49),
(11,6,53),
(13,6,11),
(19,6,25),
(19,6,64),
(34,6,2),
(35,6,35),
(35,6,63),
(35,6,78),
(35,6,89),
(35,6,99),
(37,6,1),
(10,7,4),
(11,7,2),
(11,7,28),
(19,7,19),
(19,7,34),
(19,7,63),
(19,7,71),
(19,7,85),
(21,7,2),
(27,7,90),
(34,7,5),
(35,7,11),
(35,7,24),
(35,7,37),
(35,7,58),
(35,7,75),
(35,7,91),
(35,7,102),
(37,7,3),
(10,8,5),
(11,8,3),
(27,8,101),
(11,9,0),
(11,10,4),
(11,11,5),
(11,12,7),
(11,13,9),
(11,14,10),
(11,15,11),
(11,16,12),
(11,17,13),
(11,18,14),
(11,18,23),
(11,18,30),
(11,18,78),
(13,18,0),
(13,18,1),
(13,18,3),
(13,18,6),
(19,18,9),
(19,18,99),
(42,18,0),
(43,18,13),
(43,18,19),
(43,18,42),
(43,18,56),
(45,18,2),
(50,18,2),
(53,18,1),
(11,19,15),
(11,20,17),
(11,20,19),
(13,20,8),
(13,20,12),
(11,21,18),
(11,21,21),
(13,21,10),
(13,21,13),
(11,22,20),
(13,22,9),
(11,23,22),
(11,23,46),
(11,24,24),
(13,24,2),
(11,25,25),
(13,25,4),
(42,25,1),
(43,25,20),
(43,25,43),
(43,25,57),
(45,25,3),
(51,25,0),
(51,25,13),
(51,25,27),
(11,26,26),
(11,27,29),
(11,28,31),
(11,29,32),
(11,30,33),
(11,31,34),
(11,32,36),
(19,32,75),
(11,33,37),
(43,33,14),
(11,34,38),
(11,35,39),
(11,36,40),
(11,37,41),
(11,38,42),
(11,39,43),
(11,40,45),
(11,41,47),
(11,42,48),
(11,43,50),
(11,44,51),
(11,44,74),
(11,45,52),
(11,46,54),
(11,47,55),
(11,48,56),
(19,48,41),
(11,49,57),
(11,49,59),
(51,49,1),
(11,50,58),
(11,50,69),
(11,51,60),
(11,52,61),
(11,53,62),
(11,53,68),
(11,54,63),
(19,54,45),
(11,55,64),
(11,56,66),
(51,56,4),
(11,57,67),
(11,58,71),
(11,59,72),
(11,60,73),
(11,61,75),
(11,62,76),
(11,63,77),
(11,64,79),
(11,65,80),
(11,66,81),
(11,67,82),
(11,68,83),
(19,68,21),
(19,68,72),
(11,69,84),
(19,69,10),
(11,70,85),
(11,71,86),
(11,72,87),
(11,73,88),
(11,74,91),
(13,75,5),
(13,76,7),
(15,77,0),
(23,77,0),
(31,77,0),
(39,77,0),
(47,77,0),
(55,77,0),
(16,78,0),
(16,79,1),
(16,80,2),
(19,80,48),
(19,80,57),
(27,80,48),
(27,80,56),
(43,80,47),
(16,81,3),
(16,82,4),
(17,83,0),
(17,84,1),
(18,85,0),
(18,86,1),
(50,86,3),
(18,87,2),
(26,87,6),
(50,87,6),
(18,88,3),
(18,89,4),
(26,89,2),
(18,90,5),
(18,91,6),
(19,92,0),
(19,92,14),
(19,92,22),
(19,92,38),
(19,92,74),
(19,92,117),
(21,92,0),
(19,93,2),
(19,94,3),
(19,95,4),
(19,96,5),
(19,97,6),
(19,98,7),
(19,99,8),
(19,100,11),
(24,100,0),
(32,100,1),
(35,100,2),
(35,100,41),
(35,100,52),
(40,100,0),
(48,100,4),
(56,100,0),
(19,101,12),
(19,102,13),
(19,102,23),
(19,103,16),
(19,104,17),
(19,105,18),
(19,105,70),
(19,106,20),
(19,107,24),
(19,108,26),
(19,109,27),
(19,110,28),
(19,111,29),
(19,112,30),
(19,113,31),
(19,113,110),
(35,113,30),
(35,113,47),
(35,113,70),
(42,113,7),
(43,113,15),
(43,113,37),
(19,114,32),
(27,114,22),
(35,114,31),
(19,115,33),
(19,116,35),
(19,117,36),
(19,118,37),
(19,118,124),
(19,119,39),
(19,119,125),
(21,119,4),
(19,120,40),
(19,121,42),
(19,122,43),
(19,123,44),
(19,124,46),
(27,124,30),
(35,124,45),
(19,125,47),
(19,126,49),
(19,127,50),
(19,128,51),
(19,129,52),
(19,130,53),
(27,130,37),
(19,131,54),
(27,131,21),
(27,131,47),
(27,131,55),
(27,131,88),
(27,131,99),
(35,131,27),
(35,131,42),
(51,131,10),
(19,132,55),
(27,132,0),
(19,133,56),
(19,134,58),
(19,135,59),
(43,135,51),
(19,136,60),
(19,137,61),
(19,137,67),
(35,137,95),
(43,137,52),
(19,138,62),
(19,139,65),
(19,140,66),
(19,140,83),
(19,141,68),
(19,142,69),
(27,142,69),
(35,142,85),
(19,143,73),
(51,143,28),
(19,144,76),
(19,145,77),
(19,146,78),
(19,147,79),
(19,148,80),
(19,149,81),
(19,150,82),
(19,151,84),
(19,152,86),
(19,153,87),
(19,154,88),
(19,155,89),
(19,155,92),
(19,156,90),
(19,157,91),
(19,158,93),
(19,159,94),
(19,160,95),
(19,161,96),
(19,162,97),
(19,163,98),
(19,164,100),
(19,165,101),
(19,166,102),
(19,167,103),
(19,168,104),
(19,169,105),
(35,169,64),
(19,170,106),
(19,171,107),
(19,172,108),
(19,173,109),
(19,174,111),
(19,175,112),
(19,176,113),
(19,177,114),
(19,178,115),
(19,179,116),
(19,180,119),
(19,181,120),
(19,182,121),
(19,183,122),
(19,184,123),
(21,185,3),
(21,186,5),
(24,187,1),
(24,188,2),
(24,189,3),
(25,190,0),
(25,191,1),
(26,192,0),
(26,193,1),
(27,193,17),
(27,193,25),
(27,193,50),
(27,193,68),
(27,193,77),
(27,193,83),
(27,193,93),
(27,193,104),
(29,193,2),
(26,194,3),
(27,194,7),
(27,194,15),
(27,194,26),
(27,194,52),
(27,194,73),
(27,194,79),
(27,194,85),
(27,194,94),
(27,194,109),
(29,194,0),
(26,195,4),
(27,195,16),
(27,195,27),
(27,195,53),
(27,195,74),
(27,195,80),
(27,195,86),
(27,195,95),
(27,195,110),
(29,195,1),
(26,196,5),
(34,196,7),
(26,197,7),
(26,198,8),
(26,199,9),
(27,200,1),
(27,200,105),
(27,201,2),
(27,201,29),
(27,201,38),
(27,201,97),
(27,201,103),
(27,201,106),
(29,201,4),
(27,202,3),
(27,203,4),
(27,203,6),
(51,203,41),
(27,204,5),
(27,205,8),
(27,206,9),
(27,207,10),
(27,208,11),
(27,209,12),
(27,210,13),
(51,210,12),
(27,211,14),
(27,212,18),
(27,213,19),
(27,214,20),
(43,214,9),
(27,215,23),
(27,216,24),
(27,216,72),
(27,216,92),
(35,216,29),
(35,216,33),
(35,216,87),
(43,216,18),
(27,217,31),
(35,217,43),
(27,218,32),
(35,218,46),
(27,219,33),
(35,219,49),
(27,220,35),
(27,220,40),
(27,221,36),
(27,222,39),
(27,223,41),
(27,224,42),
(27,225,43),
(27,225,46),
(35,225,54),
(27,226,44),
(35,226,55),
(27,227,45),
(35,227,53),
(27,228,49),
(27,229,51),
(27,229,54),
(35,229,61),
(43,229,41),
(43,229,44),
(43,229,46),
(27,230,57),
(27,231,58),
(27,232,59),
(27,233,60),
(35,233,81),
(43,233,55),
(27,234,61),
(27,235,62),
(27,236,63),
(27,237,64),
(27,238,65),
(27,239,66),
(27,239,87),
(27,239,98),
(35,239,69),
(51,239,9),
(27,240,67),
(27,241,70),
(35,241,84),
(43,241,54),
(27,242,71),
(27,242,108),
(35,242,86),
(27,243,75),
(27,244,76),
(27,244,78),
(43,244,8),
(27,245,81),
(27,246,82),
(27,246,84),
(51,246,2),
(27,247,89),
(27,248,91),
(27,249,100),
(27,250,107),
(32,251,0),
(32,252,2),
(32,253,3),
(32,254,4),
(32,255,5),
(32,256,6),
(33,257,0),
(33,258,1),
(34,259,0),
(34,260,1),
(35,260,34),
(35,260,77),
(35,260,88),
(35,260,98),
(37,260,0),
(34,261,3),
(35,261,17),
(35,261,36),
(35,261,79),
(35,261,90),
(35,261,100),
(37,261,2),
(34,262,4),
(34,263,6),
(35,263,12),
(35,263,25),
(35,263,38),
(35,263,59),
(35,263,76),
(35,263,92),
(35,263,103),
(37,263,4),
(34,264,8),
(40,264,1),
(34,265,9),
(40,265,2),
(35,266,0),
(35,266,22),
(35,266,39),
(35,266,50),
(35,266,93),
(35,266,104),
(37,266,5),
(35,267,1),
(35,267,40),
(35,267,51),
(35,267,94),
(35,267,105),
(37,267,6),
(35,268,3),
(35,269,4),
(35,270,5),
(35,271,6),
(35,272,7),
(35,273,8),
(35,274,9),
(35,275,10),
(35,276,13),
(35,277,14),
(35,278,15),
(35,279,16),
(35,280,18),
(35,281,20),
(51,281,15),
(35,282,21),
(35,283,23),
(35,284,26),
(35,285,28),
(35,286,32),
(35,287,44),
(35,288,48),
(35,289,56),
(43,289,38),
(35,290,57),
(43,290,35),
(35,291,60),
(35,292,62),
(35,293,65),
(35,294,66),
(35,295,67),
(35,296,68),
(35,297,71),
(35,298,72),
(35,299,73),
(35,300,74),
(35,301,80),
(35,302,82),
(35,303,83),
(35,304,96),
(35,305,97),
(35,306,101),
(40,307,3),
(40,308,4),
(41,309,0),
(41,310,1),
(42,311,2),
(43,311,21),
(43,311,45),
(43,311,58),
(45,311,4),
(42,312,3),
(42,313,4),
(43,313,0),
(43,313,22),
(43,313,39),
(43,313,59),
(45,313,0),
(42,314,5),
(43,314,1),
(43,314,23),
(43,314,40),
(43,314,60),
(45,314,1),
(42,315,6),
(42,316,8),
(43,316,5),
(43,316,26),
(43,316,32),
(43,316,63),
(42,317,9),
(43,317,27),
(43,317,33),
(43,317,64),
(42,318,10),
(43,318,28),
(43,318,34),
(43,318,65),
(42,319,11),
(43,319,29),
(43,319,66),
(42,320,12),
(43,320,30),
(43,320,67),
(43,321,2),
(43,322,3),
(43,323,4),
(43,324,6),
(43,325,7),
(43,326,10),
(43,327,11),
(43,328,12),
(43,329,16),
(43,330,17),
(43,331,24),
(43,331,61),
(43,332,25),
(43,332,62),
(43,333,31),
(43,334,36),
(43,335,48),
(43,336,49),
(43,337,50),
(43,338,53),
(48,339,0),
(48,340,1),
(48,341,2),
(48,342,3),
(49,343,0),
(49,344,1),
(50,345,0),
(50,346,1),
(51,346,39),
(53,346,0),
(50,347,4),
(50,348,5),
(51,349,3),
(51,349,32),
(53,349,2),
(51,350,5),
(51,351,6),
(51,352,7),
(51,353,8),
(51,354,11),
(51,355,14),
(51,356,16),
(51,357,17),
(51,358,18),
(51,359,20),
(51,360,21),
(51,361,22),
(51,362,23),
(51,363,24),
(51,364,25),
(51,365,26),
(51,366,30),
(51,367,31),
(51,368,33),
(51,369,34),
(51,370,35),
(51,371,36),
(51,372,38),
(51,373,40),
(51,374,42),
(51,375,43),
(51,376,45),
(51,377,46),
(51,378,47),
(56,379,1),
(56,380,2);
/*!40000 ALTER TABLE `submission_search_object_keywords` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `submission_search_objects`
--

DROP TABLE IF EXISTS `submission_search_objects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `submission_search_objects` (
  `object_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `submission_id` bigint(20) NOT NULL,
  `type` int(11) NOT NULL COMMENT 'Type of item. E.g., abstract, fulltext, etc.',
  `assoc_id` bigint(20) DEFAULT NULL COMMENT 'Optional ID of an associated record (e.g., a file_id)',
  PRIMARY KEY (`object_id`),
  KEY `submission_search_object_submission` (`submission_id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `submission_search_objects`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `submission_search_objects` WRITE;
/*!40000 ALTER TABLE `submission_search_objects` DISABLE KEYS */;
INSERT INTO `submission_search_objects` VALUES
(9,1,1,0),
(10,1,2,0),
(11,1,4,0),
(12,1,16,0),
(13,1,17,0),
(14,1,8,0),
(15,1,32,0),
(16,1,64,0),
(17,2,1,0),
(18,2,2,0),
(19,2,4,0),
(20,2,16,0),
(21,2,17,0),
(22,2,8,0),
(23,2,32,0),
(24,2,64,0),
(25,3,1,0),
(26,3,2,0),
(27,3,4,0),
(28,3,16,0),
(29,3,17,0),
(30,3,8,0),
(31,3,32,0),
(32,3,64,0),
(33,4,1,0),
(34,4,2,0),
(35,4,4,0),
(36,4,16,0),
(37,4,17,0),
(38,4,8,0),
(39,4,32,0),
(40,4,64,0),
(41,5,1,0),
(42,5,2,0),
(43,5,4,0),
(44,5,16,0),
(45,5,17,0),
(46,5,8,0),
(47,5,32,0),
(48,5,64,0),
(49,6,1,0),
(50,6,2,0),
(51,6,4,0),
(52,6,16,0),
(53,6,17,0),
(54,6,8,0),
(55,6,32,0),
(56,6,64,0);
/*!40000 ALTER TABLE `submission_search_objects` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `submission_settings`
--

DROP TABLE IF EXISTS `submission_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `submission_settings` (
  `submission_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` mediumtext DEFAULT NULL,
  UNIQUE KEY `submission_settings_pkey` (`submission_id`,`locale`,`setting_name`),
  KEY `submission_settings_submission_id` (`submission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `submission_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `submission_settings` WRITE;
/*!40000 ALTER TABLE `submission_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `submission_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `submission_tombstones`
--

DROP TABLE IF EXISTS `submission_tombstones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `submission_tombstones` (
  `tombstone_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `submission_id` bigint(20) NOT NULL,
  `date_deleted` datetime NOT NULL,
  `journal_id` bigint(20) NOT NULL,
  `section_id` bigint(20) NOT NULL,
  `set_spec` varchar(255) NOT NULL,
  `set_name` varchar(255) NOT NULL,
  `oai_identifier` varchar(255) NOT NULL,
  PRIMARY KEY (`tombstone_id`),
  KEY `submission_tombstones_journal_id` (`journal_id`),
  KEY `submission_tombstones_submission_id` (`submission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `submission_tombstones`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `submission_tombstones` WRITE;
/*!40000 ALTER TABLE `submission_tombstones` DISABLE KEYS */;
/*!40000 ALTER TABLE `submission_tombstones` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `submissions`
--

DROP TABLE IF EXISTS `submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `submissions` (
  `submission_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `context_id` bigint(20) NOT NULL,
  `current_publication_id` bigint(20) DEFAULT NULL,
  `date_last_activity` datetime DEFAULT NULL,
  `date_submitted` datetime DEFAULT NULL,
  `last_modified` datetime DEFAULT NULL,
  `stage_id` bigint(20) NOT NULL DEFAULT 1,
  `locale` varchar(14) DEFAULT NULL,
  `status` smallint(6) NOT NULL DEFAULT 1,
  `submission_progress` smallint(6) NOT NULL DEFAULT 1,
  `work_type` smallint(6) DEFAULT 0,
  PRIMARY KEY (`submission_id`),
  KEY `submissions_context_id` (`context_id`),
  KEY `submissions_publication_id` (`current_publication_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `submissions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `submissions` WRITE;
/*!40000 ALTER TABLE `submissions` DISABLE KEYS */;
INSERT INTO `submissions` VALUES
(1,1,1,'2026-11-25 11:11:44','2026-11-12 10:12:51','2026-11-12 12:10:05',5,'en_US',3,0,0),
(2,1,2,'2026-11-25 11:16:13','2026-11-25 08:34:25','2026-11-25 08:34:25',5,'en_US',3,0,0),
(3,1,3,'2026-11-25 11:28:09','2026-11-25 08:49:44','2026-11-25 08:49:44',5,'en_US',3,0,0),
(4,1,4,'2026-11-25 11:31:03','2026-11-25 08:59:52','2026-11-25 08:59:52',5,'en_US',3,0,0),
(5,1,5,'2026-11-25 11:32:57','2026-11-25 09:07:10','2026-11-25 09:37:54',5,'en_US',3,0,0),
(6,1,6,'2026-11-25 11:34:32','2026-11-25 09:17:36','2026-11-25 09:40:33',5,'en_US',3,0,0);
/*!40000 ALTER TABLE `submissions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `subscription_type_settings`
--

DROP TABLE IF EXISTS `subscription_type_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `subscription_type_settings` (
  `type_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL,
  UNIQUE KEY `subscription_type_settings_pkey` (`type_id`,`locale`,`setting_name`),
  KEY `subscription_type_settings_type_id` (`type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subscription_type_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `subscription_type_settings` WRITE;
/*!40000 ALTER TABLE `subscription_type_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `subscription_type_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `subscription_types`
--

DROP TABLE IF EXISTS `subscription_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `subscription_types` (
  `type_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `journal_id` bigint(20) NOT NULL,
  `cost` double(8,2) NOT NULL,
  `currency_code_alpha` varchar(3) NOT NULL,
  `non_expiring` smallint(6) NOT NULL DEFAULT 0,
  `duration` smallint(6) DEFAULT NULL,
  `format` smallint(6) NOT NULL,
  `institutional` smallint(6) NOT NULL DEFAULT 0,
  `membership` smallint(6) NOT NULL DEFAULT 0,
  `disable_public_display` smallint(6) NOT NULL,
  `seq` double(8,2) NOT NULL,
  PRIMARY KEY (`type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subscription_types`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `subscription_types` WRITE;
/*!40000 ALTER TABLE `subscription_types` DISABLE KEYS */;
/*!40000 ALTER TABLE `subscription_types` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `subscriptions`
--

DROP TABLE IF EXISTS `subscriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `subscriptions` (
  `subscription_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `journal_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `type_id` bigint(20) NOT NULL,
  `date_start` date DEFAULT NULL,
  `date_end` datetime DEFAULT NULL,
  `status` smallint(6) NOT NULL DEFAULT 1,
  `membership` varchar(40) DEFAULT NULL,
  `reference_number` varchar(40) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  PRIMARY KEY (`subscription_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subscriptions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `subscriptions` WRITE;
/*!40000 ALTER TABLE `subscriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `subscriptions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `temporary_files`
--

DROP TABLE IF EXISTS `temporary_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `temporary_files` (
  `file_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `file_name` varchar(90) NOT NULL,
  `file_type` varchar(255) DEFAULT NULL,
  `file_size` bigint(20) NOT NULL,
  `original_file_name` varchar(127) DEFAULT NULL,
  `date_uploaded` datetime NOT NULL,
  PRIMARY KEY (`file_id`),
  KEY `temporary_files_user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `temporary_files`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `temporary_files` WRITE;
/*!40000 ALTER TABLE `temporary_files` DISABLE KEYS */;
INSERT INTO `temporary_files` VALUES
(5,3,'png4289.tmp','image/png',30433,'The Femind_ Journal of Pychology._20261125_171949_0001.png','2026-11-25 11:21:25'),
(6,3,'png659A.tmp','image/png',34189,'The Femind_ Journal of Pychology._20261125_171949_0000.png','2026-11-25 11:23:45'),
(7,3,'png2BE5.tmp','image/png',34189,'The Femind_ Journal of Pychology._20261125_171949_0000.png','2026-11-25 11:25:41');
/*!40000 ALTER TABLE `temporary_files` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `usage_stats_temporary_records`
--

DROP TABLE IF EXISTS `usage_stats_temporary_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usage_stats_temporary_records` (
  `assoc_id` bigint(20) NOT NULL,
  `assoc_type` bigint(20) NOT NULL,
  `day` bigint(20) NOT NULL,
  `entry_time` bigint(20) NOT NULL,
  `metric` bigint(20) NOT NULL DEFAULT 1,
  `country_id` varchar(2) DEFAULT NULL,
  `region` varchar(2) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `load_id` varchar(255) NOT NULL,
  `file_type` smallint(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usage_stats_temporary_records`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `usage_stats_temporary_records` WRITE;
/*!40000 ALTER TABLE `usage_stats_temporary_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `usage_stats_temporary_records` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `user_group_settings`
--

DROP TABLE IF EXISTS `user_group_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_group_settings` (
  `user_group_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL COMMENT '(bool|int|float|string|object)',
  UNIQUE KEY `user_group_settings_pkey` (`user_group_id`,`locale`,`setting_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_group_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `user_group_settings` WRITE;
/*!40000 ALTER TABLE `user_group_settings` DISABLE KEYS */;
INSERT INTO `user_group_settings` VALUES
(1,'en_US','name','Site Admin','string'),
(1,'id_ID','name','##default.groups.name.siteAdmin##','string'),
(2,'','abbrevLocaleKey','default.groups.abbrev.manager','string'),
(2,'','nameLocaleKey','default.groups.name.manager','string'),
(2,'en_US','abbrev','JM','string'),
(2,'en_US','name','Journal manager','string'),
(2,'id_ID','abbrev','JM','string'),
(2,'id_ID','name','Manajer Jurnal','string'),
(3,'','abbrevLocaleKey','default.groups.abbrev.editor','string'),
(3,'','nameLocaleKey','default.groups.name.editor','string'),
(3,'en_US','abbrev','JE','string'),
(3,'en_US','name','Journal editor','string'),
(3,'id_ID','abbrev','JE','string'),
(3,'id_ID','name','Editor Jurnal','string'),
(4,'','abbrevLocaleKey','default.groups.abbrev.productionEditor','string'),
(4,'','nameLocaleKey','default.groups.name.productionEditor','string'),
(4,'en_US','abbrev','ProdE','string'),
(4,'en_US','name','Production editor','string'),
(4,'id_ID','abbrev','ProdE','string'),
(4,'id_ID','name','Editor produksi','string'),
(5,'','abbrevLocaleKey','default.groups.abbrev.sectionEditor','string'),
(5,'','nameLocaleKey','default.groups.name.sectionEditor','string'),
(5,'en_US','abbrev','SecE','string'),
(5,'en_US','name','Section editor','string'),
(5,'id_ID','abbrev','EdBag','string'),
(5,'id_ID','name','Editor Bagian','string'),
(6,'','abbrevLocaleKey','default.groups.abbrev.guestEditor','string'),
(6,'','nameLocaleKey','default.groups.name.guestEditor','string'),
(6,'en_US','abbrev','GE','string'),
(6,'en_US','name','Guest editor','string'),
(6,'id_ID','abbrev','GE','string'),
(6,'id_ID','name','Editor Tamu','string'),
(7,'','abbrevLocaleKey','default.groups.abbrev.copyeditor','string'),
(7,'','nameLocaleKey','default.groups.name.copyeditor','string'),
(7,'en_US','abbrev','CE','string'),
(7,'en_US','name','Copyeditor','string'),
(7,'id_ID','abbrev','CE','string'),
(7,'id_ID','name','Copyeditor','string'),
(8,'','abbrevLocaleKey','default.groups.abbrev.designer','string'),
(8,'','nameLocaleKey','default.groups.name.designer','string'),
(8,'en_US','abbrev','Design','string'),
(8,'en_US','name','Designer','string'),
(8,'id_ID','abbrev','Desain','string'),
(8,'id_ID','name','Desainer','string'),
(9,'','abbrevLocaleKey','default.groups.abbrev.funding','string'),
(9,'','nameLocaleKey','default.groups.name.funding','string'),
(9,'en_US','abbrev','FC','string'),
(9,'en_US','name','Funding coordinator','string'),
(9,'id_ID','abbrev','FC','string'),
(9,'id_ID','name','Koordinator pendanaan','string'),
(10,'','abbrevLocaleKey','default.groups.abbrev.indexer','string'),
(10,'','nameLocaleKey','default.groups.name.indexer','string'),
(10,'en_US','abbrev','IND','string'),
(10,'en_US','name','Indexer','string'),
(10,'id_ID','abbrev','IND','string'),
(10,'id_ID','name','Pengindeks','string'),
(11,'','abbrevLocaleKey','default.groups.abbrev.layoutEditor','string'),
(11,'','nameLocaleKey','default.groups.name.layoutEditor','string'),
(11,'en_US','abbrev','LE','string'),
(11,'en_US','name','Layout Editor','string'),
(11,'id_ID','abbrev','LE','string'),
(11,'id_ID','name','Editor Tata Letak','string'),
(12,'','abbrevLocaleKey','default.groups.abbrev.marketing','string'),
(12,'','nameLocaleKey','default.groups.name.marketing','string'),
(12,'en_US','abbrev','MS','string'),
(12,'en_US','name','Marketing and sales coordinator','string'),
(12,'id_ID','abbrev','MS','string'),
(12,'id_ID','name','Koordinator penjualan dan pemasaran','string'),
(13,'','abbrevLocaleKey','default.groups.abbrev.proofreader','string'),
(13,'','nameLocaleKey','default.groups.name.proofreader','string'),
(13,'en_US','abbrev','PR','string'),
(13,'en_US','name','Proofreader','string'),
(13,'id_ID','abbrev','PR','string'),
(13,'id_ID','name','Proofreader','string'),
(14,'','abbrevLocaleKey','default.groups.abbrev.author','string'),
(14,'','nameLocaleKey','default.groups.name.author','string'),
(14,'en_US','abbrev','AU','string'),
(14,'en_US','name','Author','string'),
(14,'id_ID','abbrev','AU','string'),
(14,'id_ID','name','Penulis','string'),
(15,'','abbrevLocaleKey','default.groups.abbrev.translator','string'),
(15,'','nameLocaleKey','default.groups.name.translator','string'),
(15,'en_US','abbrev','Trans','string'),
(15,'en_US','name','Translator','string'),
(15,'id_ID','abbrev','Trans','string'),
(15,'id_ID','name','Penerjemah','string'),
(16,'','abbrevLocaleKey','default.groups.abbrev.externalReviewer','string'),
(16,'','nameLocaleKey','default.groups.name.externalReviewer','string'),
(16,'en_US','abbrev','R','string'),
(16,'en_US','name','Reviewer','string'),
(16,'id_ID','abbrev','R','string'),
(16,'id_ID','name','Mitra Bestari','string'),
(17,'','abbrevLocaleKey','default.groups.abbrev.reader','string'),
(17,'','nameLocaleKey','default.groups.name.reader','string'),
(17,'en_US','abbrev','Read','string'),
(17,'en_US','name','Reader','string'),
(17,'id_ID','abbrev','Baca','string'),
(17,'id_ID','name','Pembaca','string'),
(18,'','abbrevLocaleKey','default.groups.abbrev.subscriptionManager','string'),
(18,'','nameLocaleKey','default.groups.name.subscriptionManager','string'),
(18,'en_US','abbrev','SubM','string'),
(18,'en_US','name','Subscription Manager','string'),
(18,'id_ID','abbrev','MReg','string'),
(18,'id_ID','name','Manajer Langganan','string');
/*!40000 ALTER TABLE `user_group_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `user_group_stage`
--

DROP TABLE IF EXISTS `user_group_stage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_group_stage` (
  `context_id` bigint(20) NOT NULL,
  `user_group_id` bigint(20) NOT NULL,
  `stage_id` bigint(20) NOT NULL,
  UNIQUE KEY `user_group_stage_pkey` (`context_id`,`user_group_id`,`stage_id`),
  KEY `user_group_stage_context_id` (`context_id`),
  KEY `user_group_stage_user_group_id` (`user_group_id`),
  KEY `user_group_stage_stage_id` (`stage_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_group_stage`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `user_group_stage` WRITE;
/*!40000 ALTER TABLE `user_group_stage` DISABLE KEYS */;
INSERT INTO `user_group_stage` VALUES
(1,3,1),
(1,3,3),
(1,3,4),
(1,3,5),
(1,4,4),
(1,4,5),
(1,5,1),
(1,5,3),
(1,5,4),
(1,5,5),
(1,6,1),
(1,6,3),
(1,6,4),
(1,6,5),
(1,7,4),
(1,8,5),
(1,9,1),
(1,9,3),
(1,10,5),
(1,11,5),
(1,12,4),
(1,13,5),
(1,14,1),
(1,14,3),
(1,14,4),
(1,14,5),
(1,15,1),
(1,15,3),
(1,15,4),
(1,15,5),
(1,16,3);
/*!40000 ALTER TABLE `user_group_stage` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `user_groups`
--

DROP TABLE IF EXISTS `user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_groups` (
  `user_group_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `context_id` bigint(20) NOT NULL,
  `role_id` bigint(20) NOT NULL,
  `is_default` smallint(6) NOT NULL DEFAULT 0,
  `show_title` smallint(6) NOT NULL DEFAULT 1,
  `permit_self_registration` smallint(6) NOT NULL DEFAULT 0,
  `permit_metadata_edit` smallint(6) NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_group_id`),
  KEY `user_groups_user_group_id` (`user_group_id`),
  KEY `user_groups_context_id` (`context_id`),
  KEY `user_groups_role_id` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_groups`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `user_groups` WRITE;
/*!40000 ALTER TABLE `user_groups` DISABLE KEYS */;
INSERT INTO `user_groups` VALUES
(1,0,1,1,0,0,0),
(2,1,16,1,0,0,1),
(3,1,16,1,0,0,1),
(4,1,16,1,0,0,1),
(5,1,17,1,0,0,1),
(6,1,17,1,0,0,0),
(7,1,4097,1,0,0,0),
(8,1,4097,1,0,0,0),
(9,1,4097,1,0,0,0),
(10,1,4097,1,0,0,0),
(11,1,4097,1,0,0,0),
(12,1,4097,1,0,0,0),
(13,1,4097,1,0,0,0),
(14,1,65536,1,0,1,0),
(15,1,65536,1,0,0,0),
(16,1,4096,1,0,1,0),
(17,1,1048576,1,0,1,0),
(18,1,2097152,1,0,0,0);
/*!40000 ALTER TABLE `user_groups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `user_interests`
--

DROP TABLE IF EXISTS `user_interests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_interests` (
  `user_id` bigint(20) NOT NULL,
  `controlled_vocab_entry_id` bigint(20) NOT NULL,
  UNIQUE KEY `u_e_pkey` (`user_id`,`controlled_vocab_entry_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_interests`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `user_interests` WRITE;
/*!40000 ALTER TABLE `user_interests` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_interests` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `user_settings`
--

DROP TABLE IF EXISTS `user_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_settings` (
  `user_id` bigint(20) NOT NULL,
  `locale` varchar(14) NOT NULL DEFAULT '',
  `setting_name` varchar(255) NOT NULL,
  `assoc_type` bigint(20) NOT NULL DEFAULT 0,
  `assoc_id` bigint(20) NOT NULL DEFAULT 0,
  `setting_value` text DEFAULT NULL,
  `setting_type` varchar(6) NOT NULL,
  UNIQUE KEY `user_settings_pkey` (`user_id`,`locale`,`setting_name`,`assoc_type`,`assoc_id`),
  KEY `user_settings_user_id` (`user_id`),
  KEY `user_settings_locale_setting_name_index` (`setting_name`,`locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_settings`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `user_settings` WRITE;
/*!40000 ALTER TABLE `user_settings` DISABLE KEYS */;
INSERT INTO `user_settings` VALUES
(1,'en_US','familyName',0,0,'adminojs','string'),
(1,'en_US','givenName',0,0,'adminojs','string'),
(2,'','orcid',0,0,'','string'),
(2,'en_US','affiliation',0,0,'','string'),
(2,'en_US','biography',0,0,'','string'),
(2,'en_US','familyName',0,0,'Aura','string'),
(2,'en_US','givenName',0,0,'Nisa','string'),
(2,'en_US','preferredPublicName',0,0,'','string'),
(2,'en_US','signature',0,0,'','string'),
(3,'','orcid',0,0,'','string'),
(3,'en_US','affiliation',0,0,'','string'),
(3,'en_US','biography',0,0,'','string'),
(3,'en_US','familyName',0,0,'Raya','string'),
(3,'en_US','givenName',0,0,'Natania','string'),
(3,'en_US','preferredPublicName',0,0,'','string'),
(3,'en_US','signature',0,0,'','string'),
(4,'','orcid',0,0,'','string'),
(4,'en_US','affiliation',0,0,'','string'),
(4,'en_US','biography',0,0,'','string'),
(4,'en_US','familyName',0,0,'Arinda','string'),
(4,'en_US','givenName',0,0,'Istia','string'),
(4,'en_US','preferredPublicName',0,0,'','string'),
(4,'en_US','signature',0,0,'','string'),
(5,'','orcid',0,0,'','string'),
(5,'en_US','affiliation',0,0,'','string'),
(5,'en_US','biography',0,0,'','string'),
(5,'en_US','familyName',0,0,'Alifa','string'),
(5,'en_US','givenName',0,0,'Najwa','string'),
(5,'en_US','preferredPublicName',0,0,'','string'),
(5,'en_US','signature',0,0,'','string'),
(6,'','orcid',0,0,'','string'),
(6,'en_US','affiliation',0,0,'','string'),
(6,'en_US','biography',0,0,'','string'),
(6,'en_US','familyName',0,0,'','string'),
(6,'en_US','givenName',0,0,'Nira','string'),
(6,'en_US','preferredPublicName',0,0,'','string'),
(6,'en_US','signature',0,0,'','string'),
(7,'','orcid',0,0,'','string'),
(7,'en_US','affiliation',0,0,'','string'),
(7,'en_US','biography',0,0,'','string'),
(7,'en_US','familyName',0,0,'','string'),
(7,'en_US','givenName',0,0,'Prof. Dr. Elizabeth Kristi Poerwandari, M.Hum.; Dr. Wenty Marina Minza, S.PSi., M.A.','string'),
(7,'en_US','preferredPublicName',0,0,'','string'),
(7,'en_US','signature',0,0,'','string'),
(8,'','orcid',0,0,'','string'),
(8,'en_US','affiliation',0,0,'','string'),
(8,'en_US','biography',0,0,'','string'),
(8,'en_US','familyName',0,0,'','string'),
(8,'en_US','givenName',0,0,'Prof. Dr. Elizabeth Kristi Poerwandari, M.Hum.','string'),
(8,'en_US','preferredPublicName',0,0,'','string'),
(8,'en_US','signature',0,0,'','string'),
(9,'','orcid',0,0,'','string'),
(9,'en_US','affiliation',0,0,'','string'),
(9,'en_US','biography',0,0,'','string'),
(9,'en_US','familyName',0,0,'','string'),
(9,'en_US','givenName',0,0,'Dr. Wenty Marina Minza, S.PSi., M.A.','string'),
(9,'en_US','preferredPublicName',0,0,'','string'),
(9,'en_US','signature',0,0,'','string'),
(10,'','orcid',0,0,'','string'),
(10,'en_US','affiliation',0,0,'','string'),
(10,'en_US','biography',0,0,'','string'),
(10,'en_US','familyName',0,0,'Grace','string'),
(10,'en_US','givenName',0,0,'Isabella','string'),
(10,'en_US','preferredPublicName',0,0,'','string'),
(10,'en_US','signature',0,0,'','string'),
(11,'','orcid',0,0,'','string'),
(11,'en_US','affiliation',0,0,'','string'),
(11,'en_US','biography',0,0,'','string'),
(11,'en_US','familyName',0,0,'Althea','string'),
(11,'en_US','givenName',0,0,'Jasmine','string'),
(11,'en_US','preferredPublicName',0,0,'','string'),
(11,'en_US','signature',0,0,'','string'),
(12,'','orcid',0,0,'','string'),
(12,'en_US','affiliation',0,0,'','string'),
(12,'en_US','biography',0,0,'','string'),
(12,'en_US','familyName',0,0,'Arunika','string'),
(12,'en_US','givenName',0,0,'Selena','string'),
(12,'en_US','preferredPublicName',0,0,'','string'),
(12,'en_US','signature',0,0,'','string'),
(13,'','orcid',0,0,'','string'),
(13,'en_US','affiliation',0,0,'','string'),
(13,'en_US','biography',0,0,'','string'),
(13,'en_US','familyName',0,0,'Amara','string'),
(13,'en_US','givenName',0,0,'Keisha','string'),
(13,'en_US','preferredPublicName',0,0,'','string'),
(13,'en_US','signature',0,0,'','string'),
(14,'','orcid',0,0,'','string'),
(14,'en_US','affiliation',0,0,'','string'),
(14,'en_US','biography',0,0,'','string'),
(14,'en_US','familyName',0,0,'Maharani','string'),
(14,'en_US','givenName',0,0,'Alya','string'),
(14,'en_US','preferredPublicName',0,0,'','string'),
(14,'en_US','signature',0,0,'','string');
/*!40000 ALTER TABLE `user_settings` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `user_user_groups`
--

DROP TABLE IF EXISTS `user_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_user_groups` (
  `user_group_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  UNIQUE KEY `user_user_groups_pkey` (`user_group_id`,`user_id`),
  KEY `user_user_groups_user_group_id` (`user_group_id`),
  KEY `user_user_groups_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_user_groups`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `user_user_groups` WRITE;
/*!40000 ALTER TABLE `user_user_groups` DISABLE KEYS */;
INSERT INTO `user_user_groups` VALUES
(1,1),
(2,1),
(2,3),
(3,4),
(5,5),
(11,2),
(14,1),
(14,6),
(14,10),
(14,11),
(14,12),
(14,13),
(14,14),
(16,8),
(16,9);
/*!40000 ALTER TABLE `user_user_groups` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(32) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `url` varchar(2047) DEFAULT NULL,
  `phone` varchar(32) DEFAULT NULL,
  `mailing_address` varchar(255) DEFAULT NULL,
  `billing_address` varchar(255) DEFAULT NULL,
  `country` varchar(90) DEFAULT NULL,
  `locales` varchar(255) DEFAULT NULL,
  `gossip` text DEFAULT NULL,
  `date_last_email` datetime DEFAULT NULL,
  `date_registered` datetime NOT NULL,
  `date_validated` datetime DEFAULT NULL,
  `date_last_login` datetime NOT NULL,
  `must_change_password` smallint(6) DEFAULT NULL,
  `auth_id` bigint(20) DEFAULT NULL,
  `auth_str` varchar(255) DEFAULT NULL,
  `disabled` smallint(6) NOT NULL DEFAULT 0,
  `disabled_reason` text DEFAULT NULL,
  `inline_help` smallint(6) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `users_username` (`username`),
  UNIQUE KEY `users_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,'adminojs','$2y$12$yNKhKVESmrdpSWMds6C/b.zB0ta2Z7M0ezO0D2pGXMfAiB5Tb7wCC','natania.raya.2509117@students.um.ac.id',NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,'2026-10-09 06:40:03',NULL,'2026-11-22 06:11:25',0,NULL,NULL,0,NULL,1),
(2,'layout_femind','$2y$10$WruVTiLaCCUTKiLoRZ6FTOOKpI0GSx6K8FSN/OuyGfKZAlOry2BI.','nisa.aura.2509117@students.um.ac.id','','','',NULL,'ID','',NULL,NULL,'2026-11-07 07:04:10',NULL,'2026-11-25 10:38:54',0,0,NULL,0,NULL,1),
(3,'journalmanager_femind','$2y$10$frGyElgt5jp0Xseka7gpZe76NGzR3kpTMx2rRGs8WXdulS6fMhC/a','rayatania952@gmail.com','','','',NULL,'ID','',NULL,NULL,'2026-11-07 07:17:40',NULL,'2026-11-25 10:47:07',0,0,NULL,0,NULL,1),
(4,'managingeditor_femind','$2y$10$WV.Grhb9rEjvAEjIiSYyA.N42eBTZR2m0Ui.nLCnmOWk7IsCzShB.','istia.arinda.2509117@students.um.ac.id','','','',NULL,'ID','',NULL,NULL,'2026-11-07 07:23:23',NULL,'2026-11-25 09:49:56',0,0,NULL,0,NULL,1),
(5,'sectioneditor_femind','$2y$10$5KZ7pqrAPDyfVF/ZUSknCOgUtZ1EF1o3Piazknl7OtGu2YH3e0UYG','najwa.alifa.2509177@students.um.ac.id','','','',NULL,'ID','',NULL,NULL,'2026-11-07 07:25:53',NULL,'2026-11-12 11:06:15',0,0,NULL,0,NULL,1),
(6,'author_femind','$2y$10$0Aykd.1K0UaJDyHr6M.nCuay87QBuiQnNsWTIdj.l3XyQh1qp4wqe','natarazyaa@gmail.com','','','',NULL,'ID','',NULL,NULL,'2026-11-07 09:03:02',NULL,'2026-11-25 07:44:45',1,0,NULL,0,NULL,1),
(8,'reviewer_femind','$2y$10$m0q4R3FgYLjHCY1ORAQDu.4svWmh1a/ki8.gyUwpiIrA38Cg7RHD6','arinda04092006@gmail.com','','','',NULL,'ID','',NULL,NULL,'2026-11-07 09:22:05',NULL,'2026-11-25 09:44:06',0,0,NULL,0,NULL,1),
(9,'reviewer2_femind','$2y$10$o0gdMtYExvp1pklwlZSxq.VuI.tkHZ3BAkF9Xl7QyCKXcSiPYAd3u','istiariinda04@gmail.com','','','',NULL,'ID','',NULL,NULL,'2026-11-07 09:25:13',NULL,'2026-11-25 09:47:19',0,0,NULL,0,NULL,1),
(10,'author2_femind','$2y$10$FaM7RgY24rVerQiFGBp1ReAQGgU9Fp3oEcNi/yY3XAbbFj8OHcshe','Wawaa.0409@gmail.com','','','',NULL,'ID','',NULL,NULL,'2026-11-20 05:32:00',NULL,'2026-11-25 08:18:36',0,0,NULL,0,NULL,1),
(11,'author3_femind','$2y$10$aOWg6BbJeWGhpELNmiN0K.l25e.WaFiE3oKri5CQLVpoLawd7Mn9q','jionaraangel@gmail.com','','','',NULL,'ID','',NULL,NULL,'2026-11-20 05:34:57',NULL,'2026-11-25 08:43:21',0,0,NULL,0,NULL,1),
(12,'author4_femind','$2y$10$GFJ2uwzu5QTNxRcvFC845O62k35lixWW4PbewQWLwzsEGHR0NDiGe','jionaraangeline@gmail.com','','','',NULL,'ID','',NULL,NULL,'2026-11-20 05:37:42',NULL,'2026-11-25 08:51:09',0,0,NULL,0,NULL,1),
(13,'author5_femind','$2y$10$l.RiO45mvCIsMnO9/n4RTe9UaNw74jMgSQTsNN2jUmN.h9JBhXpiK','satokenzie13@gmail.com','','','',NULL,'ID','',NULL,NULL,'2026-11-20 05:39:58',NULL,'2026-11-25 09:04:34',0,0,NULL,0,NULL,1),
(14,'author6_femind','$2y$10$kFxSDg59bepyxC7vLDPL9eWL/IFPgEvGN9LioGdOT054nqBKsuMlW','maowciell@gmail.com','','','',NULL,'ID','',NULL,NULL,'2026-11-20 05:42:14',NULL,'2026-11-25 09:09:26',0,0,NULL,0,NULL,1);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `versions`
--

DROP TABLE IF EXISTS `versions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `versions` (
  `major` int(11) NOT NULL DEFAULT 0 COMMENT 'Major component of version number, e.g. the 2 in OJS 2.3.8-0',
  `minor` int(11) NOT NULL DEFAULT 0 COMMENT 'Minor component of version number, e.g. the 3 in OJS 2.3.8-0',
  `revision` int(11) NOT NULL DEFAULT 0 COMMENT 'Revision component of version number, e.g. the 8 in OJS 2.3.8-0',
  `build` int(11) NOT NULL DEFAULT 0 COMMENT 'Build component of version number, e.g. the 0 in OJS 2.3.8-0',
  `date_installed` datetime NOT NULL,
  `current` smallint(6) NOT NULL DEFAULT 0 COMMENT '1 iff the version entry being described is currently active. This permits the table to store past installation history for forensic purposes.',
  `product_type` varchar(30) DEFAULT NULL COMMENT 'Describes the type of product this row describes, e.g. "plugins.generic" (for a generic plugin) or "core" for the application itelf',
  `product` varchar(30) DEFAULT NULL COMMENT 'Uniquely identifies the product this version row describes, e.g. "ojs2" for OJS 2.x, "languageToggle" for the language toggle block plugin, etc.',
  `product_class_name` varchar(80) DEFAULT NULL COMMENT 'Specifies the class name associated with this product, for plugins, or the empty string where not applicable.',
  `lazy_load` smallint(6) NOT NULL DEFAULT 0 COMMENT '1 iff the row describes a lazy-load plugin; 0 otherwise',
  `sitewide` smallint(6) NOT NULL DEFAULT 0 COMMENT '1 iff the row describes a site-wide plugin; 0 otherwise',
  UNIQUE KEY `versions_pkey` (`product_type`,`product`,`major`,`minor`,`revision`,`build`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `versions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `versions` WRITE;
/*!40000 ALTER TABLE `versions` DISABLE KEYS */;
INSERT INTO `versions` VALUES
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.metadata','dc11','',0,0),
(1,0,1,0,'2026-10-09 06:40:05',1,'plugins.blocks','browse','BrowseBlockPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.blocks','developedBy','DevelopedByBlockPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.blocks','information','InformationBlockPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.blocks','languageToggle','LanguageToggleBlockPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.blocks','makeSubmission','MakeSubmissionBlockPlugin',1,0),
(1,1,0,0,'2026-10-09 06:40:05',1,'plugins.blocks','subscription','SubscriptionBlockPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.gateways','resolver','',0,0),
(1,2,0,0,'2026-10-09 06:40:05',1,'plugins.generic','acron','AcronPlugin',1,1),
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.generic','announcementFeed','AnnouncementFeedPlugin',1,0),
(0,1,0,0,'2026-10-09 06:40:05',1,'plugins.generic','citationStyleLanguage','CitationStyleLanguagePlugin',1,0),
(1,2,0,0,'2026-10-09 06:40:05',1,'plugins.generic','customBlockManager','CustomBlockManagerPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.generic','driver','DRIVERPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.generic','dublinCoreMeta','DublinCoreMetaPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.generic','googleAnalytics','GoogleAnalyticsPlugin',1,0),
(1,1,0,0,'2026-10-09 06:40:05',1,'plugins.generic','googleScholar','GoogleScholarPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.generic','htmlArticleGalley','HtmlArticleGalleyPlugin',1,0),
(1,0,1,0,'2026-10-09 06:40:05',1,'plugins.generic','lensGalley','LensGalleyPlugin',1,0),
(1,1,2,19,'2026-10-09 06:40:05',1,'plugins.generic','orcidProfile','OrcidProfilePlugin',1,0),
(1,0,1,0,'2026-10-09 06:40:05',1,'plugins.generic','pdfJsViewer','PdfJsViewerPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.generic','recommendByAuthor','RecommendByAuthorPlugin',1,1),
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.generic','recommendBySimilarity','RecommendBySimilarityPlugin',1,1),
(1,2,0,0,'2026-10-09 06:40:05',1,'plugins.generic','staticPages','StaticPagesPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:05',1,'plugins.generic','tinymce','TinyMCEPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.generic','usageEvent','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.generic','usageStats','UsageStatsPlugin',0,1),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.generic','webFeed','WebFeedPlugin',1,0),
(2,1,0,0,'2026-10-09 06:40:06',1,'plugins.importexport','crossref','',0,0),
(2,0,0,0,'2026-10-09 06:40:06',1,'plugins.importexport','datacite','',0,0),
(1,1,0,0,'2026-10-09 06:40:06',1,'plugins.importexport','doaj','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.importexport','native','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.importexport','pubmed','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.importexport','users','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.oaiMetadataFormats','dc','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.oaiMetadataFormats','marc','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.oaiMetadataFormats','marcxml','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.oaiMetadataFormats','rfc1807','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.paymethod','manual','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.paymethod','paypal','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.pubIds','doi','DOIPubIdPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.pubIds','urn','URNPubIdPlugin',1,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.reports','articles','',0,0),
(1,1,0,0,'2026-10-09 06:40:06',1,'plugins.reports','counterReport','',0,0),
(2,0,0,0,'2026-10-09 06:40:06',1,'plugins.reports','reviewReport','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.reports','subscriptions','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.reports','views','',0,0),
(1,0,0,0,'2026-10-09 06:40:06',1,'plugins.themes','default','DefaultThemePlugin',1,0),
(3,3,0,7,'2026-10-09 06:39:56',1,'core','ojs2','',0,1);
/*!40000 ALTER TABLE `versions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-11-27 22:08:13
