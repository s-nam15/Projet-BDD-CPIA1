CREATE DATABASE  IF NOT EXISTS `projet1` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `projet1`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: projet1
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `agence`
--

DROP TABLE IF EXISTS `agence`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agence` (
  `id_Agence` int NOT NULL,
  `Nom_Agence` varchar(50) NOT NULL,
  `Adresse` varchar(50) NOT NULL,
  `id_Ville` int NOT NULL,
  PRIMARY KEY (`id_Agence`),
  KEY `id_Ville` (`id_Ville`),
  CONSTRAINT `agence_ibfk_1` FOREIGN KEY (`id_Ville`) REFERENCES `ville` (`id_Ville`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agence`
--

LOCK TABLES `agence` WRITE;
/*!40000 ALTER TABLE `agence` DISABLE KEYS */;
INSERT INTO `agence` VALUES (1,'Agence Paris','10 rue de Paris',1),(2,'Agence Marseille','25 avenue Méditerranée',3),(3,'Agence Lyon','18 boulevard des Alpes',5),(4,'Agence Bordeaux','2 place de la Victoire',7),(5,'Agence Toulouse','7 allée du Midi',9),(6,'Agence Lille','14 rue des Mines',11),(7,'Agence Strasbourg','36 rue de la République',13),(8,'Agence Rennes','3 rue des Corsaires',15),(9,'Agence Rouen','9 Rue Marie Duboccage',17),(10,'Agence Orléans','11 rue de la Loire',19),(11,'Agence Dijon','20 rue de la Combe',21),(12,'Agence Nantes','6 rue Atlantique',23),(13,'Agence Ajaccio','9 avenue du Maquis',25);
/*!40000 ALTER TABLE `agence` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `agent_administratif`
--

DROP TABLE IF EXISTS `agent_administratif`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agent_administratif` (
  `id_Personne` int NOT NULL,
  PRIMARY KEY (`id_Personne`),
  CONSTRAINT `agent_administratif_ibfk_1` FOREIGN KEY (`id_Personne`) REFERENCES `personne` (`id_Personne`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agent_administratif`
--

LOCK TABLES `agent_administratif` WRITE;
/*!40000 ALTER TABLE `agent_administratif` DISABLE KEYS */;
INSERT INTO `agent_administratif` VALUES (2),(3),(7),(8),(12),(13),(17),(18),(22),(23),(27),(28),(32),(33),(37),(38),(42),(43),(47),(48),(52),(53),(57),(58),(62),(63);
/*!40000 ALTER TABLE `agent_administratif` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `agent_technique`
--

DROP TABLE IF EXISTS `agent_technique`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agent_technique` (
  `id_Personne` int NOT NULL,
  PRIMARY KEY (`id_Personne`),
  CONSTRAINT `agent_technique_ibfk_1` FOREIGN KEY (`id_Personne`) REFERENCES `personne` (`id_Personne`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agent_technique`
--

LOCK TABLES `agent_technique` WRITE;
/*!40000 ALTER TABLE `agent_technique` DISABLE KEYS */;
INSERT INTO `agent_technique` VALUES (4),(5),(9),(10),(14),(15),(19),(20),(24),(25),(29),(30),(34),(35),(39),(40),(44),(45),(49),(50),(54),(55),(59),(60),(64),(65);
/*!40000 ALTER TABLE `agent_technique` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `calendrier`
--

DROP TABLE IF EXISTS `calendrier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `calendrier` (
  `id_Calendrier` int NOT NULL,
  `Date_releve` date NOT NULL,
  PRIMARY KEY (`id_Calendrier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calendrier`
--

LOCK TABLES `calendrier` WRITE;
/*!40000 ALTER TABLE `calendrier` DISABLE KEYS */;
INSERT INTO `calendrier` VALUES (1,'2017-01-01'),(2,'2017-02-01'),(3,'2017-03-01'),(4,'2017-04-01'),(5,'2017-05-01'),(6,'2017-06-01'),(7,'2017-07-01'),(8,'2017-08-01'),(9,'2017-09-01'),(10,'2017-10-01'),(11,'2017-11-01'),(12,'2017-12-01'),(13,'2018-01-01'),(14,'2018-02-01'),(15,'2018-03-01'),(16,'2018-04-01'),(17,'2018-05-01'),(18,'2018-06-01'),(19,'2018-07-01'),(20,'2018-08-01'),(21,'2018-09-01'),(22,'2018-10-01'),(23,'2018-11-01'),(24,'2018-12-01'),(25,'2019-01-01'),(26,'2019-02-01'),(27,'2019-03-01'),(28,'2019-04-01'),(29,'2019-05-01'),(30,'2019-06-01'),(31,'2019-07-01'),(32,'2019-08-01'),(33,'2019-09-01'),(34,'2019-10-01'),(35,'2019-11-01'),(36,'2019-12-01'),(37,'2020-01-01'),(38,'2020-02-01'),(39,'2020-03-01'),(40,'2020-04-01'),(41,'2020-05-01'),(42,'2020-06-01'),(43,'2020-07-01'),(44,'2020-08-01'),(45,'2020-09-01'),(46,'2020-10-01'),(47,'2020-11-01'),(48,'2020-12-01'),(49,'2021-01-01'),(50,'2021-02-01'),(51,'2021-03-01'),(52,'2021-04-01'),(53,'2021-05-01'),(54,'2021-06-01'),(55,'2021-07-01'),(56,'2021-08-01'),(57,'2021-09-01'),(58,'2021-10-01'),(59,'2021-11-01'),(60,'2021-12-01'),(61,'2022-01-01'),(62,'2022-02-01'),(63,'2022-03-01'),(64,'2022-04-01'),(65,'2022-05-01'),(66,'2022-06-01'),(67,'2022-07-01'),(68,'2022-08-01'),(69,'2022-09-01'),(70,'2022-10-01'),(71,'2022-11-01'),(72,'2022-12-01'),(73,'2023-01-01'),(74,'2023-02-01'),(75,'2023-03-01'),(76,'2023-04-01'),(77,'2023-05-01'),(78,'2023-06-01'),(79,'2023-07-01'),(80,'2023-08-01'),(81,'2023-09-01'),(82,'2023-10-01'),(83,'2023-11-01'),(84,'2023-12-01'),(85,'2024-01-01'),(86,'2024-02-01'),(87,'2024-03-01'),(88,'2024-04-01'),(89,'2024-05-01'),(90,'2024-06-01'),(91,'2024-07-01'),(92,'2024-08-01'),(93,'2024-09-01'),(94,'2024-10-01'),(95,'2024-11-01'),(96,'2024-12-01');
/*!40000 ALTER TABLE `calendrier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `capteur`
--

DROP TABLE IF EXISTS `capteur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `capteur` (
  `id_Capteur` int NOT NULL,
  `Etat` tinyint(1) NOT NULL,
  `id_Ville` int NOT NULL,
  `id_Personne` int NOT NULL,
  `id_Gaz` int NOT NULL,
  PRIMARY KEY (`id_Capteur`),
  KEY `id_Ville` (`id_Ville`),
  KEY `id_Personne` (`id_Personne`),
  KEY `id_Gaz` (`id_Gaz`),
  CONSTRAINT `capteur_ibfk_1` FOREIGN KEY (`id_Ville`) REFERENCES `ville` (`id_Ville`),
  CONSTRAINT `capteur_ibfk_2` FOREIGN KEY (`id_Personne`) REFERENCES `agent_technique` (`id_Personne`),
  CONSTRAINT `capteur_ibfk_3` FOREIGN KEY (`id_Gaz`) REFERENCES `gaz` (`id_Gaz`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `capteur`
--

LOCK TABLES `capteur` WRITE;
/*!40000 ALTER TABLE `capteur` DISABLE KEYS */;
INSERT INTO `capteur` VALUES (1,1,1,4,1),(2,1,1,4,2),(3,1,1,4,3),(4,1,1,5,4),(5,1,1,5,5),(6,1,1,4,6),(7,1,2,4,1),(8,1,2,4,2),(9,1,2,4,3),(10,1,2,5,4),(11,1,2,5,5),(12,1,2,4,6),(13,1,3,9,1),(14,1,3,9,2),(15,1,3,9,3),(16,1,3,10,4),(17,1,3,10,5),(18,1,3,9,6),(19,1,4,9,1),(20,1,4,9,2),(21,1,4,9,3),(22,1,4,10,4),(23,1,4,10,5),(24,1,4,9,6),(25,1,5,14,1),(26,1,5,14,2),(27,1,5,14,3),(28,1,5,15,4),(29,1,5,15,5),(30,1,5,14,6),(31,1,6,14,1),(32,1,6,14,2),(33,1,6,14,3),(34,1,6,15,4),(35,1,6,15,5),(36,1,6,14,6),(37,1,7,19,1),(38,1,7,19,2),(39,1,7,19,3),(40,1,7,20,4),(41,1,7,20,5),(42,1,7,19,6),(43,1,8,19,1),(44,1,8,19,2),(45,1,8,19,3),(46,1,8,20,4),(47,1,8,20,5),(48,1,8,19,6),(49,1,9,24,1),(50,1,9,24,2),(51,1,9,24,3),(52,1,9,25,4),(53,1,9,25,5),(54,1,9,24,6),(55,1,10,24,1),(56,1,10,24,2),(57,1,10,24,3),(58,1,10,25,4),(59,1,10,25,5),(60,1,10,24,6),(61,1,11,29,1),(62,1,11,29,2),(63,1,11,29,3),(64,1,11,30,4),(65,1,11,30,5),(66,1,11,29,6),(67,1,12,29,1),(68,1,12,29,2),(69,1,12,29,3),(70,1,12,30,4),(71,1,12,30,5),(72,1,12,29,6),(73,1,13,34,1),(74,1,13,34,2),(75,1,13,34,3),(76,1,13,35,4),(77,1,13,35,5),(78,1,13,34,6),(79,1,14,34,1),(80,1,14,34,2),(81,1,14,34,3),(82,1,14,35,4),(83,1,14,35,5),(84,1,14,34,6),(85,1,15,39,1),(86,1,15,39,2),(87,1,15,39,3),(88,1,15,40,4),(89,1,15,40,5),(90,1,15,39,6),(91,1,16,39,1),(92,1,16,39,2),(93,1,16,39,3),(94,1,16,40,4),(95,1,16,40,5),(96,1,16,39,6),(97,1,17,44,1),(98,1,17,44,2),(99,1,17,44,3),(100,1,17,45,4),(101,1,17,45,5),(102,1,17,44,6),(103,1,18,44,1),(104,1,18,44,2),(105,1,18,44,3),(106,1,18,45,4),(107,1,18,45,5),(108,1,18,44,6),(109,1,19,49,1),(110,1,19,49,2),(111,1,19,49,3),(112,1,19,50,4),(113,1,19,50,5),(114,1,19,49,6),(115,1,20,49,1),(116,1,20,49,2),(117,1,20,49,3),(118,1,20,50,4),(119,1,20,50,5),(120,1,20,49,6),(121,1,21,54,1),(122,1,21,54,2),(123,1,21,54,3),(124,1,21,55,4),(125,1,21,55,5),(126,1,21,54,6),(127,1,22,54,1),(128,1,22,54,2),(129,1,22,54,3),(130,1,22,55,4),(131,1,22,55,5),(132,1,22,54,6),(133,1,23,59,1),(134,1,23,59,2),(135,1,23,59,3),(136,1,23,60,4),(137,1,23,60,5),(138,1,23,59,6),(139,1,24,59,1),(140,1,24,59,2),(141,1,24,59,3),(142,1,24,60,4),(143,1,24,60,5),(144,1,24,59,6),(145,1,25,64,1),(146,1,25,64,2),(147,1,25,64,3),(148,1,25,65,4),(149,1,25,65,5),(150,1,25,64,6),(151,1,26,64,1),(152,1,26,64,2),(153,1,26,64,3),(154,1,26,65,4),(155,1,26,65,5),(156,1,26,64,6);
/*!40000 ALTER TABLE `capteur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chef_agence`
--

DROP TABLE IF EXISTS `chef_agence`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chef_agence` (
  `id_Personne` int NOT NULL,
  `Diplome` varchar(50) NOT NULL,
  PRIMARY KEY (`id_Personne`),
  CONSTRAINT `chef_agence_ibfk_1` FOREIGN KEY (`id_Personne`) REFERENCES `personne` (`id_Personne`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chef_agence`
--

LOCK TABLES `chef_agence` WRITE;
/*!40000 ALTER TABLE `chef_agence` DISABLE KEYS */;
INSERT INTO `chef_agence` VALUES (1,'Master en Informatique'),(6,'Licence en Marketing'),(11,'Doctorat en Biologie'),(16,'Master en Gestion'),(21,'Licence en Droit'),(26,'Master en Psychologie'),(31,'Licence en Sciences Sociales'),(36,'Master en Histoire'),(41,'Doctorat en Physique'),(46,'Licence en Arts'),(51,'Master en Finance'),(56,'Master en Linguistique'),(61,'Licence en Sciences Politiques');
/*!40000 ALTER TABLE `chef_agence` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gaz`
--

DROP TABLE IF EXISTS `gaz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `gaz` (
  `id_Gaz` int NOT NULL,
  `Nom_Gaz` varchar(50) NOT NULL,
  `Formule` varchar(50) NOT NULL,
  `id_Type` int NOT NULL,
  PRIMARY KEY (`id_Gaz`),
  KEY `id_Type` (`id_Type`),
  CONSTRAINT `gaz_ibfk_1` FOREIGN KEY (`id_Type`) REFERENCES `type` (`id_Type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gaz`
--

LOCK TABLES `gaz` WRITE;
/*!40000 ALTER TABLE `gaz` DISABLE KEYS */;
INSERT INTO `gaz` VALUES (1,'Protoxyde d\'azote','N2O',1),(2,'Ozone troposphérique','O3',1),(3,'Méthane','CH4',1),(4,'Hydrofluorocarbures','HFC',2),(5,'Hexafluorure de soufre','SF6',2),(6,'Dioxyde de carbone','CO2',1);
/*!40000 ALTER TABLE `gaz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personne`
--

DROP TABLE IF EXISTS `personne`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personne` (
  `id_Personne` int NOT NULL,
  `Nom` varchar(50) NOT NULL,
  `Prenom` varchar(50) NOT NULL,
  `Date_de_naissance` date NOT NULL,
  `Date_de_prise` date NOT NULL,
  `Adresse` varchar(50) NOT NULL,
  `Sexe` varchar(1) NOT NULL,
  `id_Ville` int NOT NULL,
  `id_Agence` int NOT NULL,
  PRIMARY KEY (`id_Personne`),
  KEY `id_Ville` (`id_Ville`),
  KEY `id_Agence` (`id_Agence`),
  CONSTRAINT `personne_ibfk_1` FOREIGN KEY (`id_Ville`) REFERENCES `ville` (`id_Ville`),
  CONSTRAINT `personne_ibfk_2` FOREIGN KEY (`id_Agence`) REFERENCES `agence` (`id_Agence`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personne`
--

LOCK TABLES `personne` WRITE;
/*!40000 ALTER TABLE `personne` DISABLE KEYS */;
INSERT INTO `personne` VALUES (1,'Dupont','Jean','1990-01-15','2020-06-01','12 rue de Paris','M',1,1),(2,'Martin','Sophie','1985-03-22','2018-02-15','15 rue de Paris','F',1,1),(3,'Bernard','Lucie','1992-07-30','2021-11-05','11 rue de Paris','F',1,1),(4,'Leroy','Paul','1988-05-10','2019-04-20','14 rue de Paris','M',1,1),(5,'Garnier','Alice','1995-08-08','2020-01-25','13 rue de Paris','F',1,1),(6,'Lemoine','Marc','1983-12-15','2022-03-15','30 avenue Méditerranée','M',3,2),(7,'Faure','Marie','1991-09-12','2021-07-10','28 avenue Méditerranée','F',3,2),(8,'Moreau','Claire','1987-11-20','2019-05-18','26 avenue Méditerranée','F',3,2),(9,'Blanc','Thomas','1994-02-28','2020-09-22','24 avenue Méditerranée','M',3,2),(10,'Giraud','Nicolas','1990-04-15','2018-11-11','20 avenue Méditerranée','M',3,2),(11,'Chevalier','Chloé','1985-04-12','2021-12-01','22 boulevard des Alpes','F',5,3),(12,'Boucher','David','1992-07-27','2019-05-15','19 boulevard des Alpes','M',5,3),(13,'Roux','Alice','1996-10-10','2023-03-23','21 boulevard des Alpes','F',5,3),(14,'Leroux','Julien','1991-02-22','2020-03-12','17 boulevard des Alpes','M',5,3),(15,'Dufresne','Anaïs','1988-08-30','2022-02-14','23 boulevard des Alpes','F',5,3),(16,'Gautier','Remy','1990-03-25','2019-08-30','5 place de la Victoire','M',7,4),(17,'Bailly','Alice','1992-01-01','2018-10-18','6 place de la Victoire','F',7,4),(18,'Renaud','Victor','1994-11-29','2021-05-05','4 place de la Victoire','M',7,4),(19,'Charron','Elodie','1989-02-21','2020-11-01','7 place de la Victoire','F',7,4),(20,'Vasseur','Lucas','1983-07-10','2019-03-15','3 place de la Victoire','M',7,4),(21,'Pires','Eric','1980-08-18','2020-03-12','8 allée du Midi','M',9,5),(22,'Lemoine','Laura','1986-02-22','2021-01-30','7 allée du Midi','F',9,5),(23,'Meyer','Antoine','1993-11-05','2019-09-17','9 allée du Midi','M',9,5),(24,'Colin','Sarah','1991-08-05','2023-06-10','6 allée du Midi','F',9,5),(25,'Cheval','Gabriel','1995-09-15','2020-08-01','5 allée du Midi','M',9,5),(26,'Gauvin','Anaïs','1988-06-20','2021-04-15','16 rue des Mines','F',11,6),(27,'Noyer','Paul','1990-05-12','2019-12-11','14 rue des Mines','M',11,6),(28,'Simon','Céline','1995-03-04','2020-07-22','15 rue des Mines','F',11,6),(29,'Lemoine','Florian','1993-11-05','2022-09-17','12 rue des Mines','M',11,6),(30,'Marin','Clara','1992-04-18','2018-11-29','18 rue des Mines','F',11,6),(31,'Schmitt','Anaïs','1988-06-20','2021-04-15','38 rue de la République','F',13,7),(32,'Simon','Nicolas','1990-05-12','2019-12-11','36 rue de la République','M',13,7),(33,'Dufour','Pauline','1994-01-30','2022-06-09','40 rue de la République','F',13,7),(34,'Giraud','Benoit','1991-09-12','2021-07-15','39 rue de la République','M',13,7),(35,'Renaud','Sophie','1996-01-15','2020-08-25','41 rue de la République','F',13,7),(36,'Lemoine','Elodie','1991-07-15','2018-11-28','2 rue des Corsaires','F',15,8),(37,'Bernard','Victor','1990-09-18','2020-02-14','4 rue des Corsaires','M',15,8),(38,'Pichon','Sophie','1995-03-04','2021-03-19','3 rue des Corsaires','F',15,8),(39,'Leroux','Hugo','1988-12-30','2019-06-05','1 rue des Corsaires','M',15,8),(40,'Faure','Léa','1994-10-11','2022-09-20','5 rue des Corsaires','F',15,8),(41,'Gallet','Mathieu','1987-12-09','2019-05-05','8 Rue Marie Duboccage','M',17,9),(42,'Maréchal','Céline','1993-08-15','2020-01-12','10 Rue Marie Duboccage','F',17,9),(43,'Renaud','Juliette','1992-04-22','2021-03-19','7 Rue Marie Duboccage','F',17,9),(44,'Bernard','Lucas','1986-11-17','2019-07-01','9 Rue Marie Duboccage','M',17,9),(45,'Bailly','Jessie','1995-02-19','2022-04-30','11 Rue Marie Duboccage','F',17,9),(46,'Bailly','Julien','1986-11-17','2019-07-01','11 rue de la Loire','M',19,10),(47,'Barbier','Lucie','1994-02-19','2021-05-30','10 rue de la Loire','F',19,10),(48,'Marin','Cédric','1991-09-05','2022-11-20','12 rue de la Loire','M',19,10),(49,'Moreau','Emma','1989-06-18','2018-08-20','13 rue de la Loire','F',19,10),(50,'Roux','Léo','1992-04-18','2021-01-25','14 rue de la Loire','M',19,10),(51,'Leroux','Ines','1989-03-16','2020-08-15','18 rue de la Combe','F',21,11),(52,'Giraud','Florian','1995-01-12','2022-04-25','21 rue de la Combe','M',21,11),(53,'Chappuis','Anouk','1990-07-09','2019-10-30','16 rue de la Combe','F',21,11),(54,'Dufresne','Lucas','1988-02-14','2021-12-01','19 rue de la Combe','M',21,11),(55,'Pires','Sonia','1987-10-22','2022-06-15','22 rue de la Combe','F',21,11),(56,'Couturier','Elise','1988-02-22','2021-01-22','9 rue Atlantique','F',23,12),(57,'Lemoine','Nicolas','1996-05-15','2020-07-14','7 rue Atlantique','M',23,12),(58,'Blanchet','Clara','1993-08-30','2019-03-10','5 rue Atlantique','F',23,12),(59,'Carpentier','Julien','1985-04-18','2020-09-01','10 rue Atlantique','M',23,12),(60,'Lavigne','Sophie','1987-11-14','2022-02-10','8 rue Atlantique','F',23,12),(61,'Fournier','Lucas','1992-06-05','2021-12-22','9 avenue du Maquis','M',25,13),(62,'Carpentier','Julien','1985-04-18','2020-09-01','10 avenue du Maquis','M',25,13),(63,'Lavigne','Sophie','1987-11-14','2022-02-10','8 avenue du Maquis','F',25,13),(64,'Bailly','Matthieu','1996-05-01','2022-11-15','11 avenue du Maquis','M',25,13),(65,'Leblanc','Amélie','1990-03-17','2019-12-01','12 avenue du Maquis','F',25,13);
/*!40000 ALTER TABLE `personne` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rapport`
--

DROP TABLE IF EXISTS `rapport`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rapport` (
  `id_Rapport` int NOT NULL,
  `Titre` text NOT NULL,
  `Date_de_creation` date NOT NULL,
  `Ref_rapport` varchar(50) NOT NULL,
  `Analyse` text,
  PRIMARY KEY (`id_Rapport`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rapport`
--

LOCK TABLES `rapport` WRITE;
/*!40000 ALTER TABLE `rapport` DISABLE KEYS */;
INSERT INTO `rapport` VALUES (1,'Évaluation de la qualité de l’air en Île-de-France en 2023','2023-06-15','PAR150623','La qualité de l’air en Île-de-France est globalement satisfaisante avec quelques pics d\'ozone.'),(2,'Les particules fines en Île-de-France en 2020','2020-05-10','PAR100520','Les niveaux de particules fines étaient à la hausse durant les périodes de confinement.'),(3,'Analyse de la pollution en Provence-Alpes-Côte d\'Azur en 2024','2024-07-20','MAR200724','La pollution en Provence-Alpes-Côte d\'Azur a connu une baisse significative grâce aux politiques de circulation.'),(4,'Situation des polluants en Provence-Alpes-Côte d\'Azur en 2019','2019-03-05','MAR050319','Les relevés montrent un pic de dioxyde d\'azote en milieu urbain.'),(5,'La concentration d\'ozone troposphérique en Occitanie en 2023','2023-04-02','TOU020423','La concentration en ozone troposphérique est stable pour les capteurs de la région Occitanie (Toulouse, Montpellier). Elle a augmenté sur les mois de juin-juillet-août pour les zones de Montpellier.'),(6,'Pollution de l’air en Occitanie en 2023','2023-05-02','TOU020523','Des niveaux de pollution accrus ont été mesurés lors des pics d\'activité.'),(7,'Impact de la circulation sur la qualité de l\'air en Occitanie en 2023','2023-06-02','TOU020623','L\'étude montre un lien direct entre la circulation et les niveaux de pollution.'),(8,'Analyse de la qualité de l’air en Auvergne-Rhône-Alpes en 2021','2021-09-01','LYO010921','La pollution de l’air en Auvergne-Rhône-Alpes a montré des tendances similaires à celles de Paris.'),(9,'Évaluation de la qualité de l’air en Auvergne-Rhône-Alpes en 2020','2020-04-25','LYO250420','Les mesures montrent une amélioration des conditions de l’air pendant le confinement.'),(10,'Rapport sur la qualité de l’air en Nouvelle-Aquitaine en 2024','2024-10-05','BOR051024','Nouvelle-Aquitaine a enregistré des niveaux de pollution en baisse grâce à des mesures environnementales.'),(11,'Analyse de la pollution en Nouvelle-Aquitaine en 2020','2020-02-20','BOR200220','Les niveaux de dioxyde de soufre ont été préoccupants pendant l’hiver.'),(12,'État de la qualité de l’air en Hauts-de-France en 2021','2021-11-30','LIL301121','La qualité de l’air reste bonne malgré quelques jours de pollution.'),(13,'Mesure de la pollution en Hauts-de-France en 2020','2020-03-15','LIL150320','Les particules fines étaient en augmentation dans le secteur industriel.'),(14,'Évaluation de la qualité de l’air en Grand Est en 2023','2023-12-10','STR101223','Les données montrent une forte influence des transports sur la qualité de l’air.'),(15,'Analyse de la pollution en Grand Est en 2020','2020-01-05','STR050120','Les tendances de pollution se sont aggravées pendant les mois d’été.'),(16,'Évaluation de la qualité de l’air en Bretagne en 2021','2021-05-15','REN150521','Bretagne a connu une bonne qualité de l’air durant l’année 2021.'),(17,'Rapport sur la pollution en Bretagne en 2020','2020-07-30','REN300720','Les relevés ont montré des niveaux préoccupants pour les particules fines.'),(18,'Analyse de la qualité de l’air en Centre-Val de Loire en 2021','2021-08-20','ORL200821','Centre-Val de Loire a enregistré des niveaux de pollution modérés cette année.'),(19,'Évaluation de la pollution en Centre-Val de Loire en 2020','2020-06-10','ORL100620','Des pics de pollution ont été observés lors de travaux routiers.'),(20,'Évaluation de la qualité de l’air en Bourgogne-Franche-Comté en 2021','2021-09-18','DIJ180921','Bourgogne-Franche-Comté a maintenu une bonne qualité de l’air avec une légère hausse d’ozone.'),(21,'Analyse de la pollution en Bourgogne-Franche-Comté en 2020','2020-05-05','DIJ050520','Les mesures indiquent une variation saisonnière des niveaux de pollution.'),(22,'Analyse de la qualité de l’air en Pays de la Loire en 2021','2021-10-10','NAN101021','Pays de la Loire a montré des améliorations significatives dans la qualité de l’air.'),(23,'Rapport sur la pollution en Pays de la Loire en 2020','2020-02-15','NAN15023','Les niveaux de dioxyde d’azote sont restés stables malgré l’augmentation du trafic.'),(24,'Évaluation de la qualité de l’air en Corse en 2021','2021-03-01','AJA010321','Corse a connu une bonne qualité de l’air avec des mesures d’ozone modérées.'),(25,'Analyse de la pollution en Corse en 2020','2020-08-25','AJA250820','Les pics d’ozone pendant l’été ont été notables, mais gérables.'),(26,'Analyse de la qualité de l’air en Normandie en 2019','2019-06-15','ROU150619','La qualité de l’air en Normandie était au-dessus des normes acceptables.'),(27,'Évaluation de la pollution en Normandie en 2018','2018-09-05','ROU050918','Des campagnes de mesure ont révélé une pollution accrue liée à l’industrie.'),(28,'Étude sur la qualité de l’air en Occitanie en 2023','2023-07-02','TOU020723','Des mesures de nouvelle technologie ont permis de détecter des particules fines à des niveaux inquiétants.');
/*!40000 ALTER TABLE `rapport` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `redaction`
--

DROP TABLE IF EXISTS `redaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `redaction` (
  `id_Personne` int NOT NULL,
  `id_Rapport` int NOT NULL,
  PRIMARY KEY (`id_Personne`,`id_Rapport`),
  KEY `id_Rapport` (`id_Rapport`),
  CONSTRAINT `redaction_ibfk_1` FOREIGN KEY (`id_Personne`) REFERENCES `agent_administratif` (`id_Personne`),
  CONSTRAINT `redaction_ibfk_2` FOREIGN KEY (`id_Rapport`) REFERENCES `rapport` (`id_Rapport`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `redaction`
--

LOCK TABLES `redaction` WRITE;
/*!40000 ALTER TABLE `redaction` DISABLE KEYS */;
INSERT INTO `redaction` VALUES (2,1),(3,2),(7,3),(8,4),(22,5),(22,6),(23,7),(12,8),(13,9),(17,10),(18,11),(27,12),(28,13),(32,14),(33,15),(37,16),(38,17),(47,18),(48,19),(52,20),(53,21),(57,22),(58,23),(62,24),(63,25),(42,26),(43,27),(23,28);
/*!40000 ALTER TABLE `redaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `region`
--

DROP TABLE IF EXISTS `region`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `region` (
  `id_Region` int NOT NULL,
  `Nom_Region` varchar(50) NOT NULL,
  `Code_INSEE` varchar(50) NOT NULL,
  PRIMARY KEY (`id_Region`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `region`
--

LOCK TABLES `region` WRITE;
/*!40000 ALTER TABLE `region` DISABLE KEYS */;
INSERT INTO `region` VALUES (1,'Île-de-France','11'),(2,'Provence-Alpes-Côte d\'Azur','93'),(3,'Auvergne-Rhône-Alpes','84'),(4,'Nouvelle-Aquitaine','75'),(5,'Occitanie','76'),(6,'Hauts-de-France','32'),(7,'Grand Est','44'),(8,'Bretagne','53'),(9,'Normandie','28'),(10,'Centre-Val de Loire','24'),(11,'Bourgogne-Franche-Comté','27'),(12,'Pays de la Loire','52'),(13,'Corse','94');
/*!40000 ALTER TABLE `region` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `releve`
--

DROP TABLE IF EXISTS `releve`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `releve` (
  `id_Releve` int NOT NULL,
  `Ref_releve` varchar(50) NOT NULL,
  `Valeur_ppm` double NOT NULL,
  `id_Capteur` int NOT NULL,
  `id_Calendrier` int NOT NULL,
  PRIMARY KEY (`id_Releve`),
  KEY `id_Capteur` (`id_Capteur`),
  KEY `id_Calendrier` (`id_Calendrier`),
  CONSTRAINT `releve_ibfk_1` FOREIGN KEY (`id_Capteur`) REFERENCES `capteur` (`id_Capteur`),
  CONSTRAINT `releve_ibfk_2` FOREIGN KEY (`id_Calendrier`) REFERENCES `calendrier` (`id_Calendrier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `releve`
--

LOCK TABLES `releve` WRITE;
/*!40000 ALTER TABLE `releve` DISABLE KEYS */;
INSERT INTO `releve` VALUES (1,'PAR-1-2004',456.78,1,40),(2,'PAR-2-2004',12.34,2,40),(3,'PAR-3-2004',98.76,3,40),(4,'PAR-4-2004',250.55,4,40),(5,'PAR-5-2004',125.45,5,40),(6,'PAR-6-2004',393.67,6,40),(7,'PAR-1-2005',44.23,1,41),(8,'PAR-2-2005',67.89,2,41),(9,'PAR-3-2005',452,3,41),(10,'PAR-4-2005',200.12,4,41),(11,'PAR-5-2005',390.87,5,41),(12,'PAR-6-2005',15.63,6,41),(13,'PAR-1-2305',103.23,1,77),(14,'PAR-2-2305',404.56,2,77),(15,'PAR-3-2305',176.89,3,77),(16,'PAR-4-2305',9.99,4,77),(17,'PAR-5-2305',88.88,5,77),(18,'PAR-6-2305',150.3,6,77),(19,'PAR-1-2306',62.01,1,78),(20,'PAR-2-2306',257.89,2,78),(21,'PAR-3-2306',367.45,3,78),(22,'PAR-4-2306',11.11,4,78),(23,'PAR-5-2306',49.5,5,78),(24,'PAR-6-2306',275,6,78),(25,'VER-7-2002',172.31,7,38),(26,'VER-8-2002',302.15,8,38),(27,'VER-9-2002',85.21,9,38),(28,'VER-10-2002',411.9,10,38),(29,'VER-11-2002',1.27,11,38),(30,'VER-12-2002',333.44,12,38),(31,'VER-7-2003',499.99,7,39),(32,'VER-8-2003',287.15,8,39),(33,'VER-9-2003',78.9,9,39),(34,'VER-10-2003',256.78,10,39),(35,'VER-11-2003',345.12,11,39),(36,'VER-12-2003',23.45,12,39),(37,'VER-7-2305',125.75,7,77),(38,'VER-8-2305',389.99,8,77),(39,'VER-9-2305',47.67,9,77),(40,'VER-10-2305',34.89,10,77),(41,'VER-11-2305',418.45,11,77),(42,'VER-12-2305',54.32,12,77),(43,'VER-7-2306',210.1,7,78),(44,'VER-8-2306',159.65,8,78),(45,'VER-9-2306',5.5,9,78),(46,'VER-10-2306',391.12,10,78),(47,'VER-11-2306',222.22,11,78),(48,'VER-12-2306',48.48,12,78),(49,'TOU-49-2305',299.99,49,77),(50,'TOU-50-2305',100.01,50,77),(51,'TOU-51-2305',437.23,51,77),(52,'TOU-52-2305',250,52,77),(53,'TOU-53-2305',190.45,53,77),(54,'TOU-54-2305',68.79,54,77),(55,'TOU-49-2306',245.25,49,78),(56,'TOU-50-2306',300.47,50,78),(57,'TOU-51-2306',75.25,51,78),(58,'TOU-52-2306',480.2,52,78),(59,'TOU-53-2306',50.5,53,78),(60,'TOU-54-2306',167.67,54,78),(61,'MON-55-2305',438.99,55,77),(62,'MON-56-2305',5.01,56,77),(63,'MON-57-2305',100.25,57,77),(64,'MON-58-2305',62.4,58,77),(65,'MON-59-2305',350.78,59,77),(66,'MON-60-2305',289.1,60,77),(67,'MON-55-2306',385.2,55,78),(68,'MON-56-2306',22.22,56,78),(69,'MON-57-2306',490.1,57,78),(70,'MON-58-2306',37.5,58,78),(71,'MON-59-2306',125.01,59,78),(72,'MON-60-2306',90.9,60,78),(73,'REN-85-2305',415.67,85,77),(74,'REN-86-2305',372.12,86,77),(75,'REN-87-2305',44.11,87,77),(76,'REN-88-2305',12.98,88,77),(77,'REN-89-2305',456.88,89,77),(78,'REN-90-2305',150.03,90,77),(79,'REN-85-2306',55.55,85,78),(80,'REN-86-2306',120.12,86,78),(81,'REN-87-2306',302.01,87,78),(82,'REN-88-2306',41.67,88,78),(83,'REN-89-2306',199.99,89,78),(84,'REN-90-2306',270.5,90,78),(85,'BRE-91-2305',111.11,91,77),(86,'BRE-92-2305',38.39,92,77),(87,'BRE-93-2305',75.75,93,77),(88,'BRE-94-2305',484.84,94,77),(89,'BRE-95-2305',19.99,95,77),(90,'BRE-96-2305',63.63,96,77),(91,'BRE-91-2306',80.8,91,78),(92,'BRE-92-2306',226.1,92,78),(93,'BRE-93-2306',111.13,93,78),(94,'BRE-94-2306',35.35,94,78),(95,'BRE-95-2306',478.99,95,78),(96,'BRE-96-2306',150.25,96,78);
/*!40000 ALTER TABLE `releve` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `releve_concerne`
--

DROP TABLE IF EXISTS `releve_concerne`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `releve_concerne` (
  `id_Releve` int NOT NULL,
  `id_Rapport` int NOT NULL,
  PRIMARY KEY (`id_Releve`,`id_Rapport`),
  KEY `id_Rapport` (`id_Rapport`),
  CONSTRAINT `releve_concerne_ibfk_1` FOREIGN KEY (`id_Releve`) REFERENCES `releve` (`id_Releve`),
  CONSTRAINT `releve_concerne_ibfk_2` FOREIGN KEY (`id_Rapport`) REFERENCES `rapport` (`id_Rapport`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `releve_concerne`
--

LOCK TABLES `releve_concerne` WRITE;
/*!40000 ALTER TABLE `releve_concerne` DISABLE KEYS */;
INSERT INTO `releve_concerne` VALUES (13,1),(14,1),(15,1),(16,1),(17,1),(18,1),(19,1),(20,1),(21,1),(22,1),(23,1),(24,1),(37,1),(38,1),(39,1),(40,1),(41,1),(42,1),(43,1),(44,1),(45,1),(46,1),(47,1),(48,1),(1,2),(2,2),(3,2),(4,2),(5,2),(6,2),(7,2),(8,2),(9,2),(10,2),(11,2),(12,2),(25,2),(26,2),(27,2),(28,2),(29,2),(30,2),(31,2),(32,2),(33,2),(34,2),(35,2),(36,2),(49,5),(50,5),(51,5),(52,5),(53,5),(54,5),(55,5),(56,5),(57,5),(58,5),(59,5),(60,5),(61,5),(62,5),(63,5),(64,5),(65,5),(66,5),(67,5),(68,5),(69,5),(70,5),(71,5),(72,5),(49,6),(50,6),(51,6),(52,6),(53,6),(54,6),(55,6),(56,6),(57,6),(58,6),(59,6),(60,6),(61,6),(62,6),(63,6),(64,6),(65,6),(66,6),(67,6),(68,6),(69,6),(70,6),(71,6),(72,6),(49,7),(50,7),(51,7),(52,7),(53,7),(54,7),(55,7),(56,7),(57,7),(58,7),(59,7),(60,7),(61,7),(62,7),(63,7),(64,7),(65,7),(66,7),(67,7),(68,7),(69,7),(70,7),(71,7),(72,7),(73,16),(74,16),(75,16),(76,16),(77,16),(78,16),(79,16),(80,16),(81,16),(82,16),(83,16),(84,16),(85,16),(86,16),(87,16),(88,16),(89,16),(90,16),(91,16),(92,16),(93,16),(94,16),(95,16),(96,16),(49,28),(50,28),(51,28),(52,28),(53,28),(54,28),(55,28),(56,28),(57,28),(58,28),(59,28),(60,28),(61,28),(62,28),(63,28),(64,28),(65,28),(66,28),(67,28),(68,28),(69,28),(70,28),(71,28),(72,28);
/*!40000 ALTER TABLE `releve_concerne` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `type`
--

DROP TABLE IF EXISTS `type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `type` (
  `id_Type` int NOT NULL,
  `Nom_Type` varchar(50) NOT NULL,
  PRIMARY KEY (`id_Type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `type`
--

LOCK TABLES `type` WRITE;
/*!40000 ALTER TABLE `type` DISABLE KEYS */;
INSERT INTO `type` VALUES (1,'GES'),(2,'GESI');
/*!40000 ALTER TABLE `type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ville`
--

DROP TABLE IF EXISTS `ville`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ville` (
  `id_Ville` int NOT NULL,
  `Nom_Ville` varchar(50) NOT NULL,
  `Code_Postal` varchar(50) NOT NULL,
  `id_Region` int NOT NULL,
  PRIMARY KEY (`id_Ville`),
  KEY `id_Region` (`id_Region`),
  CONSTRAINT `ville_ibfk_1` FOREIGN KEY (`id_Region`) REFERENCES `region` (`id_Region`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ville`
--

LOCK TABLES `ville` WRITE;
/*!40000 ALTER TABLE `ville` DISABLE KEYS */;
INSERT INTO `ville` VALUES (1,'Paris','75000',1),(2,'Versailles','78000',1),(3,'Marseille','13000',2),(4,'Nice','06000',2),(5,'Lyon','69000',3),(6,'Grenoble','38000',3),(7,'Bordeaux','33000',4),(8,'Limoges','87000',4),(9,'Toulouse','31000',5),(10,'Montpellier','34000',5),(11,'Lille','59000',6),(12,'Amiens','80000',6),(13,'Strasbourg','67000',7),(14,'Reims','51100',7),(15,'Rennes','35000',8),(16,'Brest','29200',8),(17,'Caen','14000',9),(18,'Rouen','76000',9),(19,'Orléans','45000',10),(20,'Tours','37000',10),(21,'Dijon','21000',11),(22,'Besançon','25000',11),(23,'Nantes','44000',12),(24,'Le Mans','72000',12),(25,'Ajaccio','20000',13),(26,'Bastia','20200',13);
/*!40000 ALTER TABLE `ville` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-16  3:04:34
