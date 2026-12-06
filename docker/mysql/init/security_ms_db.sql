CREATE DATABASE IF NOT EXISTS security_ms_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE security_ms_db;

-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: security_ms_db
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
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `method` varchar(20) NOT NULL,
  `model` varchar(100) NOT NULL,
  `url` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_permission_url_method` (`url`,`method`),
  UNIQUE KEY `uk_permissions_url_method` (`url`,`method`)
) ENGINE=InnoDB AUTO_INCREMENT=387 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=483 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code2fa` varchar(255) DEFAULT NULL,
  `expiration` datetime(6) NOT NULL,
  `token` varchar(500) NOT NULL,
  `user_id` bigint NOT NULL,
  `code_2fa` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_sessions_user_id` (`user_id`),
  CONSTRAINT `FKruie73rneumyyd1bgo6qw8vjt` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-06 15:57:36

-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: security_ms_db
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
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Administrador','ADMIN'),(2,'Consulta de usuarios','CONSULTOR'),(4,'Aficionado: consulta y gestion de sus propios datos','AFICIONADO'),(5,'Usuario invitado registrado en la plataforma','GUEST');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'GET','Users','/api/users'),(2,'POST','Users','/api/users'),(3,'GET','Users','/api/users/{id}'),(4,'PUT','Users','/api/users/{id}'),(5,'DELETE','Users','/api/users/{id}'),(6,'GET','Roles','/api/roles'),(7,'POST','Roles','/api/roles'),(8,'GET','Roles','/api/roles/{id}'),(9,'PUT','Roles','/api/roles/{id}'),(10,'DELETE','Roles','/api/roles/{id}'),(11,'GET','Permissions','/api/permissions'),(12,'POST','Permissions','/api/permissions'),(13,'GET','Permissions','/api/permissions/{id}'),(14,'PUT','Permissions','/api/permissions/{id}'),(15,'DELETE','Permissions','/api/permissions/{id}'),(16,'GET','core','/api/users/'),(17,'POST','core','/api/users/'),(18,'POST','User Roles','/api/user-roles'),(19,'GET','core','/api/users/{id}/'),(20,'PUT','core','/api/users/{id}/'),(21,'DELETE','core','/api/users/{id}/'),(22,'GET','core','/api/roles/'),(23,'POST','core','/api/roles/'),(24,'GET','core','/api/roles/{id}/'),(25,'PUT','core','/api/roles/{id}/'),(26,'DELETE','core','/api/roles/{id}/'),(27,'GET','core','/api/permissions/'),(28,'POST','core','/api/permissions/'),(29,'GET','core','/api/permissions/{id}/'),(30,'PUT','core','/api/permissions/{id}/'),(31,'DELETE','core','/api/permissions/{id}/'),(32,'GET','User Roles','/api/user-roles'),(33,'GET','User Roles','/api/user-roles/roles/{id}'),(34,'DELETE','User Roles','/api/user-roles/{id}/{id}'),(35,'GET','User Roles','/api/user-roles/users/{id}'),(36,'GET','Users','/api/users/{id}/detail-with-roles'),(37,'GET','Profiles','/api/users/{id}/profile'),(38,'GET','Profiles','/api/profiles/{id}'),(39,'POST','Profiles','/api/profiles'),(40,'GET','Profiles','/api/profiles'),(41,'PUT','Profiles','/api/profiles/{id}'),(42,'DELETE','Profiles','/api/profiles/{id}'),(43,'POST','core','/api/user/{userId}/profile'),(44,'GET','core','/api/users/{userId}/profile'),(45,'PUT','core','/api/users/{userId}/profile'),(46,'DELETE','core','/api/users/{userId}/profile'),(47,'POST','Profiles','/api/users/{id}/profile'),(48,'PUT','Profiles','/api/users/{id}/profile'),(49,'DELETE','Profiles','/api/users/{id}/profile'),(50,'GET','core','/theaters'),(51,'POST','negocio','/api/v1/aficionados/{id}/equipos/{id}'),(52,'DELETE','negocio','/api/v1/aficionados/{id}/equipos/{id}'),(53,'GET','negocio','/api/v1/aficionados/{id}/equipos'),(54,'POST','negocio','/api/v1/aficionados-equipos'),(55,'GET','negocio','/api/v1/aficionados-equipos/{id}'),(56,'DELETE','negocio','/api/v1/aficionados-equipos/{id}/{id}'),(57,'POST','negocio','/api/v1/aficionados'),(58,'GET','negocio','/api/v1/aficionados'),(59,'GET','negocio','/api/v1/aficionados/usuario/{id}'),(60,'GET','negocio','/api/v1/aficionados/{id}'),(61,'PATCH','negocio','/api/v1/aficionados/{id}'),(62,'DELETE','negocio','/api/v1/aficionados/{id}'),(63,'POST','negocio','/api/v1/partidos/{id}/anotaciones'),(64,'GET','negocio','/api/v1/partidos/{id}/anotaciones'),(65,'POST','negocio','/api/v1/anotaciones'),(66,'GET','negocio','/api/v1/anotaciones/partido/{id}'),(67,'DELETE','negocio','/api/v1/anotaciones/{id}'),(68,'POST','negocio','/api/v1/apuestas'),(69,'GET','negocio','/api/v1/apuestas'),(70,'GET','negocio','/api/v1/aficionados/{id}/apuestas'),(71,'GET','negocio','/api/v1/partidos/{id}/apuestas'),(72,'GET','negocio','/api/v1/apuestas/partido/{id}/cuota'),(73,'PATCH','negocio','/api/v1/apuestas/{id}/cancelar'),(74,'POST','negocio','/api/v1/boletos'),(75,'GET','negocio','/api/v1/partidos/{id}/boletos'),(76,'GET','negocio','/api/v1/boletos/partido/{id}'),(77,'GET','negocio','/api/v1/aficionados/{id}/boletos'),(78,'PATCH','negocio','/api/v1/boletos/{id}/estado'),(79,'POST','negocio','/api/v1/deportes'),(80,'GET','negocio','/api/v1/deportes'),(81,'GET','negocio','/api/v1/deportes/{id}'),(82,'GET','negocio','/api/v1/deportes/{id}/subdeportes'),(83,'PUT','negocio','/api/v1/deportes/{id}'),(84,'PATCH','negocio','/api/v1/deportes/{id}/estado'),(85,'DELETE','negocio','/api/v1/deportes/{id}'),(86,'POST','negocio','/api/v1/equipos/{id}/deportes/{id}'),(87,'DELETE','negocio','/api/v1/equipos/{id}/deportes/{id}'),(88,'GET','negocio','/api/v1/equipos/{id}/deportes'),(89,'GET','negocio','/api/v1/deportes/{id}/equipos'),(90,'POST','negocio','/api/v1/equipos/{id}/jugadores'),(91,'PUT','negocio','/api/v1/equipos/{id}/jugadores/{id}'),(92,'DELETE','negocio','/api/v1/equipos/{id}/jugadores/{id}'),(93,'GET','negocio','/api/v1/equipos/{id}/jugadores'),(94,'GET','negocio','/api/v1/jugadores/{id}/equipos'),(95,'POST','negocio','/api/v1/equipos'),(96,'GET','negocio','/api/v1/equipos'),(97,'GET','negocio','/api/v1/equipos/{id}'),(98,'PUT','negocio','/api/v1/equipos/{id}'),(99,'PATCH','negocio','/api/v1/equipos/{id}/estado'),(100,'DELETE','negocio','/api/v1/equipos/{id}'),(101,'POST','negocio','/api/v1/torneos/{id}/escenarios/{id}'),(102,'DELETE','negocio','/api/v1/torneos/{id}/escenarios/{id}'),(103,'GET','negocio','/api/v1/torneos/{id}/escenarios'),(104,'GET','negocio','/api/v1/escenarios/{id}/torneos'),(105,'POST','negocio','/api/v1/escenarios'),(106,'GET','negocio','/api/v1/escenarios'),(107,'GET','negocio','/api/v1/escenarios/{id}'),(108,'GET','negocio','/api/v1/escenarios/{id}/subescenarios'),(109,'POST','negocio','/api/v1/escenarios/{id}/subescenarios'),(110,'PUT','negocio','/api/v1/escenarios/{id}'),(111,'PATCH','negocio','/api/v1/escenarios/{id}/estado'),(112,'DELETE','negocio','/api/v1/escenarios/{id}'),(113,'POST','negocio','/api/v1/torneos/{id}/fase-final'),(114,'GET','negocio','/api/v1/torneos/{id}/fase-final'),(115,'PUT','negocio','/api/v1/torneos/{id}/fase-final'),(116,'DELETE','negocio','/api/v1/torneos/{id}/fase-final'),(117,'POST','negocio','/api/v1/torneos/{id}/fases'),(118,'GET','negocio','/api/v1/torneos/{id}/fases'),(119,'GET','negocio','/api/v1/fases/{id}'),(120,'PUT','negocio','/api/v1/fases/{id}'),(121,'DELETE','negocio','/api/v1/fases/{id}'),(122,'POST','negocio','/api/v1/fases/{id}/grupos'),(123,'GET','negocio','/api/v1/fases/{id}/grupos'),(124,'GET','negocio','/api/v1/grupos/{id}'),(125,'PUT','negocio','/api/v1/grupos/{id}'),(126,'DELETE','negocio','/api/v1/grupos/{id}'),(127,'GET','negocio','/api/v1/grupos/{id}/equipos'),(128,'POST','negocio','/api/v1/grupos/{id}/equipos'),(129,'DELETE','negocio','/api/v1/grupos/{id}/equipos/{id}'),(130,'POST','negocio','/api/v1/jugadores/{id}/habilidades/{id}'),(131,'DELETE','negocio','/api/v1/jugadores/{id}/habilidades/{id}'),(132,'GET','negocio','/api/v1/jugadores/{id}/habilidades'),(133,'GET','negocio','/api/v1/habilidades/{id}/jugadores'),(134,'POST','negocio','/api/v1/habilidades-jugador'),(135,'GET','negocio','/api/v1/habilidades-jugador/{id}'),(136,'DELETE','negocio','/api/v1/habilidades-jugador/{id}/{id}'),(137,'POST','negocio','/api/v1/habilidades'),(138,'GET','negocio','/api/v1/habilidades'),(139,'GET','negocio','/api/v1/habilidades/{id}'),(140,'PUT','negocio','/api/v1/habilidades/{id}'),(141,'DELETE','negocio','/api/v1/habilidades/{id}'),(142,'POST','negocio','/api/v1/torneos/{id}/inscripciones'),(143,'DELETE','negocio','/api/v1/torneos/{id}/inscripciones/{id}'),(144,'GET','negocio','/api/v1/torneos/{id}/inscripciones'),(145,'GET','negocio','/api/v1/torneos/{id}/equipos'),(146,'GET','negocio','/api/v1/equipos/{id}/torneos'),(147,'POST','negocio','/api/v1/jugadores'),(148,'GET','negocio','/api/v1/jugadores'),(149,'GET','negocio','/api/v1/jugadores/{id}'),(150,'GET','negocio','/api/v1/jugadores/{id}/perfil'),(151,'PUT','negocio','/api/v1/jugadores/{id}'),(152,'PATCH','negocio','/api/v1/jugadores/{id}/estado'),(153,'DELETE','negocio','/api/v1/jugadores/{id}'),(154,'POST','negocio','/api/v1/localidades'),(155,'GET','negocio','/api/v1/escenarios/{id}/localidades'),(156,'GET','negocio','/api/v1/localidades/escenario/{id}'),(157,'GET','negocio','/api/v1/localidades/{id}'),(158,'DELETE','negocio','/api/v1/localidades/{id}'),(159,'POST','negocio','/api/v1/aficionados/{id}/metodos-pago'),(160,'GET','negocio','/api/v1/aficionados/{id}/metodos-pago'),(161,'DELETE','negocio','/api/v1/aficionados/{id}/metodos-pago/{id}'),(162,'POST','negocio','/api/v1/metodos-pago-aficionado'),(163,'GET','negocio','/api/v1/metodos-pago-aficionado/{id}'),(164,'DELETE','negocio','/api/v1/metodos-pago-aficionado/{id}'),(165,'POST','negocio','/api/v1/metodos-pago'),(166,'GET','negocio','/api/v1/metodos-pago'),(167,'GET','negocio','/api/v1/metodos-pago/{id}'),(168,'PUT','negocio','/api/v1/metodos-pago/{id}'),(169,'DELETE','negocio','/api/v1/metodos-pago/{id}'),(170,'POST','negocio','/api/v1/partidos'),(171,'GET','negocio','/api/v1/partidos/disponibles-apuesta'),(172,'GET','negocio','/api/v1/partidos'),(173,'GET','negocio','/api/v1/partidos/{id}'),(174,'PATCH','negocio','/api/v1/partidos/{id}/estado'),(175,'POST','negocio','/api/v1/partidos/{id}/finalizar'),(176,'POST','negocio','/api/v1/partidos/{id}/resultado'),(177,'POST','negocio','/api/v1/partidos/{id}/posiciones'),(178,'GET','negocio','/api/v1/partidos/{id}/posiciones/ultimas'),(179,'GET','negocio','/api/v1/partidos/{id}/posiciones'),(180,'POST','negocio','/api/v1/pelotas'),(181,'GET','negocio','/api/v1/pelotas'),(182,'GET','negocio','/api/v1/pelotas/{id}'),(183,'PATCH','negocio','/api/v1/pelotas/{id}'),(184,'DELETE','negocio','/api/v1/pelotas/{id}'),(185,'POST','negocio','/api/v1/posiciones-espaciales'),(186,'GET','negocio','/api/v1/posiciones-espaciales'),(187,'GET','negocio','/api/v1/posiciones-espaciales/{id}'),(188,'DELETE','negocio','/api/v1/posiciones-espaciales/{id}'),(189,'GET','negocio','/api/v1/torneos/{id}/desarrollo'),(190,'GET','negocio','/api/v1/torneos-desarrollo/{id}/desarrollo'),(191,'GET','negocio','/api/v1/torneos/{id}/tabla-posiciones'),(192,'GET','negocio','/api/v1/torneos-desarrollo/{id}/tabla-posiciones'),(193,'POST','negocio','/api/v1/torneos'),(194,'GET','negocio','/api/v1/torneos'),(195,'GET','negocio','/api/v1/torneos/{id}'),(196,'GET','negocio','/api/v1/torneos/{id}/estructura'),(197,'PUT','negocio','/api/v1/torneos/{id}'),(198,'PATCH','negocio','/api/v1/torneos/{id}/estado'),(199,'DELETE','negocio','/api/v1/torneos/{id}'),(200,'GET','Users','/api/users/{id}/detail-with-sessions'),(201,'GET','Role Permissions','/api/role-permissions'),(202,'POST','Role Permissions','/api/role-permissions'),(203,'GET','Role Permissions','/api/role-permissions/roles/{id}'),(204,'GET','Role Permissions','/api/role-permissions/permissions/{id}'),(205,'DELETE','Role Permissions','/api/role-permissions/{id}/{id}'),(206,'GET','Sessions','/api/sessions'),(207,'POST','Sessions','/api/sessions'),(208,'GET','Sessions','/api/sessions/{id}'),(209,'PUT','Sessions','/api/sessions/{id}'),(210,'DELETE','Sessions','/api/sessions/{id}'),(211,'GET','User Sessions','/api/users/{id}/sessions'),(212,'POST','User Sessions','/api/users/{id}/sessions'),(213,'GET','User Sessions','/api/users/{id}/sessions/{id}'),(214,'PUT','User Sessions','/api/users/{id}/sessions/{id}'),(215,'DELETE','User Sessions','/api/users/{id}/sessions/{id}'),(216,'POST','Auth','/api/auth/login'),(217,'POST','Auth','/api/auth/login/verify-2fa'),(218,'POST','Auth','/api/auth/forgot-password'),(219,'POST','Auth','/api/auth/reset-password'),(220,'POST','Auth','/api/auth/oauth/google'),(221,'POST','Auth','/api/auth/oauth/github'),(222,'POST','Auth','/api/auth/logout'),(223,'POST','Auth','/api/auth/register'),(224,'POST','Security','/api/internal/security/permissions-validation'),(225,'GET','Roles','/api/roles/{id}/detail-with-permissions'),(226,'GET','negocio','/api/v1/fases/{id}/partidos'),(227,'PUT','negocio','/api/v1/partidos/{id}/resultado'),(228,'GET','negocio','/api/v1/apuestas/mis-apuestas'),(229,'POST','negocio','/api/v1/apuestas/{id}/cancelar'),(230,'POST','negocio','/api/v1/stubs/aficionados/{id}/equipos/{id}'),(231,'DELETE','negocio','/api/v1/stubs/aficionados/{id}/equipos/{id}'),(232,'GET','negocio','/api/v1/stubs/aficionados/{id}/equipos'),(233,'POST','negocio','/api/v1/stubs/aficionados-equipos'),(234,'GET','negocio','/api/v1/stubs/aficionados-equipos/{id}'),(235,'DELETE','negocio','/api/v1/stubs/aficionados-equipos/{id}/{id}'),(236,'POST','negocio','/api/v1/stubs/aficionados'),(237,'GET','negocio','/api/v1/stubs/aficionados'),(238,'GET','negocio','/api/v1/stubs/aficionados/usuario/{id}'),(239,'GET','negocio','/api/v1/stubs/aficionados/{id}'),(240,'PATCH','negocio','/api/v1/stubs/aficionados/{id}'),(241,'DELETE','negocio','/api/v1/stubs/aficionados/{id}'),(242,'POST','negocio','/api/v1/stubs/partidos/{id}/anotaciones'),(243,'GET','negocio','/api/v1/stubs/partidos/{id}/anotaciones'),(244,'POST','negocio','/api/v1/stubs/anotaciones'),(245,'GET','negocio','/api/v1/stubs/anotaciones/partido/{id}'),(246,'DELETE','negocio','/api/v1/stubs/anotaciones/{id}'),(247,'POST','negocio','/api/v1/stubs/apuestas'),(248,'GET','negocio','/api/v1/stubs/apuestas'),(249,'GET','negocio','/api/v1/stubs/aficionados/{id}/apuestas'),(250,'GET','negocio','/api/v1/stubs/partidos/{id}/apuestas'),(251,'GET','negocio','/api/v1/stubs/apuestas/partido/{id}/cuota'),(252,'PATCH','negocio','/api/v1/stubs/apuestas/{id}/cancelar'),(253,'POST','negocio','/api/v1/stubs/boletos'),(254,'GET','negocio','/api/v1/stubs/partidos/{id}/boletos'),(255,'GET','negocio','/api/v1/stubs/boletos/partido/{id}'),(256,'GET','negocio','/api/v1/stubs/aficionados/{id}/boletos'),(257,'PATCH','negocio','/api/v1/stubs/boletos/{id}/estado'),(258,'POST','negocio','/api/v1/stubs/deportes'),(259,'GET','negocio','/api/v1/stubs/deportes'),(260,'GET','negocio','/api/v1/stubs/deportes/{id}'),(261,'GET','negocio','/api/v1/stubs/deportes/{id}/subdeportes'),(262,'PUT','negocio','/api/v1/stubs/deportes/{id}'),(263,'PATCH','negocio','/api/v1/stubs/deportes/{id}/estado'),(264,'DELETE','negocio','/api/v1/stubs/deportes/{id}'),(265,'POST','negocio','/api/v1/stubs/equipos/{id}/deportes/{id}'),(266,'DELETE','negocio','/api/v1/stubs/equipos/{id}/deportes/{id}'),(267,'GET','negocio','/api/v1/stubs/equipos/{id}/deportes'),(268,'GET','negocio','/api/v1/stubs/deportes/{id}/equipos'),(269,'POST','negocio','/api/v1/stubs/equipos/{id}/jugadores'),(270,'PUT','negocio','/api/v1/stubs/equipos/{id}/jugadores/{id}'),(271,'DELETE','negocio','/api/v1/stubs/equipos/{id}/jugadores/{id}'),(272,'GET','negocio','/api/v1/stubs/equipos/{id}/jugadores'),(273,'GET','negocio','/api/v1/stubs/jugadores/{id}/equipos'),(274,'POST','negocio','/api/v1/stubs/equipos'),(275,'GET','negocio','/api/v1/stubs/equipos'),(276,'GET','negocio','/api/v1/stubs/equipos/{id}'),(277,'PUT','negocio','/api/v1/stubs/equipos/{id}'),(278,'PATCH','negocio','/api/v1/stubs/equipos/{id}/estado'),(279,'DELETE','negocio','/api/v1/stubs/equipos/{id}'),(280,'POST','negocio','/api/v1/stubs/torneos/{id}/escenarios/{id}'),(281,'DELETE','negocio','/api/v1/stubs/torneos/{id}/escenarios/{id}'),(282,'GET','negocio','/api/v1/stubs/torneos/{id}/escenarios'),(283,'GET','negocio','/api/v1/stubs/escenarios/{id}/torneos'),(284,'POST','negocio','/api/v1/stubs/escenarios'),(285,'GET','negocio','/api/v1/stubs/escenarios'),(286,'GET','negocio','/api/v1/stubs/escenarios/{id}'),(287,'GET','negocio','/api/v1/stubs/escenarios/{id}/subescenarios'),(288,'POST','negocio','/api/v1/stubs/escenarios/{id}/subescenarios'),(289,'PUT','negocio','/api/v1/stubs/escenarios/{id}'),(290,'PATCH','negocio','/api/v1/stubs/escenarios/{id}/estado'),(291,'DELETE','negocio','/api/v1/stubs/escenarios/{id}'),(292,'POST','negocio','/api/v1/stubs/torneos/{id}/fase-final'),(293,'GET','negocio','/api/v1/stubs/torneos/{id}/fase-final'),(294,'PUT','negocio','/api/v1/stubs/torneos/{id}/fase-final'),(295,'DELETE','negocio','/api/v1/stubs/torneos/{id}/fase-final'),(296,'POST','negocio','/api/v1/stubs/torneos/{id}/fases'),(297,'GET','negocio','/api/v1/stubs/torneos/{id}/fases'),(298,'GET','negocio','/api/v1/stubs/fases/{id}'),(299,'PUT','negocio','/api/v1/stubs/fases/{id}'),(300,'DELETE','negocio','/api/v1/stubs/fases/{id}'),(301,'POST','negocio','/api/v1/stubs/fases/{id}/grupos'),(302,'GET','negocio','/api/v1/stubs/fases/{id}/grupos'),(303,'GET','negocio','/api/v1/stubs/grupos/{id}'),(304,'PUT','negocio','/api/v1/stubs/grupos/{id}'),(305,'DELETE','negocio','/api/v1/stubs/grupos/{id}'),(306,'GET','negocio','/api/v1/stubs/grupos/{id}/equipos'),(307,'POST','negocio','/api/v1/stubs/grupos/{id}/equipos'),(308,'DELETE','negocio','/api/v1/stubs/grupos/{id}/equipos/{id}'),(309,'POST','negocio','/api/v1/stubs/jugadores/{id}/habilidades/{id}'),(310,'DELETE','negocio','/api/v1/stubs/jugadores/{id}/habilidades/{id}'),(311,'GET','negocio','/api/v1/stubs/jugadores/{id}/habilidades'),(312,'GET','negocio','/api/v1/stubs/habilidades/{id}/jugadores'),(313,'POST','negocio','/api/v1/stubs/habilidades-jugador'),(314,'GET','negocio','/api/v1/stubs/habilidades-jugador/{id}'),(315,'DELETE','negocio','/api/v1/stubs/habilidades-jugador/{id}/{id}'),(316,'POST','negocio','/api/v1/stubs/habilidades'),(317,'GET','negocio','/api/v1/stubs/habilidades'),(318,'GET','negocio','/api/v1/stubs/habilidades/{id}'),(319,'PUT','negocio','/api/v1/stubs/habilidades/{id}'),(320,'DELETE','negocio','/api/v1/stubs/habilidades/{id}'),(321,'POST','negocio','/api/v1/stubs/torneos/{id}/inscripciones'),(322,'DELETE','negocio','/api/v1/stubs/torneos/{id}/inscripciones/{id}'),(323,'GET','negocio','/api/v1/stubs/torneos/{id}/inscripciones'),(324,'GET','negocio','/api/v1/stubs/torneos/{id}/equipos'),(325,'GET','negocio','/api/v1/stubs/equipos/{id}/torneos'),(326,'POST','negocio','/api/v1/stubs/jugadores'),(327,'GET','negocio','/api/v1/stubs/jugadores'),(328,'GET','negocio','/api/v1/stubs/jugadores/{id}'),(329,'GET','negocio','/api/v1/stubs/jugadores/{id}/perfil'),(330,'PUT','negocio','/api/v1/stubs/jugadores/{id}'),(331,'PATCH','negocio','/api/v1/stubs/jugadores/{id}/estado'),(332,'DELETE','negocio','/api/v1/stubs/jugadores/{id}'),(333,'POST','negocio','/api/v1/stubs/localidades'),(334,'GET','negocio','/api/v1/stubs/escenarios/{id}/localidades'),(335,'GET','negocio','/api/v1/stubs/localidades/escenario/{id}'),(336,'GET','negocio','/api/v1/stubs/localidades/{id}'),(337,'DELETE','negocio','/api/v1/stubs/localidades/{id}'),(338,'POST','negocio','/api/v1/stubs/aficionados/{id}/metodos-pago'),(339,'GET','negocio','/api/v1/stubs/aficionados/{id}/metodos-pago'),(340,'DELETE','negocio','/api/v1/stubs/aficionados/{id}/metodos-pago/{id}'),(341,'POST','negocio','/api/v1/stubs/metodos-pago-aficionado'),(342,'GET','negocio','/api/v1/stubs/metodos-pago-aficionado/{id}'),(343,'DELETE','negocio','/api/v1/stubs/metodos-pago-aficionado/{id}'),(344,'POST','negocio','/api/v1/stubs/metodos-pago'),(345,'GET','negocio','/api/v1/stubs/metodos-pago'),(346,'GET','negocio','/api/v1/stubs/metodos-pago/{id}'),(347,'PUT','negocio','/api/v1/stubs/metodos-pago/{id}'),(348,'DELETE','negocio','/api/v1/stubs/metodos-pago/{id}'),(349,'POST','negocio','/api/v1/stubs/partidos'),(350,'GET','negocio','/api/v1/stubs/partidos/disponibles-apuesta'),(351,'GET','negocio','/api/v1/stubs/partidos'),(352,'GET','negocio','/api/v1/stubs/partidos/{id}'),(353,'PATCH','negocio','/api/v1/stubs/partidos/{id}/estado'),(354,'POST','negocio','/api/v1/stubs/partidos/{id}/finalizar'),(355,'POST','negocio','/api/v1/stubs/partidos/{id}/resultado'),(356,'POST','negocio','/api/v1/stubs/partidos/{id}/posiciones'),(357,'GET','negocio','/api/v1/stubs/partidos/{id}/posiciones/ultimas'),(358,'GET','negocio','/api/v1/stubs/partidos/{id}/posiciones'),(359,'POST','negocio','/api/v1/stubs/pelotas'),(360,'GET','negocio','/api/v1/stubs/pelotas'),(361,'GET','negocio','/api/v1/stubs/pelotas/{id}'),(362,'PATCH','negocio','/api/v1/stubs/pelotas/{id}'),(363,'DELETE','negocio','/api/v1/stubs/pelotas/{id}'),(364,'POST','negocio','/api/v1/stubs/posiciones-espaciales'),(365,'GET','negocio','/api/v1/stubs/posiciones-espaciales'),(366,'GET','negocio','/api/v1/stubs/posiciones-espaciales/{id}'),(367,'DELETE','negocio','/api/v1/stubs/posiciones-espaciales/{id}'),(368,'GET','negocio','/api/v1/stubs/torneos/{id}/desarrollo'),(369,'GET','negocio','/api/v1/stubs/torneos-desarrollo/{id}/desarrollo'),(370,'GET','negocio','/api/v1/stubs/torneos/{id}/tabla-posiciones'),(371,'GET','negocio','/api/v1/stubs/torneos-desarrollo/{id}/tabla-posiciones'),(372,'POST','negocio','/api/v1/stubs/torneos'),(373,'GET','negocio','/api/v1/stubs/torneos'),(374,'GET','negocio','/api/v1/stubs/torneos/{id}'),(375,'GET','negocio','/api/v1/stubs/torneos/{id}/estructura'),(376,'PUT','negocio','/api/v1/stubs/torneos/{id}'),(377,'PATCH','negocio','/api/v1/stubs/torneos/{id}/estado'),(378,'DELETE','negocio','/api/v1/stubs/torneos/{id}'),(379,'POST','negocio','/api/v1/stubs/seed'),(380,'GET','negocio','/api/v1/stubs/health'),(381,'GET','negocio','/api/v1/chat/destinatarios'),(382,'GET','negocio','/api/v1/chat/conversaciones'),(383,'POST','negocio','/api/v1/chat/conversaciones'),(384,'GET','negocio','/api/v1/chat/conversaciones/{id}/mensajes'),(385,'POST','negocio','/api/v1/chat/conversaciones/{id}/mensajes'),(386,'PATCH','negocio','/api/v1/chat/conversaciones/{id}/leidos');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `role_permissions`
--

LOCK TABLES `role_permissions` WRITE;
/*!40000 ALTER TABLE `role_permissions` DISABLE KEYS */;
INSERT INTO `role_permissions` VALUES (1,1,1),(2,2,1),(3,3,1),(4,4,1),(5,5,1),(6,6,1),(7,7,1),(8,8,1),(9,9,1),(10,10,1),(11,11,1),(12,12,1),(13,13,1),(14,14,1),(15,15,1),(19,16,1),(20,17,1),(18,18,1),(21,19,1),(22,20,1),(23,21,1),(24,22,1),(25,23,1),(26,24,1),(27,25,1),(28,26,1),(29,27,1),(30,28,1),(31,29,1),(32,30,1),(33,31,1),(34,32,1),(35,33,1),(36,34,1),(37,35,1),(38,36,1),(39,37,1),(40,38,1),(41,39,1),(42,40,1),(43,41,1),(44,42,1),(45,43,1),(46,44,1),(47,45,1),(48,46,1),(49,47,1),(50,48,1),(51,49,1),(52,50,1),(53,51,1),(55,52,1),(57,53,1),(59,54,1),(61,55,1),(63,56,1),(65,57,1),(67,58,1),(68,59,1),(70,60,1),(72,61,1),(74,62,1),(75,63,1),(76,64,1),(78,65,1),(79,66,1),(81,67,1),(82,68,1),(84,69,1),(85,70,1),(87,71,1),(88,72,1),(90,73,1),(92,74,1),(94,75,1),(95,76,1),(96,77,1),(98,78,1),(99,79,1),(100,80,1),(102,81,1),(104,82,1),(106,83,1),(107,84,1),(108,85,1),(109,86,1),(110,87,1),(111,88,1),(113,89,1),(115,90,1),(116,91,1),(117,92,1),(118,93,1),(120,94,1),(122,95,1),(123,96,1),(125,97,1),(127,98,1),(128,99,1),(129,100,1),(130,101,1),(131,102,1),(132,103,1),(134,104,1),(136,105,1),(137,106,1),(139,107,1),(141,108,1),(143,109,1),(144,110,1),(145,111,1),(146,112,1),(147,113,1),(148,114,1),(150,115,1),(151,116,1),(152,117,1),(153,118,1),(155,119,1),(157,120,1),(158,121,1),(159,122,1),(160,123,1),(162,124,1),(164,125,1),(165,126,1),(166,127,1),(168,128,1),(169,129,1),(170,130,1),(171,131,1),(172,132,1),(174,133,1),(176,134,1),(177,135,1),(179,136,1),(180,137,1),(181,138,1),(183,139,1),(185,140,1),(186,141,1),(187,142,1),(188,143,1),(189,144,1),(191,145,1),(193,146,1),(195,147,1),(196,148,1),(198,149,1),(200,150,1),(202,151,1),(203,152,1),(204,153,1),(205,154,1),(206,155,1),(208,156,1),(210,157,1),(212,158,1),(213,159,1),(215,160,1),(217,161,1),(219,162,1),(221,163,1),(223,164,1),(225,165,1),(226,166,1),(228,167,1),(230,168,1),(231,169,1),(232,170,1),(233,171,1),(235,172,1),(237,173,1),(239,174,1),(240,175,1),(241,176,1),(242,177,1),(243,178,1),(245,179,1),(247,180,1),(248,181,1),(250,182,1),(252,183,1),(253,184,1),(254,185,1),(255,186,1),(257,187,1),(259,188,1),(260,189,1),(262,190,1),(264,191,1),(266,192,1),(268,193,1),(269,194,1),(271,195,1),(273,196,1),(275,197,1),(276,198,1),(277,199,1),(278,200,1),(279,201,1),(280,202,1),(281,203,1),(282,204,1),(283,205,1),(284,206,1),(285,207,1),(286,208,1),(287,209,1),(288,210,1),(289,211,1),(290,212,1),(291,213,1),(292,214,1),(293,215,1),(294,216,1),(295,217,1),(296,218,1),(297,219,1),(298,220,1),(299,221,1),(300,222,1),(301,223,1),(302,224,1),(303,225,1),(304,226,1),(306,227,1),(307,228,1),(309,229,1),(311,230,1),(312,231,1),(313,232,1),(314,233,1),(315,234,1),(316,235,1),(317,236,1),(318,237,1),(319,238,1),(320,239,1),(321,240,1),(322,241,1),(323,242,1),(324,243,1),(325,244,1),(326,245,1),(327,246,1),(328,247,1),(329,248,1),(330,249,1),(331,250,1),(332,251,1),(333,252,1),(334,253,1),(335,254,1),(336,255,1),(337,256,1),(338,257,1),(339,258,1),(340,259,1),(341,260,1),(342,261,1),(343,262,1),(344,263,1),(345,264,1),(346,265,1),(347,266,1),(348,267,1),(349,268,1),(350,269,1),(351,270,1),(352,271,1),(353,272,1),(354,273,1),(355,274,1),(356,275,1),(357,276,1),(358,277,1),(359,278,1),(360,279,1),(361,280,1),(362,281,1),(363,282,1),(364,283,1),(365,284,1),(366,285,1),(367,286,1),(368,287,1),(369,288,1),(370,289,1),(371,290,1),(372,291,1),(373,292,1),(374,293,1),(375,294,1),(376,295,1),(377,296,1),(378,297,1),(379,298,1),(380,299,1),(381,300,1),(382,301,1),(383,302,1),(384,303,1),(385,304,1),(386,305,1),(387,306,1),(388,307,1),(389,308,1),(390,309,1),(391,310,1),(392,311,1),(393,312,1),(394,313,1),(395,314,1),(396,315,1),(397,316,1),(398,317,1),(399,318,1),(400,319,1),(401,320,1),(402,321,1),(403,322,1),(404,323,1),(405,324,1),(406,325,1),(407,326,1),(408,327,1),(409,328,1),(410,329,1),(411,330,1),(412,331,1),(413,332,1),(414,333,1),(415,334,1),(416,335,1),(417,336,1),(418,337,1),(419,338,1),(420,339,1),(421,340,1),(422,341,1),(423,342,1),(424,343,1),(425,344,1),(426,345,1),(427,346,1),(428,347,1),(429,348,1),(430,349,1),(431,350,1),(432,351,1),(433,352,1),(434,353,1),(435,354,1),(436,355,1),(437,356,1),(438,357,1),(439,358,1),(440,359,1),(441,360,1),(442,361,1),(443,362,1),(444,363,1),(445,364,1),(446,365,1),(447,366,1),(448,367,1),(449,368,1),(450,369,1),(451,370,1),(452,371,1),(453,372,1),(454,373,1),(455,374,1),(456,375,1),(457,376,1),(458,377,1),(459,378,1),(460,379,1),(461,380,1),(471,381,1),(473,382,1),(475,383,1),(477,384,1),(479,385,1),(481,386,1),(16,1,2),(17,3,2),(54,51,4),(56,52,4),(58,53,4),(60,54,4),(62,55,4),(64,56,4),(66,57,4),(69,59,4),(71,60,4),(73,61,4),(77,64,4),(80,66,4),(83,68,4),(86,70,4),(89,72,4),(91,73,4),(93,74,4),(97,77,4),(101,80,4),(103,81,4),(105,82,4),(112,88,4),(114,89,4),(119,93,4),(121,94,4),(124,96,4),(126,97,4),(133,103,4),(135,104,4),(138,106,4),(140,107,4),(142,108,4),(149,114,4),(154,118,4),(156,119,4),(161,123,4),(163,124,4),(167,127,4),(173,132,4),(175,133,4),(178,135,4),(182,138,4),(184,139,4),(190,144,4),(192,145,4),(194,146,4),(197,148,4),(199,149,4),(201,150,4),(207,155,4),(209,156,4),(211,157,4),(214,159,4),(216,160,4),(218,161,4),(220,162,4),(222,163,4),(224,164,4),(227,166,4),(229,167,4),(234,171,4),(236,172,4),(238,173,4),(244,178,4),(246,179,4),(249,181,4),(251,182,4),(256,186,4),(258,187,4),(261,189,4),(263,190,4),(265,191,4),(267,192,4),(270,194,4),(272,195,4),(274,196,4),(305,226,4),(308,228,4),(310,229,4),(466,275,4),(465,285,4),(464,298,4),(469,317,4),(467,327,4),(470,345,4),(468,360,4),(463,373,4),(462,380,4),(472,381,4),(474,382,4),(476,383,4),(478,384,4),(480,385,4),(482,386,4);
/*!40000 ALTER TABLE `role_permissions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-06 15:57:36
