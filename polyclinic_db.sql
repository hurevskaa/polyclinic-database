/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-13.1.2-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: PolyclinicDB
-- ------------------------------------------------------
-- Server version	13.1.2-MariaDB

SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT;
SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS;
SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION;
SET NAMES utf8mb4;
SET @OLD_TIME_ZONE=@@TIME_ZONE;
SET TIME_ZONE='+00:00';
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO';
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `Appointment`
--

DROP TABLE IF EXISTS `Appointment`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `Appointment` (
  `id_appointment` int(11) NOT NULL AUTO_INCREMENT,
  `appointment_datetime` datetime NOT NULL,
  `id_patient` int(11) NOT NULL,
  `id_doctor` int(11) NOT NULL,
  `id_diagnosis` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_appointment`),
  KEY `id_patient` (`id_patient`),
  KEY `id_doctor` (`id_doctor`),
  KEY `id_diagnosis` (`id_diagnosis`),
  CONSTRAINT `1` FOREIGN KEY (`id_patient`) REFERENCES `Patient` (`id_patient`),
  CONSTRAINT `2` FOREIGN KEY (`id_doctor`) REFERENCES `Doctor` (`id_doctor`),
  CONSTRAINT `3` FOREIGN KEY (`id_diagnosis`) REFERENCES `Diagnosis` (`id_diagnosis`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `Appointment`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Appointment` WRITE;
ALTER TABLE `Appointment` DISABLE KEYS;
INSERT INTO `Appointment` VALUES
(1,'2026-06-10 10:30:00',1,1,NULL),
(2,'2026-06-10 11:15:00',2,3,3),
(3,'2026-06-11 14:00:00',3,4,2),
(4,'2026-06-12 09:30:00',4,1,1),
(5,'2026-06-15 15:00:00',1,2,NULL);
ALTER TABLE `Appointment` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `Cabinet`
--

DROP TABLE IF EXISTS `Cabinet`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `Cabinet` (
  `id_cabinet` int(11) NOT NULL,
  `floor` int(11) NOT NULL,
  `id_department` int(11) NOT NULL,
  PRIMARY KEY (`id_cabinet`),
  KEY `id_department` (`id_department`),
  CONSTRAINT `1` FOREIGN KEY (`id_department`) REFERENCES `Department` (`id_department`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `Cabinet`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Cabinet` WRITE;
ALTER TABLE `Cabinet` DISABLE KEYS;
INSERT INTO `Cabinet` VALUES
(101,2,1),
(102,2,1),
(201,3,2),
(305,4,3);
ALTER TABLE `Cabinet` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `Department`
--

DROP TABLE IF EXISTS `Department`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `Department` (
  `id_department` int(11) NOT NULL AUTO_INCREMENT,
  `dept_name` varchar(100) NOT NULL,
  PRIMARY KEY (`id_department`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `Department`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Department` WRITE;
ALTER TABLE `Department` DISABLE KEYS;
INSERT INTO `Department` VALUES
(1,'Терапевтичне відділення'),
(2,'Хірургічне відділення'),
(3,'Неврологічне відділення');
ALTER TABLE `Department` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `Diagnosis`
--

DROP TABLE IF EXISTS `Diagnosis`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `Diagnosis` (
  `id_diagnosis` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(20) NOT NULL,
  `description` text NOT NULL,
  PRIMARY KEY (`id_diagnosis`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `Diagnosis`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Diagnosis` WRITE;
ALTER TABLE `Diagnosis` DISABLE KEYS;
INSERT INTO `Diagnosis` VALUES
(1,'J06.9','Гостра інфекція верхніх дихальних шляхів неуточнена'),
(2,'M54.5','Біль у попереку (люмбаго)'),
(3,'S93.4','Розтягнення та перенапруження зв\'язок гомілковостопного суглоба');
ALTER TABLE `Diagnosis` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `Doctor`
--

DROP TABLE IF EXISTS `Doctor`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `Doctor` (
  `id_doctor` int(11) NOT NULL AUTO_INCREMENT,
  `doctor_name` varchar(150) NOT NULL,
  `specialty` varchar(100) NOT NULL,
  `schedule` varchar(100) NOT NULL,
  `id_cabinet` int(11) NOT NULL,
  PRIMARY KEY (`id_doctor`),
  UNIQUE KEY `id_cabinet` (`id_cabinet`),
  CONSTRAINT `1` FOREIGN KEY (`id_cabinet`) REFERENCES `Cabinet` (`id_cabinet`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `Doctor`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Doctor` WRITE;
ALTER TABLE `Doctor` DISABLE KEYS;
INSERT INTO `Doctor` VALUES
(1,'Ковальчук Петро Іванович','Терапевт','Пн-Пт 09:00-14:00',101),
(2,'Мельник Олена Сергіївна','Педіатр','Пн-Пт 12:00-17:00',102),
(3,'Бондаренко Андрій Вікторович','Хірург','Вт-Сб 08:00-14:00',201),
(4,'Ткаченко Ірина Миколаївна','Невролог','Пн-Чт 10:00-16:00',305);
ALTER TABLE `Doctor` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `Patient`
--

DROP TABLE IF EXISTS `Patient`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `Patient` (
  `id_patient` int(11) NOT NULL AUTO_INCREMENT,
  `patient_name` varchar(150) NOT NULL,
  `birth_date` date NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_patient`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `Patient`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `Patient` WRITE;
ALTER TABLE `Patient` DISABLE KEYS;
INSERT INTO `Patient` VALUES
(1,'Шевченко Марія Василівна','1995-05-12','+380501234567'),
(2,'Коваленко Дмитро Олександрович','1988-11-23','+380679876543'),
(3,'Сидоренко Анна Ігорівна','2001-03-15','+380934567890'),
(4,'Мороз Віктор Петрович','1974-08-04','+380507654321');
ALTER TABLE `Patient` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
SET TIME_ZONE=@OLD_TIME_ZONE;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT;
SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS;
SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-11-29 17:19:02
