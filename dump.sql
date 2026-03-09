-- MySQL dump 10.13  Distrib 9.5.0, for macos15 (arm64)
--
-- Host: 127.0.0.1    Database: club_sport_db
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.28-MariaDB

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
-- Table structure for table `adherent`
--

DROP TABLE IF EXISTS `adherent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adherent` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `date_naissance` date NOT NULL,
  `telephone` varchar(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `equipe_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_90D3F060A76ED395` (`user_id`),
  KEY `IDX_90D3F0606D861B89` (`equipe_id`),
  CONSTRAINT `FK_90D3F0606D861B89` FOREIGN KEY (`equipe_id`) REFERENCES `equipe` (`id`),
  CONSTRAINT `FK_90D3F060A76ED395` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adherent`
--

LOCK TABLES `adherent` WRITE;
/*!40000 ALTER TABLE `adherent` DISABLE KEYS */;
INSERT INTO `adherent` VALUES (6,'maaninou','mohamed','2001-06-29','064624364',11,4),(8,'Imane','Mermouk','2026-05-23','0623636233',1,4),(9,'Nejma','Bakri','2026-05-24','0523443539',2,4);
/*!40000 ALTER TABLE `adherent` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cotisation`
--

DROP TABLE IF EXISTS `cotisation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cotisation` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `montant` double NOT NULL,
  `date_paiement` date NOT NULL,
  `statut` varchar(20) NOT NULL,
  `adherent_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_AE64D2ED25F06C53` (`adherent_id`),
  CONSTRAINT `FK_AE64D2ED25F06C53` FOREIGN KEY (`adherent_id`) REFERENCES `adherent` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cotisation`
--

LOCK TABLES `cotisation` WRITE;
/*!40000 ALTER TABLE `cotisation` DISABLE KEYS */;
INSERT INTO `cotisation` VALUES (2,2000,'2026-01-20','done',6),(3,10000,'2026-01-15','paye',6),(4,30000,'2026-01-10','en attente',6),(5,10000,'2026-01-30','en attente',8);
/*!40000 ALTER TABLE `cotisation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctrine_migration_versions`
--

DROP TABLE IF EXISTS `doctrine_migration_versions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctrine_migration_versions` (
  `version` varchar(191) NOT NULL,
  `executed_at` datetime DEFAULT NULL,
  `execution_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctrine_migration_versions`
--

LOCK TABLES `doctrine_migration_versions` WRITE;
/*!40000 ALTER TABLE `doctrine_migration_versions` DISABLE KEYS */;
/*!40000 ALTER TABLE `doctrine_migration_versions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entrainement`
--

DROP TABLE IF EXISTS `entrainement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entrainement` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `heure` time NOT NULL,
  `lieu` varchar(150) NOT NULL,
  `equipe_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_A27444E56D861B89` (`equipe_id`),
  CONSTRAINT `FK_A27444E56D861B89` FOREIGN KEY (`equipe_id`) REFERENCES `equipe` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entrainement`
--

LOCK TABLES `entrainement` WRITE;
/*!40000 ALTER TABLE `entrainement` DISABLE KEYS */;
INSERT INTO `entrainement` VALUES (3,'2026-07-15','19:22:17','Samstad',4),(4,'2026-07-07','10:16:36','North Andre',4),(5,'2025-11-13','13:13:34','North David',4),(6,'2026-12-29','12:18:36','Lake Jarrett',4),(7,'2026-08-01','12:11:29','Mooreport',4),(8,'2025-04-30','08:16:27','Krystelport',4),(9,'2025-11-17','12:01:44','Lindfort',4),(10,'2026-10-22','13:59:27','Bergeberg',5),(11,'2026-09-21','13:32:28','Schmittland',5),(12,'2025-05-02','15:49:57','South Tessie',5),(13,'2026-05-05','08:01:03','Port Erik',5),(14,'2026-02-27','16:36:46','New Kayleeton',5),(15,'2025-09-20','15:26:03','South Lilian',6),(16,'2025-12-11','19:23:10','Lake Kattie',6),(17,'2025-12-31','08:46:25','Hertaberg',6),(18,'2026-01-14','19:53:52','East Granville',6),(19,'2025-05-01','12:44:49','Borerside',6),(20,'2025-02-18','15:23:02','Gideonton',6),(21,'2026-09-01','11:43:44','Port Novabury',6),(22,'2025-10-16','09:16:31','Larkinmouth',7),(23,'2025-12-28','17:31:32','Lake Rashadtown',7),(24,'2025-02-07','13:59:59','Gislasonfort',7),(25,'2025-02-24','12:20:38','Ryleehaven',7),(26,'2025-11-28','15:46:46','Port Erinchester',7),(27,'2025-07-11','11:21:06','Aydenville',7),(28,'2025-05-23','08:29:23','Carmelland',8),(29,'2026-07-03','19:02:05','Keyshawnburgh',8),(30,'2025-12-13','19:19:22','South Madilynberg',8),(31,'2026-08-23','11:07:44','Elzaville',8),(32,'2025-07-27','12:03:56','Benport',8),(33,'2026-12-16','13:25:35','North Otisstad',8),(34,'2026-04-09','16:30:23','Lake Giuseppe',8);
/*!40000 ALTER TABLE `entrainement` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipe`
--

DROP TABLE IF EXISTS `equipe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipe` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `categorie` varchar(100) NOT NULL,
  `coach_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_2449BA153C105691` (`coach_id`),
  CONSTRAINT `FK_2449BA153C105691` FOREIGN KEY (`coach_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipe`
--

LOCK TABLES `equipe` WRITE;
/*!40000 ALTER TABLE `equipe` DISABLE KEYS */;
INSERT INTO `equipe` VALUES (4,'Yundt-Quitzon','U16',NULL),(5,'Howe Group','U16',NULL),(6,'Prosacco-Erdman','U18',NULL),(7,'McClure, Schuster and Kozey','U14',NULL),(8,'Robel, White and Stanton','Senior',NULL);
/*!40000 ALTER TABLE `equipe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messenger_messages`
--

DROP TABLE IF EXISTS `messenger_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messenger_messages` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `body` longtext NOT NULL,
  `headers` longtext NOT NULL,
  `queue_name` varchar(190) NOT NULL,
  `created_at` datetime NOT NULL,
  `available_at` datetime NOT NULL,
  `delivered_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `IDX_75EA56E0FB7336F0` (`queue_name`),
  KEY `IDX_75EA56E0E3BD61CE` (`available_at`),
  KEY `IDX_75EA56E016BA31DB` (`delivered_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messenger_messages`
--

LOCK TABLES `messenger_messages` WRITE;
/*!40000 ALTER TABLE `messenger_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `messenger_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(180) NOT NULL,
  `roles` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`roles`)),
  `password` varchar(255) NOT NULL,
  `is_verified` tinyint(4) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNIQ_IDENTIFIER_EMAIL` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'user1@gmail.com','[\"ROLE_USER\"]','$2y$13$8k5vXr3rZ8mF2yZ0WZlN7OeZzQpC4N0jvJZJYJqKX3n6F7xG8LqQy',1),(2,'user2@gmail.com','[\"ROLE_USER\"]','$2y$13$8k5vXr3rZ8mF2yZ0WZlN7OeZzQpC4N0jvJZJYJqKX3n6F7xG8LqQy',0),(3,'admin@gmail.com','[\"ROLE_ADMIN\"]','$2y$13$8k5vXr3rZ8mF2yZ0WZlN7OeZzQpC4N0jvJZJYJqKX3n6F7xG8LqQy',1),(4,'test@gmail.com','[\"ROLE_USER\"]','$2y$13$8k5vXr3rZ8mF2yZ0WZlN7OeZzQpC4N0jvJZJYJqKX3n6F7xG8LqQy',0),(5,'manager@gmail.com','[\"ROLE_MANAGER\"]','$2y$13$8k5vXr3rZ8mF2yZ0WZlN7OeZzQpC4N0jvJZJYJqKX3n6F7xG8LqQy',1),(11,'Rovio@gmail.com','[]','$2y$13$pMVO6EQMnrsPT4Ps2VKnPues1hcDEdRiGJ.nJbEnqQWiQgiSLllIG',0),(12,'Mohamed@gmail.com','[]','$2y$13$vyawyEjWguxyhrBUVGdiCODnQf1W/Wa97QcvPtbdieTVvv4mlnkgC',0);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-15 20:31:34
