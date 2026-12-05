-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: security_ms_db
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.5

CREATE DATABASE IF NOT EXISTS security_ms_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE security_ms_db;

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
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `expiration` datetime(6) NOT NULL,
  `token` varchar(255) NOT NULL,
  `used` bit(1) NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK71lqwbwtklmljk3qlsugr1mig` (`token`),
  KEY `FKk3ndxg5xp6v7wd4gjyusp15gq` (`user_id`),
  CONSTRAINT `FKk3ndxg5xp6v7wd4gjyusp15gq` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
INSERT INTO `password_reset_tokens` VALUES (2,'2026-11-02 21:23:26.202664','c51f62ac-fbea-4b3f-bcc5-cec67f0fc10a',_binary '',1),(5,'2026-11-04 21:55:50.171533','da528ca9-208d-47d1-b80a-aa5adc7ecc8c',_binary '',1);
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `method` varchar(20) NOT NULL,
  `url` varchar(255) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_permission_url_method` (`url`,`method`)
) ENGINE=InnoDB AUTO_INCREMENT=442 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (80,'POST','/api/users','Users'),(81,'GET','/api/users','Users'),(82,'GET','/api/users/{id}','Users'),(83,'GET','/api/users/{id}/detail-with-sessions','Users'),(84,'GET','/api/users/{id}/detail-with-roles','Users'),(85,'PUT','/api/users/{id}','Users'),(86,'DELETE','/api/users/{id}','Users'),(87,'POST','/api/users/{id}/profile','Profiles'),(88,'PUT','/api/users/{id}/profile','Profiles'),(89,'GET','/api/users/{id}/profile','Profiles'),(90,'DELETE','/api/users/{id}/profile','Profiles'),(91,'POST','/api/users/{id}/sessions','User Sessions'),(92,'GET','/api/users/{id}/sessions','User Sessions'),(93,'GET','/api/users/{id}/sessions/{id}','User Sessions'),(94,'PUT','/api/users/{id}/sessions/{id}','User Sessions'),(95,'DELETE','/api/users/{id}/sessions/{id}','User Sessions'),(96,'POST','/api/roles','Roles'),(97,'GET','/api/roles','Roles'),(98,'GET','/api/roles/{id}','Roles'),(99,'GET','/api/roles/{id}/detail-with-permissions','Roles'),(100,'PUT','/api/roles/{id}','Roles'),(101,'DELETE','/api/roles/{id}','Roles'),(102,'POST','/api/permissions','Permissions'),(103,'GET','/api/permissions','Permissions'),(104,'GET','/api/permissions/{id}','Permissions'),(105,'PUT','/api/permissions/{id}','Permissions'),(106,'DELETE','/api/permissions/{id}','Permissions'),(107,'POST','/api/profiles','Profiles'),(108,'GET','/api/profiles','Profiles'),(109,'GET','/api/profiles/{id}','Profiles'),(110,'PUT','/api/profiles/{id}','Profiles'),(111,'DELETE','/api/profiles/{id}','Profiles'),(112,'POST','/api/sessions','Sessions'),(113,'GET','/api/sessions','Sessions'),(114,'GET','/api/sessions/{id}','Sessions'),(115,'PUT','/api/sessions/{id}','Sessions'),(116,'DELETE','/api/sessions/{id}','Sessions'),(117,'POST','/api/user-roles','User Roles'),(118,'GET','/api/user-roles','User Roles'),(119,'GET','/api/user-roles/users/{id}','User Roles'),(120,'GET','/api/user-roles/roles/{id}','User Roles'),(121,'DELETE','/api/user-roles/{id}/{id}','User Roles'),(122,'POST','/api/role-permissions','Role Permissions'),(123,'GET','/api/role-permissions','Role Permissions'),(124,'GET','/api/role-permissions/roles/{id}','Role Permissions'),(125,'GET','/api/role-permissions/permissions/{id}','Role Permissions'),(126,'DELETE','/api/role-permissions/{id}/{id}','Role Permissions'),(127,'POST','/api/auth/login','Auth'),(128,'POST','/api/auth/login/verify-2fa','Auth'),(129,'POST','/api/auth/forgot-password','Auth'),(130,'POST','/api/auth/reset-password','Auth'),(131,'POST','/api/auth/oauth/google','Auth'),(132,'POST','/api/auth/oauth/github','Auth'),(133,'POST','/api/auth/logout','Auth'),(134,'POST','/api/auth/register','Auth'),(135,'POST','/api/internal/security/permissions-validation','Security'),(136,'POST','/api/v1/aficionados/{id}/equipos/{id}','negocio'),(137,'DELETE','/api/v1/aficionados/{id}/equipos/{id}','negocio'),(138,'GET','/api/v1/aficionados/{id}/equipos','negocio'),(139,'POST','/api/v1/aficionados-equipos','negocio'),(140,'GET','/api/v1/aficionados-equipos/{id}','negocio'),(141,'DELETE','/api/v1/aficionados-equipos/{id}/{id}','negocio'),(142,'POST','/api/v1/aficionados','negocio'),(143,'GET','/api/v1/aficionados','negocio'),(144,'GET','/api/v1/aficionados/usuario/{id}','negocio'),(145,'GET','/api/v1/aficionados/{id}','negocio'),(146,'PATCH','/api/v1/aficionados/{id}','negocio'),(147,'DELETE','/api/v1/aficionados/{id}','negocio'),(148,'POST','/api/v1/partidos/{id}/anotaciones','negocio'),(149,'GET','/api/v1/partidos/{id}/anotaciones','negocio'),(150,'POST','/api/v1/anotaciones','negocio'),(151,'GET','/api/v1/anotaciones/partido/{id}','negocio'),(152,'DELETE','/api/v1/anotaciones/{id}','negocio'),(153,'POST','/api/v1/apuestas','negocio'),(154,'GET','/api/v1/apuestas','negocio'),(155,'GET','/api/v1/aficionados/{id}/apuestas','negocio'),(156,'GET','/api/v1/partidos/{id}/apuestas','negocio'),(157,'GET','/api/v1/apuestas/partido/{id}/cuota','negocio'),(158,'PATCH','/api/v1/apuestas/{id}/cancelar','negocio'),(159,'POST','/api/v1/boletos','negocio'),(160,'GET','/api/v1/partidos/{id}/boletos','negocio'),(161,'GET','/api/v1/boletos/partido/{id}','negocio'),(162,'GET','/api/v1/aficionados/{id}/boletos','negocio'),(163,'PATCH','/api/v1/boletos/{id}/estado','negocio'),(164,'POST','/api/v1/deportes','negocio'),(165,'GET','/api/v1/deportes','negocio'),(166,'GET','/api/v1/deportes/{id}','negocio'),(167,'GET','/api/v1/deportes/{id}/subdeportes','negocio'),(168,'PUT','/api/v1/deportes/{id}','negocio'),(169,'PATCH','/api/v1/deportes/{id}/estado','negocio'),(170,'DELETE','/api/v1/deportes/{id}','negocio'),(171,'POST','/api/v1/equipos/{id}/deportes/{id}','negocio'),(172,'DELETE','/api/v1/equipos/{id}/deportes/{id}','negocio'),(173,'GET','/api/v1/equipos/{id}/deportes','negocio'),(174,'GET','/api/v1/deportes/{id}/equipos','negocio'),(175,'POST','/api/v1/equipos/{id}/jugadores','negocio'),(176,'PUT','/api/v1/equipos/{id}/jugadores/{id}','negocio'),(177,'DELETE','/api/v1/equipos/{id}/jugadores/{id}','negocio'),(178,'GET','/api/v1/equipos/{id}/jugadores','negocio'),(179,'GET','/api/v1/jugadores/{id}/equipos','negocio'),(180,'POST','/api/v1/equipos','negocio'),(181,'GET','/api/v1/equipos','negocio'),(182,'GET','/api/v1/equipos/{id}','negocio'),(183,'PUT','/api/v1/equipos/{id}','negocio'),(184,'PATCH','/api/v1/equipos/{id}/estado','negocio'),(185,'DELETE','/api/v1/equipos/{id}','negocio'),(186,'POST','/api/v1/torneos/{id}/escenarios/{id}','negocio'),(187,'DELETE','/api/v1/torneos/{id}/escenarios/{id}','negocio'),(188,'GET','/api/v1/torneos/{id}/escenarios','negocio'),(189,'GET','/api/v1/escenarios/{id}/torneos','negocio'),(190,'POST','/api/v1/escenarios','negocio'),(191,'GET','/api/v1/escenarios','negocio'),(192,'GET','/api/v1/escenarios/{id}','negocio'),(193,'GET','/api/v1/escenarios/{id}/subescenarios','negocio'),(194,'POST','/api/v1/escenarios/{id}/subescenarios','negocio'),(195,'PUT','/api/v1/escenarios/{id}','negocio'),(196,'PATCH','/api/v1/escenarios/{id}/estado','negocio'),(197,'DELETE','/api/v1/escenarios/{id}','negocio'),(198,'POST','/api/v1/torneos/{id}/fase-final','negocio'),(199,'GET','/api/v1/torneos/{id}/fase-final','negocio'),(200,'PUT','/api/v1/torneos/{id}/fase-final','negocio'),(201,'DELETE','/api/v1/torneos/{id}/fase-final','negocio'),(202,'POST','/api/v1/torneos/{id}/fases','negocio'),(203,'GET','/api/v1/torneos/{id}/fases','negocio'),(204,'GET','/api/v1/fases/{id}','negocio'),(205,'PUT','/api/v1/fases/{id}','negocio'),(206,'DELETE','/api/v1/fases/{id}','negocio'),(207,'POST','/api/v1/fases/{id}/grupos','negocio'),(208,'GET','/api/v1/fases/{id}/grupos','negocio'),(209,'GET','/api/v1/grupos/{id}','negocio'),(210,'PUT','/api/v1/grupos/{id}','negocio'),(211,'DELETE','/api/v1/grupos/{id}','negocio'),(212,'GET','/api/v1/grupos/{id}/equipos','negocio'),(213,'POST','/api/v1/grupos/{id}/equipos','negocio'),(214,'DELETE','/api/v1/grupos/{id}/equipos/{id}','negocio'),(215,'POST','/api/v1/jugadores/{id}/habilidades/{id}','negocio'),(216,'DELETE','/api/v1/jugadores/{id}/habilidades/{id}','negocio'),(217,'GET','/api/v1/jugadores/{id}/habilidades','negocio'),(218,'GET','/api/v1/habilidades/{id}/jugadores','negocio'),(219,'POST','/api/v1/habilidades-jugador','negocio'),(220,'GET','/api/v1/habilidades-jugador/{id}','negocio'),(221,'DELETE','/api/v1/habilidades-jugador/{id}/{id}','negocio'),(222,'POST','/api/v1/habilidades','negocio'),(223,'GET','/api/v1/habilidades','negocio'),(224,'GET','/api/v1/habilidades/{id}','negocio'),(225,'PUT','/api/v1/habilidades/{id}','negocio'),(226,'DELETE','/api/v1/habilidades/{id}','negocio'),(227,'POST','/api/v1/torneos/{id}/inscripciones','negocio'),(228,'DELETE','/api/v1/torneos/{id}/inscripciones/{id}','negocio'),(229,'GET','/api/v1/torneos/{id}/inscripciones','negocio'),(230,'GET','/api/v1/torneos/{id}/equipos','negocio'),(231,'GET','/api/v1/equipos/{id}/torneos','negocio'),(232,'POST','/api/v1/jugadores','negocio'),(233,'GET','/api/v1/jugadores','negocio'),(234,'GET','/api/v1/jugadores/{id}','negocio'),(235,'GET','/api/v1/jugadores/{id}/perfil','negocio'),(236,'PUT','/api/v1/jugadores/{id}','negocio'),(237,'PATCH','/api/v1/jugadores/{id}/estado','negocio'),(238,'DELETE','/api/v1/jugadores/{id}','negocio'),(239,'POST','/api/v1/localidades','negocio'),(240,'GET','/api/v1/escenarios/{id}/localidades','negocio'),(241,'GET','/api/v1/localidades/escenario/{id}','negocio'),(242,'GET','/api/v1/localidades/{id}','negocio'),(243,'DELETE','/api/v1/localidades/{id}','negocio'),(244,'POST','/api/v1/aficionados/{id}/metodos-pago','negocio'),(245,'GET','/api/v1/aficionados/{id}/metodos-pago','negocio'),(246,'DELETE','/api/v1/aficionados/{id}/metodos-pago/{id}','negocio'),(247,'POST','/api/v1/metodos-pago-aficionado','negocio'),(248,'GET','/api/v1/metodos-pago-aficionado/{id}','negocio'),(249,'DELETE','/api/v1/metodos-pago-aficionado/{id}','negocio'),(250,'POST','/api/v1/metodos-pago','negocio'),(251,'GET','/api/v1/metodos-pago','negocio'),(252,'GET','/api/v1/metodos-pago/{id}','negocio'),(253,'PUT','/api/v1/metodos-pago/{id}','negocio'),(254,'DELETE','/api/v1/metodos-pago/{id}','negocio'),(255,'POST','/api/v1/partidos','negocio'),(256,'GET','/api/v1/partidos/disponibles-apuesta','negocio'),(257,'GET','/api/v1/partidos','negocio'),(258,'GET','/api/v1/partidos/{id}','negocio'),(259,'PATCH','/api/v1/partidos/{id}/estado','negocio'),(260,'POST','/api/v1/partidos/{id}/finalizar','negocio'),(261,'POST','/api/v1/partidos/{id}/resultado','negocio'),(262,'POST','/api/v1/partidos/{id}/posiciones','negocio'),(263,'GET','/api/v1/partidos/{id}/posiciones/ultimas','negocio'),(264,'GET','/api/v1/partidos/{id}/posiciones','negocio'),(265,'POST','/api/v1/pelotas','negocio'),(266,'GET','/api/v1/pelotas','negocio'),(267,'GET','/api/v1/pelotas/{id}','negocio'),(268,'PATCH','/api/v1/pelotas/{id}','negocio'),(269,'DELETE','/api/v1/pelotas/{id}','negocio'),(270,'POST','/api/v1/posiciones-espaciales','negocio'),(271,'GET','/api/v1/posiciones-espaciales','negocio'),(272,'GET','/api/v1/posiciones-espaciales/{id}','negocio'),(273,'DELETE','/api/v1/posiciones-espaciales/{id}','negocio'),(274,'GET','/api/v1/torneos/{id}/desarrollo','negocio'),(275,'GET','/api/v1/torneos-desarrollo/{id}/desarrollo','negocio'),(276,'GET','/api/v1/torneos/{id}/tabla-posiciones','negocio'),(277,'GET','/api/v1/torneos-desarrollo/{id}/tabla-posiciones','negocio'),(278,'POST','/api/v1/torneos','negocio'),(279,'GET','/api/v1/torneos','negocio'),(280,'GET','/api/v1/torneos/{id}','negocio'),(281,'GET','/api/v1/torneos/{id}/estructura','negocio'),(282,'PUT','/api/v1/torneos/{id}','negocio'),(283,'PATCH','/api/v1/torneos/{id}/estado','negocio'),(284,'DELETE','/api/v1/torneos/{id}','negocio'),(285,'POST','/api/v1/stubs/aficionados/{id}/equipos/{id}','negocio'),(286,'DELETE','/api/v1/stubs/aficionados/{id}/equipos/{id}','negocio'),(287,'GET','/api/v1/stubs/aficionados/{id}/equipos','negocio'),(288,'POST','/api/v1/stubs/aficionados-equipos','negocio'),(289,'GET','/api/v1/stubs/aficionados-equipos/{id}','negocio'),(290,'DELETE','/api/v1/stubs/aficionados-equipos/{id}/{id}','negocio'),(291,'POST','/api/v1/stubs/aficionados','negocio'),(292,'GET','/api/v1/stubs/aficionados','negocio'),(293,'GET','/api/v1/stubs/aficionados/usuario/{id}','negocio'),(294,'GET','/api/v1/stubs/aficionados/{id}','negocio'),(295,'PATCH','/api/v1/stubs/aficionados/{id}','negocio'),(296,'DELETE','/api/v1/stubs/aficionados/{id}','negocio'),(297,'POST','/api/v1/stubs/partidos/{id}/anotaciones','negocio'),(298,'GET','/api/v1/stubs/partidos/{id}/anotaciones','negocio'),(299,'POST','/api/v1/stubs/anotaciones','negocio'),(300,'GET','/api/v1/stubs/anotaciones/partido/{id}','negocio'),(301,'DELETE','/api/v1/stubs/anotaciones/{id}','negocio'),(302,'POST','/api/v1/stubs/apuestas','negocio'),(303,'GET','/api/v1/stubs/apuestas','negocio'),(304,'GET','/api/v1/stubs/aficionados/{id}/apuestas','negocio'),(305,'GET','/api/v1/stubs/partidos/{id}/apuestas','negocio'),(306,'GET','/api/v1/stubs/apuestas/partido/{id}/cuota','negocio'),(307,'PATCH','/api/v1/stubs/apuestas/{id}/cancelar','negocio'),(308,'POST','/api/v1/stubs/boletos','negocio'),(309,'GET','/api/v1/stubs/partidos/{id}/boletos','negocio'),(310,'GET','/api/v1/stubs/boletos/partido/{id}','negocio'),(311,'GET','/api/v1/stubs/aficionados/{id}/boletos','negocio'),(312,'PATCH','/api/v1/stubs/boletos/{id}/estado','negocio'),(313,'POST','/api/v1/stubs/deportes','negocio'),(314,'GET','/api/v1/stubs/deportes','negocio'),(315,'GET','/api/v1/stubs/deportes/{id}','negocio'),(316,'GET','/api/v1/stubs/deportes/{id}/subdeportes','negocio'),(317,'PUT','/api/v1/stubs/deportes/{id}','negocio'),(318,'PATCH','/api/v1/stubs/deportes/{id}/estado','negocio'),(319,'DELETE','/api/v1/stubs/deportes/{id}','negocio'),(320,'POST','/api/v1/stubs/equipos/{id}/deportes/{id}','negocio'),(321,'DELETE','/api/v1/stubs/equipos/{id}/deportes/{id}','negocio'),(322,'GET','/api/v1/stubs/equipos/{id}/deportes','negocio'),(323,'GET','/api/v1/stubs/deportes/{id}/equipos','negocio'),(324,'POST','/api/v1/stubs/equipos/{id}/jugadores','negocio'),(325,'PUT','/api/v1/stubs/equipos/{id}/jugadores/{id}','negocio'),(326,'DELETE','/api/v1/stubs/equipos/{id}/jugadores/{id}','negocio'),(327,'GET','/api/v1/stubs/equipos/{id}/jugadores','negocio'),(328,'GET','/api/v1/stubs/jugadores/{id}/equipos','negocio'),(329,'POST','/api/v1/stubs/equipos','negocio'),(330,'GET','/api/v1/stubs/equipos','negocio'),(331,'GET','/api/v1/stubs/equipos/{id}','negocio'),(332,'PUT','/api/v1/stubs/equipos/{id}','negocio'),(333,'PATCH','/api/v1/stubs/equipos/{id}/estado','negocio'),(334,'DELETE','/api/v1/stubs/equipos/{id}','negocio'),(335,'POST','/api/v1/stubs/torneos/{id}/escenarios/{id}','negocio'),(336,'DELETE','/api/v1/stubs/torneos/{id}/escenarios/{id}','negocio'),(337,'GET','/api/v1/stubs/torneos/{id}/escenarios','negocio'),(338,'GET','/api/v1/stubs/escenarios/{id}/torneos','negocio'),(339,'POST','/api/v1/stubs/escenarios','negocio'),(340,'GET','/api/v1/stubs/escenarios','negocio'),(341,'GET','/api/v1/stubs/escenarios/{id}','negocio'),(342,'GET','/api/v1/stubs/escenarios/{id}/subescenarios','negocio'),(343,'POST','/api/v1/stubs/escenarios/{id}/subescenarios','negocio'),(344,'PUT','/api/v1/stubs/escenarios/{id}','negocio'),(345,'PATCH','/api/v1/stubs/escenarios/{id}/estado','negocio'),(346,'DELETE','/api/v1/stubs/escenarios/{id}','negocio'),(347,'POST','/api/v1/stubs/torneos/{id}/fase-final','negocio'),(348,'GET','/api/v1/stubs/torneos/{id}/fase-final','negocio'),(349,'PUT','/api/v1/stubs/torneos/{id}/fase-final','negocio'),(350,'DELETE','/api/v1/stubs/torneos/{id}/fase-final','negocio'),(351,'POST','/api/v1/stubs/torneos/{id}/fases','negocio'),(352,'GET','/api/v1/stubs/torneos/{id}/fases','negocio'),(353,'GET','/api/v1/stubs/fases/{id}','negocio'),(354,'PUT','/api/v1/stubs/fases/{id}','negocio'),(355,'DELETE','/api/v1/stubs/fases/{id}','negocio'),(356,'POST','/api/v1/stubs/fases/{id}/grupos','negocio'),(357,'GET','/api/v1/stubs/fases/{id}/grupos','negocio'),(358,'GET','/api/v1/stubs/grupos/{id}','negocio'),(359,'PUT','/api/v1/stubs/grupos/{id}','negocio'),(360,'DELETE','/api/v1/stubs/grupos/{id}','negocio'),(361,'GET','/api/v1/stubs/grupos/{id}/equipos','negocio'),(362,'POST','/api/v1/stubs/grupos/{id}/equipos','negocio'),(363,'DELETE','/api/v1/stubs/grupos/{id}/equipos/{id}','negocio'),(364,'POST','/api/v1/stubs/jugadores/{id}/habilidades/{id}','negocio'),(365,'DELETE','/api/v1/stubs/jugadores/{id}/habilidades/{id}','negocio'),(366,'GET','/api/v1/stubs/jugadores/{id}/habilidades','negocio'),(367,'GET','/api/v1/stubs/habilidades/{id}/jugadores','negocio'),(368,'POST','/api/v1/stubs/habilidades-jugador','negocio'),(369,'GET','/api/v1/stubs/habilidades-jugador/{id}','negocio'),(370,'DELETE','/api/v1/stubs/habilidades-jugador/{id}/{id}','negocio'),(371,'POST','/api/v1/stubs/habilidades','negocio'),(372,'GET','/api/v1/stubs/habilidades','negocio'),(373,'GET','/api/v1/stubs/habilidades/{id}','negocio'),(374,'PUT','/api/v1/stubs/habilidades/{id}','negocio'),(375,'DELETE','/api/v1/stubs/habilidades/{id}','negocio'),(376,'POST','/api/v1/stubs/torneos/{id}/inscripciones','negocio'),(377,'DELETE','/api/v1/stubs/torneos/{id}/inscripciones/{id}','negocio'),(378,'GET','/api/v1/stubs/torneos/{id}/inscripciones','negocio'),(379,'GET','/api/v1/stubs/torneos/{id}/equipos','negocio'),(380,'GET','/api/v1/stubs/equipos/{id}/torneos','negocio'),(381,'POST','/api/v1/stubs/jugadores','negocio'),(382,'GET','/api/v1/stubs/jugadores','negocio'),(383,'GET','/api/v1/stubs/jugadores/{id}','negocio'),(384,'GET','/api/v1/stubs/jugadores/{id}/perfil','negocio'),(385,'PUT','/api/v1/stubs/jugadores/{id}','negocio'),(386,'PATCH','/api/v1/stubs/jugadores/{id}/estado','negocio'),(387,'DELETE','/api/v1/stubs/jugadores/{id}','negocio'),(388,'POST','/api/v1/stubs/localidades','negocio'),(389,'GET','/api/v1/stubs/escenarios/{id}/localidades','negocio'),(390,'GET','/api/v1/stubs/localidades/escenario/{id}','negocio'),(391,'GET','/api/v1/stubs/localidades/{id}','negocio'),(392,'DELETE','/api/v1/stubs/localidades/{id}','negocio'),(393,'POST','/api/v1/stubs/aficionados/{id}/metodos-pago','negocio'),(394,'GET','/api/v1/stubs/aficionados/{id}/metodos-pago','negocio'),(395,'DELETE','/api/v1/stubs/aficionados/{id}/metodos-pago/{id}','negocio'),(396,'POST','/api/v1/stubs/metodos-pago-aficionado','negocio'),(397,'GET','/api/v1/stubs/metodos-pago-aficionado/{id}','negocio'),(398,'DELETE','/api/v1/stubs/metodos-pago-aficionado/{id}','negocio'),(399,'POST','/api/v1/stubs/metodos-pago','negocio'),(400,'GET','/api/v1/stubs/metodos-pago','negocio'),(401,'GET','/api/v1/stubs/metodos-pago/{id}','negocio'),(402,'PUT','/api/v1/stubs/metodos-pago/{id}','negocio'),(403,'DELETE','/api/v1/stubs/metodos-pago/{id}','negocio'),(404,'POST','/api/v1/stubs/partidos','negocio'),(405,'GET','/api/v1/stubs/partidos/disponibles-apuesta','negocio'),(406,'GET','/api/v1/stubs/partidos','negocio'),(407,'GET','/api/v1/stubs/partidos/{id}','negocio'),(408,'PATCH','/api/v1/stubs/partidos/{id}/estado','negocio'),(409,'POST','/api/v1/stubs/partidos/{id}/finalizar','negocio'),(410,'POST','/api/v1/stubs/partidos/{id}/resultado','negocio'),(411,'POST','/api/v1/stubs/partidos/{id}/posiciones','negocio'),(412,'GET','/api/v1/stubs/partidos/{id}/posiciones/ultimas','negocio'),(413,'GET','/api/v1/stubs/partidos/{id}/posiciones','negocio'),(414,'POST','/api/v1/stubs/pelotas','negocio'),(415,'GET','/api/v1/stubs/pelotas','negocio'),(416,'GET','/api/v1/stubs/pelotas/{id}','negocio'),(417,'PATCH','/api/v1/stubs/pelotas/{id}','negocio'),(418,'DELETE','/api/v1/stubs/pelotas/{id}','negocio'),(419,'POST','/api/v1/stubs/posiciones-espaciales','negocio'),(420,'GET','/api/v1/stubs/posiciones-espaciales','negocio'),(421,'GET','/api/v1/stubs/posiciones-espaciales/{id}','negocio'),(422,'DELETE','/api/v1/stubs/posiciones-espaciales/{id}','negocio'),(423,'GET','/api/v1/stubs/torneos/{id}/desarrollo','negocio'),(424,'GET','/api/v1/stubs/torneos-desarrollo/{id}/desarrollo','negocio'),(425,'GET','/api/v1/stubs/torneos/{id}/tabla-posiciones','negocio'),(426,'GET','/api/v1/stubs/torneos-desarrollo/{id}/tabla-posiciones','negocio'),(427,'POST','/api/v1/stubs/torneos','negocio'),(428,'GET','/api/v1/stubs/torneos','negocio'),(429,'GET','/api/v1/stubs/torneos/{id}','negocio'),(430,'GET','/api/v1/stubs/torneos/{id}/estructura','negocio'),(431,'PUT','/api/v1/stubs/torneos/{id}','negocio'),(432,'PATCH','/api/v1/stubs/torneos/{id}/estado','negocio'),(433,'DELETE','/api/v1/stubs/torneos/{id}','negocio'),(434,'GET','/api/v1/fases/{id}/partidos','negocio'),(435,'PUT','/api/v1/partidos/{id}/resultado','negocio'),(436,'GET','/api/v1/apuestas/mis-apuestas','negocio'),(437,'POST','/api/v1/apuestas/{id}/cancelar','negocio'),(438,'PUT','/api/v1/aficionados/{id}/metodos-pago/{id}','negocio'),(439,'PUT','/api/v1/stubs/aficionados/{id}/metodos-pago/{id}','negocio'),(440,'POST','/api/v1/stubs/seed','negocio'),(441,'GET','/api/v1/stubs/health','negocio');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `profiles`
--

DROP TABLE IF EXISTS `profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `profiles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `birth_date` datetime(6) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK4ixsj6aqve5pxrbw2u0oyk8bb` (`user_id`),
  CONSTRAINT `FK410q61iev7klncmpqfuo85ivh` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profiles`
--

LOCK TABLES `profiles` WRITE;
/*!40000 ALTER TABLE `profiles` DISABLE KEYS */;
INSERT INTO `profiles` VALUES (1,'2026-11-03 14:16:00.000000','1111',5);
/*!40000 ALTER TABLE `profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_permissions`
--

DROP TABLE IF EXISTS `role_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `permission_id` bigint NOT NULL,
  `role_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_role_permission` (`role_id`,`permission_id`),
  KEY `FKegdk29eiy7mdtefy5c7eirr6e` (`permission_id`),
  CONSTRAINT `FKegdk29eiy7mdtefy5c7eirr6e` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`),
  CONSTRAINT `FKn5fotdgk8d1xvo8nav9uv3muc` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=539 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_permissions`
--

LOCK TABLES `role_permissions` WRITE;
/*!40000 ALTER TABLE `role_permissions` DISABLE KEYS */;
INSERT INTO `role_permissions` VALUES (81,80,1),(82,81,1),(83,82,1),(84,83,1),(85,84,1),(86,85,1),(87,86,1),(88,87,1),(89,88,1),(90,89,1),(91,90,1),(92,91,1),(93,92,1),(94,93,1),(95,94,1),(96,95,1),(97,96,1),(98,97,1),(99,98,1),(100,99,1),(101,100,1),(102,101,1),(103,102,1),(104,103,1),(105,104,1),(106,105,1),(107,106,1),(108,107,1),(109,108,1),(110,109,1),(111,110,1),(112,111,1),(113,112,1),(114,113,1),(115,114,1),(116,115,1),(117,116,1),(118,117,1),(119,118,1),(120,119,1),(121,120,1),(122,121,1),(123,122,1),(124,123,1),(125,124,1),(126,125,1),(127,126,1),(128,127,1),(129,128,1),(130,129,1),(131,130,1),(132,131,1),(133,132,1),(134,133,1),(135,134,1),(136,135,1),(137,136,1),(139,137,1),(141,138,1),(143,139,1),(145,140,1),(147,141,1),(149,142,1),(151,143,1),(152,144,1),(154,145,1),(156,146,1),(158,147,1),(159,148,1),(160,149,1),(162,150,1),(163,151,1),(165,152,1),(166,153,1),(168,154,1),(169,155,1),(171,156,1),(172,157,1),(174,158,1),(176,159,1),(178,160,1),(179,161,1),(180,162,1),(182,163,1),(183,164,1),(184,165,1),(186,166,1),(188,167,1),(190,168,1),(191,169,1),(192,170,1),(193,171,1),(194,172,1),(195,173,1),(197,174,1),(199,175,1),(200,176,1),(201,177,1),(202,178,1),(204,179,1),(206,180,1),(207,181,1),(209,182,1),(211,183,1),(212,184,1),(213,185,1),(214,186,1),(215,187,1),(216,188,1),(218,189,1),(220,190,1),(221,191,1),(223,192,1),(225,193,1),(227,194,1),(228,195,1),(229,196,1),(230,197,1),(231,198,1),(232,199,1),(234,200,1),(235,201,1),(236,202,1),(237,203,1),(239,204,1),(241,205,1),(242,206,1),(243,207,1),(244,208,1),(246,209,1),(248,210,1),(249,211,1),(250,212,1),(252,213,1),(253,214,1),(254,215,1),(255,216,1),(256,217,1),(258,218,1),(260,219,1),(261,220,1),(263,221,1),(264,222,1),(265,223,1),(267,224,1),(269,225,1),(270,226,1),(271,227,1),(272,228,1),(273,229,1),(275,230,1),(277,231,1),(279,232,1),(280,233,1),(282,234,1),(284,235,1),(286,236,1),(287,237,1),(288,238,1),(289,239,1),(290,240,1),(292,241,1),(294,242,1),(296,243,1),(297,244,1),(299,245,1),(301,246,1),(303,247,1),(305,248,1),(307,249,1),(309,250,1),(310,251,1),(312,252,1),(314,253,1),(315,254,1),(316,255,1),(317,256,1),(319,257,1),(321,258,1),(323,259,1),(324,260,1),(325,261,1),(326,262,1),(327,263,1),(329,264,1),(331,265,1),(332,266,1),(334,267,1),(336,268,1),(337,269,1),(338,270,1),(339,271,1),(341,272,1),(343,273,1),(344,274,1),(346,275,1),(348,276,1),(350,277,1),(352,278,1),(353,279,1),(355,280,1),(357,281,1),(359,282,1),(360,283,1),(361,284,1),(362,285,1),(363,286,1),(364,287,1),(365,288,1),(366,289,1),(367,290,1),(368,291,1),(369,292,1),(370,293,1),(371,294,1),(372,295,1),(373,296,1),(374,297,1),(375,298,1),(376,299,1),(377,300,1),(378,301,1),(379,302,1),(380,303,1),(381,304,1),(382,305,1),(383,306,1),(384,307,1),(385,308,1),(386,309,1),(387,310,1),(388,311,1),(389,312,1),(390,313,1),(391,314,1),(392,315,1),(393,316,1),(394,317,1),(395,318,1),(396,319,1),(397,320,1),(398,321,1),(399,322,1),(400,323,1),(401,324,1),(402,325,1),(403,326,1),(404,327,1),(405,328,1),(406,329,1),(407,330,1),(408,331,1),(409,332,1),(410,333,1),(411,334,1),(412,335,1),(413,336,1),(414,337,1),(415,338,1),(416,339,1),(417,340,1),(418,341,1),(419,342,1),(420,343,1),(421,344,1),(422,345,1),(423,346,1),(424,347,1),(425,348,1),(426,349,1),(427,350,1),(428,351,1),(429,352,1),(430,353,1),(431,354,1),(432,355,1),(433,356,1),(434,357,1),(435,358,1),(436,359,1),(437,360,1),(438,361,1),(439,362,1),(440,363,1),(441,364,1),(442,365,1),(443,366,1),(444,367,1),(445,368,1),(446,369,1),(447,370,1),(448,371,1),(449,372,1),(450,373,1),(451,374,1),(452,375,1),(453,376,1),(454,377,1),(455,378,1),(456,379,1),(457,380,1),(458,381,1),(459,382,1),(460,383,1),(461,384,1),(462,385,1),(463,386,1),(464,387,1),(465,388,1),(466,389,1),(467,390,1),(468,391,1),(469,392,1),(470,393,1),(471,394,1),(472,395,1),(473,396,1),(474,397,1),(475,398,1),(476,399,1),(477,400,1),(478,401,1),(479,402,1),(480,403,1),(481,404,1),(482,405,1),(483,406,1),(484,407,1),(485,408,1),(486,409,1),(487,410,1),(488,411,1),(489,412,1),(490,413,1),(491,414,1),(492,415,1),(493,416,1),(494,417,1),(495,418,1),(496,419,1),(497,420,1),(498,421,1),(499,422,1),(500,423,1),(501,424,1),(502,425,1),(503,426,1),(504,427,1),(505,428,1),(506,429,1),(507,430,1),(508,431,1),(509,432,1),(510,433,1),(511,434,1),(513,435,1),(514,436,1),(516,437,1),(518,438,1),(520,439,1),(528,440,1),(529,441,1),(522,87,6),(526,88,6),(527,89,6),(524,107,6),(525,108,6),(521,109,6),(523,110,6),(138,136,6),(140,137,6),(142,138,6),(144,139,6),(146,140,6),(148,141,6),(150,142,6),(153,144,6),(155,145,6),(157,146,6),(161,149,6),(164,151,6),(167,153,6),(170,155,6),(173,157,6),(175,158,6),(177,159,6),(181,162,6),(185,165,6),(187,166,6),(189,167,6),(196,173,6),(198,174,6),(203,178,6),(205,179,6),(208,181,6),(210,182,6),(217,188,6),(219,189,6),(222,191,6),(224,192,6),(226,193,6),(233,199,6),(238,203,6),(240,204,6),(245,208,6),(247,209,6),(251,212,6),(257,217,6),(259,218,6),(262,220,6),(266,223,6),(268,224,6),(274,229,6),(276,230,6),(278,231,6),(281,233,6),(283,234,6),(285,235,6),(291,240,6),(293,241,6),(295,242,6),(298,244,6),(300,245,6),(302,246,6),(304,247,6),(306,248,6),(308,249,6),(311,251,6),(313,252,6),(318,256,6),(320,257,6),(322,258,6),(328,263,6),(330,264,6),(333,266,6),(335,267,6),(340,271,6),(342,272,6),(345,274,6),(347,275,6),(349,276,6),(351,277,6),(354,279,6),(356,280,6),(358,281,6),(534,330,6),(533,340,6),(532,353,6),(537,372,6),(535,382,6),(538,400,6),(536,415,6),(531,428,6),(512,434,6),(515,436,6),(517,437,6),(519,438,6),(530,441,6);
/*!40000 ALTER TABLE `role_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` varchar(255) NOT NULL,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKofx66keruapi6vyqpv6f2or37` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Administrador','ADMIN'),(2,'Consulta de usuarios','CONSULTOR'),(3,'Administrator role with full cucas access','Monstruo come cucas'),(4,'Una belleaz','Sustentacion'),(5,'Usuario invitado registrado en la plataforma','GUEST'),(6,'Aficionado: consulta y gestion de sus propios datos','AFICIONADO');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `expiration` datetime(6) NOT NULL,
  `token` varchar(500) NOT NULL,
  `user_id` bigint NOT NULL,
  `code2fa` varchar(255) DEFAULT NULL,
  `code_2fa` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKnr21vuswfbmr91q57xdbnou5f` (`token`),
  KEY `FKruie73rneumyyd1bgo6qw8vjt` (`user_id`),
  CONSTRAINT `FKruie73rneumyyd1bgo6qw8vjt` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES (1,'2026-11-02 17:13:23.104145','eyJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJtcy1zZWN1cml0eSIsInN1YiI6IjEiLCJleHAiOjE3OTM2Mzk2MDMsImlhdCI6MTc5MzYzODcwMywianRpIjoiNWU0YjBhYzktNjcxMy00YzI5LTk2YjItODE3ZDI3OGI2MDRiIiwiZW1haWwiOiJhZG1pbkB1Yy5lZHUuY28ifQ.-ofRL50g1BMxp5NpZDMFWUCBaZgZwGaFFv8UYoAyUYw',1,'',NULL),(2,'2026-11-02 17:29:25.711373','eyJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJtcy1zZWN1cml0eSIsInN1YiI6IjEiLCJleHAiOjE3OTM2NDA1NjUsImlhdCI6MTc5MzYzOTY2NSwianRpIjoiMjA1YjAxNTYtNzJmMy00MTFjLThiMTEtODBmOGQyNGYxOWE5IiwiZW1haWwiOiJhZG1pbkB1Yy5lZHUuY28ifQ.womXm3YHkksfG96IAraAA9yCTdMi9myFWSxX4se_jd0',1,'',NULL),(3,'2026-11-02 18:05:49.186860','eyJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJtcy1zZWN1cml0eSIsInN1YiI6IjEiLCJleHAiOjE3OTM2NDI3NDksImlhdCI6MTc5MzY0MTg0OSwianRpIjoiY2RhOTRmMDAtNmQ5NS00ZjQ1LWI0MmYtYmVkNzBlNzAxNTY2IiwiZW1haWwiOiJhZG1pbkB1Yy5lZHUuY28ifQ.cLliEg55x_NYCRDtR3g4b-hYP8WOYDb1fj30W5xS1JE',1,'',NULL),(5,'2026-11-02 18:26:30.492606','eyJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJtcy1zZWN1cml0eSIsInN1YiI6IjEiLCJleHAiOjE3OTM2NDM5OTAsImlhdCI6MTc5MzY0MzA5MCwianRpIjoiZTgwODI2MjctMjM4NC00MzI1LWFjMDQtZWU0MWM2MTAwNjU2IiwiZW1haWwiOiJhZG1pbkB1Yy5lZHUuY28ifQ.acmDN_r9leOf2GxVAHyuETUqAh2-bAynWdW7rdu-NuI',1,'',NULL),(19,'2026-11-02 21:58:01.729007','eyJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJtcy1zZWN1cml0eSIsInN1YiI6IjEiLCJleHAiOjE3OTM2NTY2ODEsImlhdCI6MTc5MzY1NTc4MSwianRpIjoiNjE1ZDVjNjAtZThiMy00ZjMxLWI3YjktMGE1Y2M2MjBkNDM2IiwiZW1haWwiOiJwaWFuaXRhcy4zOEBnbWFpbC5jb20ifQ.Z75yUy2WDBEYN9vlLUydPChdRxz-1nPaVavtP-2ffww',1,'',NULL),(29,'2026-11-20 21:41:11.144584','eyJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJtcy1zZWN1cml0eSIsInN1YiI6IjUiLCJleHAiOjE3OTUyMTA4NzEsImlhdCI6MTc5NTIwOTk3MSwianRpIjoiNzZjNWY2NGYtOTg2OC00NjdiLWExOGMtNDAyNDAyNTg1ZGI1IiwiZW1haWwiOiJhbGV4LmdyYW5hZGE1Mjk4NkB1Y2FsZGFzLmVkdS5jbyJ9.NLEHQ-WrrEUk4pfFWeE9re705stn2RpFAV67avPfNmI',5,'',NULL),(33,'2026-11-20 22:18:12.756279','eyJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJtcy1zZWN1cml0eSIsInN1YiI6IjEiLCJleHAiOjE3OTUyMTMwOTIsImlhdCI6MTc5NTIxMjE5MiwianRpIjoiNDAyMDBhMjQtNDBkNy00OTQ4LTkwOTMtOWQ0ODkxY2RkNjE1IiwiZW1haWwiOiJwaWFuaXRhcy4zOEBnbWFpbC5jb20ifQ.DB8pV43-13_CUlzuDWjavhpf94PBxKtkZcmAhnix2ho',1,'',NULL),(35,'2026-11-20 22:34:27.050086','eyJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJtcy1zZWN1cml0eSIsInN1YiI6IjEiLCJleHAiOjE3OTUyMTQwNjcsImlhdCI6MTc5NTIxMzE2NywianRpIjoiM2FjOGE1YjUtM2E4MS00MDI3LWI1NGYtNmI3ZTJhYjBlMWM3IiwiZW1haWwiOiJwaWFuaXRhcy4zOEBnbWFpbC5jb20ifQ.w2yrtohunWThx7X62MGWO597MNdVx6N-QDaXfMrUlY8',1,'',NULL),(37,'2026-11-20 23:07:25.746139','eyJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJtcy1zZWN1cml0eSIsInN1YiI6IjEiLCJleHAiOjE3OTUyMTYwNDUsImlhdCI6MTc5NTIxNTE0NSwianRpIjoiZTk0NjA0OWYtODJlNS00MzViLTkzODItNzE1MWU3MDY1NTg5IiwiZW1haWwiOiJwaWFuaXRhcy4zOEBnbWFpbC5jb20ifQ.vr8fFCbG1OznfI2XIA16ZBt4fEnusBBjB2O-t1CFJBo',1,'',NULL),(39,'2026-11-20 23:35:02.974306','eyJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJtcy1zZWN1cml0eSIsInN1YiI6IjEiLCJleHAiOjE3OTUyMTc3MDIsImlhdCI6MTc5NTIxNjgwMiwianRpIjoiNDg5NTk5MjctZTgwMi00MjdmLWEyZmEtZjBkYWQ1OTYxZDM4IiwiZW1haWwiOiJwaWFuaXRhcy4zOEBnbWFpbC5jb20ifQ.VF6_aQZmofdQEym0LVDCaVbU1LUdr0LkLdZVS7mX-Kc',1,'',NULL),(40,'2026-11-23 21:10:16.464512','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiR1VFU1QiLCJBRklDSU9OQURPIl0sImlzcyI6Im1zLXNlY3VyaXR5IiwiZXhwIjoxNzk1NDY4MjE2LCJpYXQiOjE3OTU0NjczMTYsImp0aSI6IjhhNjQ2NTFhLTBlNmYtNDQ5MC1iY2YwLTBlMjZjNDQzOGM5NiIsImVtYWlsIjoiYWxleC5ncmFuYWRhNTI5ODZAdWNhbGRhcy5lZHUuY28ifQ.KNd3UhrxuuerMy-07NHM-3pCtjseym1Qm2lubg1LE5U',5,NULL,NULL),(41,'2026-11-23 21:34:22.424379','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiR1VFU1QiLCJBRklDSU9OQURPIl0sImlzcyI6Im1zLXNlY3VyaXR5IiwiZXhwIjoxNzk1NDY5NjYyLCJpYXQiOjE3OTU0Njg3NjIsImp0aSI6IjkwNzQxYjc5LWUxZDMtNGNmYS05YzlhLTZiNDRiMjUyNTJhYyIsImVtYWlsIjoiYWxleC5ncmFuYWRhNTI5ODZAdWNhbGRhcy5lZHUuY28ifQ.0P5LjCtrcnS85lp3QwqQDuBHI7iK-Dxzor4icYzvgjk',5,NULL,NULL),(43,'2026-11-23 22:08:39.187271','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiR1VFU1QiLCJBRklDSU9OQURPIl0sImlzcyI6Im1zLXNlY3VyaXR5IiwiZXhwIjoxNzk1NDcxNzE5LCJpYXQiOjE3OTU0NzA4MTksImp0aSI6IjdkMDA3MDllLThlNzUtNDhlZC1iYzY4LThjN2E1OTA5NmJiZiIsImVtYWlsIjoiYWxleC5ncmFuYWRhNTI5ODZAdWNhbGRhcy5lZHUuY28ifQ.Y_v-Ton5p__eSmZCzQMc8cNXs-uGV-ARWZPvR6qJ87Y',5,NULL,NULL),(44,'2026-11-23 22:26:26.031353','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiR1VFU1QiLCJBRklDSU9OQURPIl0sImlzcyI6Im1zLXNlY3VyaXR5IiwiZXhwIjoxNzk1NDcyNzg2LCJpYXQiOjE3OTU0NzE4ODYsImp0aSI6IjU0MzU0YjllLTE5OWUtNGE2ZC1iNmE5LTgxNDdiZTgyZTIwYyIsImVtYWlsIjoiYWxleC5ncmFuYWRhNTI5ODZAdWNhbGRhcy5lZHUuY28ifQ.70P0XODzbcvooElC3WEbFuLk-Z2lTrgTxz5o15dO-sQ',5,NULL,NULL),(45,'2026-11-23 23:04:57.654595','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiR1VFU1QiLCJBRklDSU9OQURPIl0sImlzcyI6Im1zLXNlY3VyaXR5IiwiZXhwIjoxNzk1NDc1MDk3LCJpYXQiOjE3OTU0NzQxOTcsImp0aSI6IjYzN2E1NGVjLTZiMjctNGZiYS1hZTk3LTdjMjY4NDNlN2ViYyIsImVtYWlsIjoiYWxleC5ncmFuYWRhNTI5ODZAdWNhbGRhcy5lZHUuY28ifQ.oBWwgQill2jBJF11BfU7izfPQdmnSOHLFAwBt1SgeNk',5,NULL,NULL),(46,'2026-11-23 23:07:08.852979','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiR1VFU1QiLCJBRklDSU9OQURPIl0sImlzcyI6Im1zLXNlY3VyaXR5IiwiZXhwIjoxNzk1NDc1MjI4LCJpYXQiOjE3OTU0NzQzMjgsImp0aSI6IjhhMDBiZDllLTk5N2EtNGY4ZS1iZGFiLTY4M2E2NjBiMjJlNSIsImVtYWlsIjoiYWxleC5ncmFuYWRhNTI5ODZAdWNhbGRhcy5lZHUuY28ifQ.y9dGC0GzXpBdsf86c4L_WK0Dn2y-OQ5811pxGZi0cPU',5,NULL,NULL),(47,'2026-11-23 23:19:48.597025','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiR1VFU1QiLCJBRklDSU9OQURPIl0sImlzcyI6Im1zLXNlY3VyaXR5IiwiZXhwIjoxNzk1NDc1OTg4LCJpYXQiOjE3OTU0NzUwODgsImp0aSI6IjQxYmY1ZDlmLWU1ZWMtNDY1OS04ZGFmLWI0NDFiYjQ3YjMwMyIsImVtYWlsIjoiYWxleC5ncmFuYWRhNTI5ODZAdWNhbGRhcy5lZHUuY28ifQ.u9soaNwxv_g80hn5fZtN-n79cZ-GQoxQBriv_oRta3k',5,NULL,NULL),(48,'2026-11-24 15:10:42.697562','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiR1VFU1QiLCJBRklDSU9OQURPIl0sImlzcyI6Im1zLXNlY3VyaXR5IiwiZXhwIjoxNzk1NTMzMDQyLCJpYXQiOjE3OTU1MzIxNDIsImp0aSI6ImM3MzdjODQ3LTE1MTItNGQyOC1iMTAyLTMyYTk2OTVlYWFiMCIsImVtYWlsIjoiYWxleC5ncmFuYWRhNTI5ODZAdWNhbGRhcy5lZHUuY28ifQ.7QwD38jRdzTY0c_nraM57sj6C9MEoWvBIxce87X8qeM',5,NULL,NULL),(50,'2026-11-24 16:37:03.548267','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiQURNSU4iLCJHVUVTVCIsIkFGSUNJT05BRE8iXSwiaXNzIjoibXMtc2VjdXJpdHkiLCJleHAiOjE3OTU1MzgyMjMsImlhdCI6MTc5NTUzNzMyMywianRpIjoiZjFkMWMyZjgtNDQ0Ni00MDBjLTg1ZWEtOTU3YmY1NmUwODhhIiwiZW1haWwiOiJhbGV4LmdyYW5hZGE1Mjk4NkB1Y2FsZGFzLmVkdS5jbyJ9.sITof8Sg0KpQz3Lb7rV9guDoDs04s_lMIC9a9kHnB6c',5,NULL,NULL),(51,'2026-11-24 17:00:27.756318','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiQURNSU4iLCJHVUVTVCIsIkFGSUNJT05BRE8iXSwiaXNzIjoibXMtc2VjdXJpdHkiLCJleHAiOjE3OTU1Mzk2MjcsImlhdCI6MTc5NTUzODcyNywianRpIjoiZWQ3YzgxN2EtYTJiZi00ODIwLWIxNmQtZDU1MWE4MTRlOGEwIiwiZW1haWwiOiJhbGV4LmdyYW5hZGE1Mjk4NkB1Y2FsZGFzLmVkdS5jbyJ9.4xmOzNyS7Zo_hgjq3UYip2EgvR1fd3tb1LyYxN2_MiQ',5,NULL,NULL),(52,'2026-11-24 17:28:42.779558','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiQURNSU4iLCJHVUVTVCIsIkFGSUNJT05BRE8iXSwiaXNzIjoibXMtc2VjdXJpdHkiLCJleHAiOjE3OTU1NDEzMjIsImlhdCI6MTc5NTU0MDQyMiwianRpIjoiOGVhNmFmYmQtYTZjZC00YmE2LTgzNDgtMjI4Y2UwYzNmZDRiIiwiZW1haWwiOiJhbGV4LmdyYW5hZGE1Mjk4NkB1Y2FsZGFzLmVkdS5jbyJ9.mw_SqEx-oSVsRVHGwJAfRO8fKx_W82RUHaJnpSWcPDk',5,NULL,NULL),(53,'2026-11-26 14:33:51.683576','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiQURNSU4iLCJHVUVTVCIsIkFGSUNJT05BRE8iXSwiaXNzIjoibXMtc2VjdXJpdHkiLCJleHAiOjE3OTU3MDM2MzEsImlhdCI6MTc5NTcwMjczMSwianRpIjoiMTQ1MjdkMzMtY2Q4Yy00MDVhLTk5YTEtNzk4MmM1NmUxYWNlIiwiZW1haWwiOiJhbGV4LmdyYW5hZGE1Mjk4NkB1Y2FsZGFzLmVkdS5jbyJ9.1fGY9lpOF1Xonm4_1j7eCLOGUtqOeT7NbyME-UXdxB8',5,NULL,NULL),(55,'2026-11-26 15:17:42.318892','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiQURNSU4iLCJHVUVTVCIsIkFGSUNJT05BRE8iXSwiaXNzIjoibXMtc2VjdXJpdHkiLCJleHAiOjE3OTU3MDYyNjIsImlhdCI6MTc5NTcwNTM2MiwianRpIjoiODVjNDJiOGMtNWY4MS00NDZiLTg0ZmUtZmQ3N2IzM2ZmM2NiIiwiZW1haWwiOiJhbGV4LmdyYW5hZGE1Mjk4NkB1Y2FsZGFzLmVkdS5jbyJ9.i4yoPMv0F6dicZuRnU--UMRrfmZg0MCFsBdoqbnUi2E',5,NULL,NULL),(56,'2026-11-26 15:34:13.519755','eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiI1Iiwicm9sZXMiOlsiQURNSU4iLCJHVUVTVCIsIkFGSUNJT05BRE8iXSwiaXNzIjoibXMtc2VjdXJpdHkiLCJleHAiOjE3OTU3MDcyNTMsImlhdCI6MTc5NTcwNjM1MywianRpIjoiZDkxNGUwZmMtMmNkZC00NzliLWJlYjctYTZiNDk0NTc3MTNhIiwiZW1haWwiOiJhbGV4LmdyYW5hZGE1Mjk4NkB1Y2FsZGFzLmVkdS5jbyJ9.8OESKtIB3TbQU_adGl_qS-r3kBGwkr17yk60fZmj2_M',5,NULL,NULL);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_roles` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `role_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_role` (`user_id`,`role_id`),
  KEY `FKh8ciramu9cc9q3qcqiv4ue8a6` (`role_id`),
  CONSTRAINT `FKh8ciramu9cc9q3qcqiv4ue8a6` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `FKhfh9dx7w3ubf1co1vdev94g3f` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_roles`
--

LOCK TABLES `user_roles` WRITE;
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
INSERT INTO `user_roles` VALUES (1,1,1),(6,1,5),(4,5,5),(5,6,5),(2,1,8),(3,5,10);
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(150) NOT NULL,
  `name` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'pianitas.38@gmail.com','Administrador','$2a$12$l64HSRXIXETk3bg9oeMHlenNM.peexDodrhfn5yLFev3JUFaYugGq'),(4,'qweqasertyasdfg@gmail.com','Jairo Jaime JavaScript','$2a$12$ukM2iSZBPea7p5RIvHtnwOoR4TTp4bJcs93Z7ne2r/Ghra4kjjxIG'),(5,'alex.granada52986@ucaldas.edu.co','ALEX FERNANDO GRANADA OROZCO','$2a$12$zTAPaW0wg0tUEBgg1StKqOd.7Cz1tZzQQT3s87pklUjEuW6Ax39qW'),(8,'admin@uc.edu.co','Administrador','$2a$12$3rvQfNIK5zMXxBrMCIPRju.FguFbV0mV1MBaoBxzVDo9K1xn1yi1O'),(9,'Alex461538@github.local','Alex','$2a$12$DCwJUuZFuLh7cWBxs4nnYe84FhQDfhA3OQXu9vRoEuXP4ckaYdxLK'),(10,'dianita@gmail.com','Maria Diana','$2a$12$ypwRuqzEXapAuM.bn7m3AO2FEOm.lQWuZ1BDgFfh0I7rJIcsmwD4G');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-04 18:51:18
