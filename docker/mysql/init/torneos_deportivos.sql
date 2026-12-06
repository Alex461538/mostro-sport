-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: torneos_deportivos
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.5

CREATE DATABASE IF NOT EXISTS torneos_deportivos
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE torneos_deportivos;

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
-- Table structure for table `aficionado`
--

DROP TABLE IF EXISTS `aficionado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aficionado` (
  `id_aficionado` bigint NOT NULL AUTO_INCREMENT,
  `usuario_id` bigint NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `apellido` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_registro` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_aficionado`),
  UNIQUE KEY `usuario_id` (`usuario_id`),
  UNIQUE KEY `uq_aficionado_usuario` (`usuario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aficionado`
--

LOCK TABLES `aficionado` WRITE;
/*!40000 ALTER TABLE `aficionado` DISABLE KEYS */;
/*!40000 ALTER TABLE `aficionado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aficionado_equipo`
--

DROP TABLE IF EXISTS `aficionado_equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aficionado_equipo` (
  `id_aficionado` bigint NOT NULL,
  `id_equipo` bigint NOT NULL,
  PRIMARY KEY (`id_aficionado`,`id_equipo`),
  KEY `fk_ae_equipo` (`id_equipo`),
  CONSTRAINT `fk_ae_aficionado` FOREIGN KEY (`id_aficionado`) REFERENCES `aficionado` (`id_aficionado`) ON DELETE CASCADE,
  CONSTRAINT `fk_ae_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aficionado_equipo`
--

LOCK TABLES `aficionado_equipo` WRITE;
/*!40000 ALTER TABLE `aficionado_equipo` DISABLE KEYS */;
/*!40000 ALTER TABLE `aficionado_equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `anotacion`
--

DROP TABLE IF EXISTS `anotacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `anotacion` (
  `id_anotacion` bigint NOT NULL AUTO_INCREMENT,
  `minuto` int NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `id_partido` bigint NOT NULL,
  `id_jugador` bigint NOT NULL,
  PRIMARY KEY (`id_anotacion`),
  KEY `fk_anotacion_partido` (`id_partido`),
  KEY `fk_anotacion_jugador` (`id_jugador`),
  CONSTRAINT `fk_anotacion_jugador` FOREIGN KEY (`id_jugador`) REFERENCES `jugador` (`id_jugador`) ON DELETE RESTRICT,
  CONSTRAINT `fk_anotacion_partido` FOREIGN KEY (`id_partido`) REFERENCES `partido` (`id_partido`) ON DELETE CASCADE,
  CONSTRAINT `chk_anotacion_minuto` CHECK ((`minuto` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `anotacion`
--

LOCK TABLES `anotacion` WRITE;
/*!40000 ALTER TABLE `anotacion` DISABLE KEYS */;
/*!40000 ALTER TABLE `anotacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `apuesta`
--

DROP TABLE IF EXISTS `apuesta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `apuesta` (
  `id_apuesta` bigint NOT NULL AUTO_INCREMENT,
  `monto` decimal(12,2) NOT NULL,
  `fecha_hora` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `estado` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_aficionado` bigint NOT NULL,
  `id_partido` bigint NOT NULL,
  `id_metodo_aficionado` bigint NOT NULL,
  `id_equipo_seleccionado` bigint DEFAULT NULL,
  PRIMARY KEY (`id_apuesta`),
  KEY `fk_apuesta_aficionado` (`id_aficionado`),
  KEY `fk_apuesta_metodo_aficionado` (`id_metodo_aficionado`,`id_aficionado`),
  KEY `fk_apuesta_equipo_seleccionado` (`id_equipo_seleccionado`),
  KEY `idx_apuesta_partido_estado` (`id_partido`,`estado`),
  CONSTRAINT `fk_apuesta_aficionado` FOREIGN KEY (`id_aficionado`) REFERENCES `aficionado` (`id_aficionado`) ON DELETE RESTRICT,
  CONSTRAINT `fk_apuesta_equipo_seleccionado` FOREIGN KEY (`id_equipo_seleccionado`) REFERENCES `equipo` (`id_equipo`) ON DELETE RESTRICT,
  CONSTRAINT `fk_apuesta_metodo_aficionado` FOREIGN KEY (`id_metodo_aficionado`, `id_aficionado`) REFERENCES `metodo_pago_aficionado` (`id_metodo_aficionado`, `id_aficionado`) ON DELETE RESTRICT,
  CONSTRAINT `fk_apuesta_partido` FOREIGN KEY (`id_partido`) REFERENCES `partido` (`id_partido`) ON DELETE RESTRICT,
  CONSTRAINT `chk_apuesta_monto` CHECK ((`monto` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `apuesta`
--

LOCK TABLES `apuesta` WRITE;
/*!40000 ALTER TABLE `apuesta` DISABLE KEYS */;
/*!40000 ALTER TABLE `apuesta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `boleto`
--

DROP TABLE IF EXISTS `boleto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `boleto` (
  `id_boleto` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `precio` decimal(12,2) NOT NULL,
  `estado` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_partido` bigint NOT NULL,
  `id_localidad` bigint NOT NULL,
  `id_aficionado` bigint DEFAULT NULL,
  PRIMARY KEY (`id_boleto`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `fk_boleto_partido` (`id_partido`),
  KEY `fk_boleto_localidad` (`id_localidad`),
  KEY `fk_boleto_aficionado` (`id_aficionado`),
  CONSTRAINT `fk_boleto_aficionado` FOREIGN KEY (`id_aficionado`) REFERENCES `aficionado` (`id_aficionado`) ON DELETE SET NULL,
  CONSTRAINT `fk_boleto_localidad` FOREIGN KEY (`id_localidad`) REFERENCES `localidad` (`id_localidad`) ON DELETE RESTRICT,
  CONSTRAINT `fk_boleto_partido` FOREIGN KEY (`id_partido`) REFERENCES `partido` (`id_partido`) ON DELETE RESTRICT,
  CONSTRAINT `chk_boleto_precio` CHECK ((`precio` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `boleto`
--

LOCK TABLES `boleto` WRITE;
/*!40000 ALTER TABLE `boleto` DISABLE KEYS */;
/*!40000 ALTER TABLE `boleto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deporte`
--

DROP TABLE IF EXISTS `deporte`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deporte` (
  `id_deporte` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `id_deporte_padre` bigint DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_deporte`),
  UNIQUE KEY `uq_deporte_nombre_padre` (`nombre`,`id_deporte_padre`),
  KEY `fk_deporte_padre` (`id_deporte_padre`),
  CONSTRAINT `fk_deporte_padre` FOREIGN KEY (`id_deporte_padre`) REFERENCES `deporte` (`id_deporte`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deporte`
--

LOCK TABLES `deporte` WRITE;
/*!40000 ALTER TABLE `deporte` DISABLE KEYS */;
INSERT INTO `deporte` VALUES (1,'Futbol','Bolas ricas',NULL,1),(2,'Cricket','Bolas en el hueco',NULL,1),(3,'Tejo','Bolas explotando',NULL,1),(4,'Waterpolo','Bolas mojadas',NULL,1),(5,'Carrobomba','Arriesgado, picante y lleno de bolas explosivas.',3,1),(6,'Fútsal',NULL,NULL,1);
/*!40000 ALTER TABLE `deporte` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipo`
--

DROP TABLE IF EXISTS `equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipo` (
  `id_equipo` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `genero` enum('MASCULINO','FEMENINO','MIXTO') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_creacion` date DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_equipo`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipo`
--

LOCK TABLES `equipo` WRITE;
/*!40000 ALTER TABLE `equipo` DISABLE KEYS */;
INSERT INTO `equipo` VALUES (1,'chapecoense','MASCULINO','2026-11-03',1),(2,'Atletico chota','FEMENINO','1983-11-02',1),(3,'Equipo susto del oeste','MIXTO','1983-05-17',1);
/*!40000 ALTER TABLE `equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipo_deporte`
--

DROP TABLE IF EXISTS `equipo_deporte`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipo_deporte` (
  `id_equipo` bigint NOT NULL,
  `id_deporte` bigint NOT NULL,
  PRIMARY KEY (`id_equipo`,`id_deporte`),
  KEY `fk_ed_deporte` (`id_deporte`),
  CONSTRAINT `fk_ed_deporte` FOREIGN KEY (`id_deporte`) REFERENCES `deporte` (`id_deporte`) ON DELETE CASCADE,
  CONSTRAINT `fk_ed_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipo_deporte`
--

LOCK TABLES `equipo_deporte` WRITE;
/*!40000 ALTER TABLE `equipo_deporte` DISABLE KEYS */;
/*!40000 ALTER TABLE `equipo_deporte` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipo_jugador`
--

DROP TABLE IF EXISTS `equipo_jugador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipo_jugador` (
  `id_equipo_jugador` bigint NOT NULL AUTO_INCREMENT,
  `id_equipo` bigint NOT NULL,
  `id_jugador` bigint NOT NULL,
  `fecha_vinculacion` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  PRIMARY KEY (`id_equipo_jugador`),
  KEY `idx_ej_equipo` (`id_equipo`),
  KEY `idx_ej_vigente` (`id_jugador`,`id_equipo`,`fecha_fin`),
  CONSTRAINT `fk_ej_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`) ON DELETE CASCADE,
  CONSTRAINT `fk_ej_jugador` FOREIGN KEY (`id_jugador`) REFERENCES `jugador` (`id_jugador`) ON DELETE CASCADE,
  CONSTRAINT `chk_ej_fechas` CHECK (((`fecha_fin` is null) or (`fecha_vinculacion` is null) or (`fecha_fin` >= `fecha_vinculacion`)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipo_jugador`
--

LOCK TABLES `equipo_jugador` WRITE;
/*!40000 ALTER TABLE `equipo_jugador` DISABLE KEYS */;
/*!40000 ALTER TABLE `equipo_jugador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `escenario`
--

DROP TABLE IF EXISTS `escenario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `escenario` (
  `id_escenario` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_escenario_padre` bigint DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_escenario`),
  KEY `fk_escenario_padre` (`id_escenario_padre`),
  CONSTRAINT `fk_escenario_padre` FOREIGN KEY (`id_escenario_padre`) REFERENCES `escenario` (`id_escenario`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `escenario`
--

LOCK TABLES `escenario` WRITE;
/*!40000 ALTER TABLE `escenario` DISABLE KEYS */;
INSERT INTO `escenario` VALUES (1,'Estadio dignidad','34',NULL,1),(2,'Estadio de pyongyang','Central y cerca',NULL,1);
/*!40000 ALTER TABLE `escenario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `escenario_torneo`
--

DROP TABLE IF EXISTS `escenario_torneo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `escenario_torneo` (
  `id_escenario` bigint NOT NULL,
  `id_torneo` bigint NOT NULL,
  PRIMARY KEY (`id_escenario`,`id_torneo`),
  KEY `fk_et_torneo` (`id_torneo`),
  CONSTRAINT `fk_et_escenario` FOREIGN KEY (`id_escenario`) REFERENCES `escenario` (`id_escenario`) ON DELETE CASCADE,
  CONSTRAINT `fk_et_torneo` FOREIGN KEY (`id_torneo`) REFERENCES `torneo` (`id_torneo`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `escenario_torneo`
--

LOCK TABLES `escenario_torneo` WRITE;
/*!40000 ALTER TABLE `escenario_torneo` DISABLE KEYS */;
/*!40000 ALTER TABLE `escenario_torneo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fase`
--

DROP TABLE IF EXISTS `fase`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fase` (
  `id_fase` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo` enum('GRUPO','FINAL') COLLATE utf8mb4_unicode_ci NOT NULL,
  `orden` int NOT NULL DEFAULT '1',
  `id_torneo` bigint NOT NULL,
  PRIMARY KEY (`id_fase`),
  KEY `fk_fase_torneo` (`id_torneo`),
  CONSTRAINT `fk_fase_torneo` FOREIGN KEY (`id_torneo`) REFERENCES `torneo` (`id_torneo`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_fase_orden` CHECK ((`orden` >= 1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fase`
--

LOCK TABLES `fase` WRITE;
/*!40000 ALTER TABLE `fase` DISABLE KEYS */;
/*!40000 ALTER TABLE `fase` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fase_final`
--

DROP TABLE IF EXISTS `fase_final`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fase_final` (
  `id_fase` bigint NOT NULL,
  `modalidad` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_fase`),
  CONSTRAINT `fk_final_fase` FOREIGN KEY (`id_fase`) REFERENCES `fase` (`id_fase`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fase_final`
--

LOCK TABLES `fase_final` WRITE;
/*!40000 ALTER TABLE `fase_final` DISABLE KEYS */;
/*!40000 ALTER TABLE `fase_final` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grupo`
--

DROP TABLE IF EXISTS `grupo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grupo` (
  `id_grupo` bigint NOT NULL AUTO_INCREMENT,
  `id_fase` bigint NOT NULL,
  `nombre_grupo` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_grupo`),
  UNIQUE KEY `uq_grupo_id_fase` (`id_grupo`,`id_fase`),
  KEY `idx_grupo_fase` (`id_fase`),
  CONSTRAINT `fk_grupo_fase` FOREIGN KEY (`id_fase`) REFERENCES `fase` (`id_fase`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grupo`
--

LOCK TABLES `grupo` WRITE;
/*!40000 ALTER TABLE `grupo` DISABLE KEYS */;
/*!40000 ALTER TABLE `grupo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grupo_equipo`
--

DROP TABLE IF EXISTS `grupo_equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grupo_equipo` (
  `id_grupo` bigint NOT NULL,
  `id_fase` bigint NOT NULL,
  `id_equipo` bigint NOT NULL,
  PRIMARY KEY (`id_grupo`,`id_equipo`),
  UNIQUE KEY `uq_grupo_equipo_fase_equipo` (`id_fase`,`id_equipo`),
  KEY `fk_ge_grupo` (`id_grupo`,`id_fase`),
  KEY `fk_ge_equipo` (`id_equipo`),
  CONSTRAINT `fk_ge_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`) ON DELETE RESTRICT,
  CONSTRAINT `fk_ge_grupo` FOREIGN KEY (`id_grupo`, `id_fase`) REFERENCES `grupo` (`id_grupo`, `id_fase`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grupo_equipo`
--

LOCK TABLES `grupo_equipo` WRITE;
/*!40000 ALTER TABLE `grupo_equipo` DISABLE KEYS */;
/*!40000 ALTER TABLE `grupo_equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `habilidad`
--

DROP TABLE IF EXISTS `habilidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `habilidad` (
  `id_habilidad` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id_habilidad`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `habilidad`
--

LOCK TABLES `habilidad` WRITE;
/*!40000 ALTER TABLE `habilidad` DISABLE KEYS */;
INSERT INTO `habilidad` VALUES (1,'Saque largo','2');
/*!40000 ALTER TABLE `habilidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `habilidad_jugador`
--

DROP TABLE IF EXISTS `habilidad_jugador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `habilidad_jugador` (
  `id_jugador` bigint NOT NULL,
  `id_habilidad` bigint NOT NULL,
  PRIMARY KEY (`id_jugador`,`id_habilidad`),
  KEY `fk_hj_habilidad` (`id_habilidad`),
  CONSTRAINT `fk_hj_habilidad` FOREIGN KEY (`id_habilidad`) REFERENCES `habilidad` (`id_habilidad`) ON DELETE CASCADE,
  CONSTRAINT `fk_hj_jugador` FOREIGN KEY (`id_jugador`) REFERENCES `jugador` (`id_jugador`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `habilidad_jugador`
--

LOCK TABLES `habilidad_jugador` WRITE;
/*!40000 ALTER TABLE `habilidad_jugador` DISABLE KEYS */;
INSERT INTO `habilidad_jugador` VALUES (2,1);
/*!40000 ALTER TABLE `habilidad_jugador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inscripcion`
--

DROP TABLE IF EXISTS `inscripcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscripcion` (
  `id_inscripcion` bigint NOT NULL AUTO_INCREMENT,
  `id_torneo` bigint NOT NULL,
  `id_equipo` bigint NOT NULL,
  `fecha_inscripcion` date DEFAULT NULL,
  `estado` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_inscripcion`),
  UNIQUE KEY `uq_inscripcion_torneo_equipo` (`id_torneo`,`id_equipo`),
  KEY `fk_inscripcion_equipo` (`id_equipo`),
  CONSTRAINT `fk_inscripcion_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`) ON DELETE RESTRICT,
  CONSTRAINT `fk_inscripcion_torneo` FOREIGN KEY (`id_torneo`) REFERENCES `torneo` (`id_torneo`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscripcion`
--

LOCK TABLES `inscripcion` WRITE;
/*!40000 ALTER TABLE `inscripcion` DISABLE KEYS */;
/*!40000 ALTER TABLE `inscripcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jugador`
--

DROP TABLE IF EXISTS `jugador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jugador` (
  `id_jugador` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `apellido` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `documento` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `id_posicion` bigint DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_jugador`),
  UNIQUE KEY `uq_jugador_documento` (`documento`),
  KEY `fk_jugador_posicion` (`id_posicion`),
  CONSTRAINT `fk_jugador_posicion` FOREIGN KEY (`id_posicion`) REFERENCES `posicion_espacial` (`id_posicion`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jugador`
--

LOCK TABLES `jugador` WRITE;
/*!40000 ALTER TABLE `jugador` DISABLE KEYS */;
INSERT INTO `jugador` VALUES (1,'tino','asprilla','111111111','2026-10-26',NULL,1),(2,'Frente','De la Espriella','1077989898','2001-09-11',NULL,1),(3,'Jugador','Ramirez','1059999999','2026-11-18',NULL,1);
/*!40000 ALTER TABLE `jugador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `localidad`
--

DROP TABLE IF EXISTS `localidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `localidad` (
  `id_localidad` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `capacidad` int DEFAULT NULL,
  `id_escenario` bigint NOT NULL,
  PRIMARY KEY (`id_localidad`),
  KEY `fk_localidad_escenario` (`id_escenario`),
  CONSTRAINT `fk_localidad_escenario` FOREIGN KEY (`id_escenario`) REFERENCES `escenario` (`id_escenario`) ON DELETE CASCADE,
  CONSTRAINT `chk_localidad_capacidad` CHECK (((`capacidad` is null) or (`capacidad` >= 0)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `localidad`
--

LOCK TABLES `localidad` WRITE;
/*!40000 ALTER TABLE `localidad` DISABLE KEYS */;
/*!40000 ALTER TABLE `localidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `metodo_pago`
--

DROP TABLE IF EXISTS `metodo_pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `metodo_pago` (
  `id_metodo_pago` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_metodo_pago`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metodo_pago`
--

LOCK TABLES `metodo_pago` WRITE;
/*!40000 ALTER TABLE `metodo_pago` DISABLE KEYS */;
/*!40000 ALTER TABLE `metodo_pago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `metodo_pago_aficionado`
--

DROP TABLE IF EXISTS `metodo_pago_aficionado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `metodo_pago_aficionado` (
  `id_metodo_aficionado` bigint NOT NULL AUTO_INCREMENT,
  `id_aficionado` bigint NOT NULL,
  `id_metodo_pago` bigint NOT NULL,
  `referencia` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_metodo_aficionado`),
  UNIQUE KEY `uq_metodo_aficionado` (`id_metodo_aficionado`,`id_aficionado`),
  KEY `fk_mpa_aficionado` (`id_aficionado`),
  KEY `fk_mpa_metodo` (`id_metodo_pago`),
  CONSTRAINT `fk_mpa_aficionado` FOREIGN KEY (`id_aficionado`) REFERENCES `aficionado` (`id_aficionado`) ON DELETE CASCADE,
  CONSTRAINT `fk_mpa_metodo` FOREIGN KEY (`id_metodo_pago`) REFERENCES `metodo_pago` (`id_metodo_pago`) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `metodo_pago_aficionado`
--

LOCK TABLES `metodo_pago_aficionado` WRITE;
/*!40000 ALTER TABLE `metodo_pago_aficionado` DISABLE KEYS */;
/*!40000 ALTER TABLE `metodo_pago_aficionado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `partido`
--

DROP TABLE IF EXISTS `partido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `partido` (
  `id_partido` bigint NOT NULL AUTO_INCREMENT,
  `fecha_hora` datetime NOT NULL,
  `estado` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_torneo` bigint NOT NULL,
  `id_fase` bigint DEFAULT NULL,
  `id_escenario` bigint NOT NULL,
  `id_pelota` bigint DEFAULT NULL,
  PRIMARY KEY (`id_partido`),
  KEY `fk_partido_torneo` (`id_torneo`),
  KEY `fk_partido_fase` (`id_fase`),
  KEY `fk_partido_escenario` (`id_escenario`),
  KEY `fk_partido_pelota` (`id_pelota`),
  CONSTRAINT `fk_partido_escenario` FOREIGN KEY (`id_escenario`) REFERENCES `escenario` (`id_escenario`) ON DELETE RESTRICT,
  CONSTRAINT `fk_partido_fase` FOREIGN KEY (`id_fase`) REFERENCES `fase` (`id_fase`) ON DELETE SET NULL,
  CONSTRAINT `fk_partido_pelota` FOREIGN KEY (`id_pelota`) REFERENCES `pelota` (`id_pelota`) ON DELETE SET NULL,
  CONSTRAINT `fk_partido_torneo` FOREIGN KEY (`id_torneo`) REFERENCES `torneo` (`id_torneo`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `partido`
--

LOCK TABLES `partido` WRITE;
/*!40000 ALTER TABLE `partido` DISABLE KEYS */;
INSERT INTO `partido` VALUES (1,'2026-11-26 10:00:00','EN_CURSO',1,NULL,2,NULL),(2,'2026-11-27 10:00:00','EN_CURSO',3,NULL,1,2);
/*!40000 ALTER TABLE `partido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `partido_equipo`
--

DROP TABLE IF EXISTS `partido_equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `partido_equipo` (
  `id_partido` bigint NOT NULL,
  `id_equipo` bigint NOT NULL,
  `rol` enum('LOCAL','VISITANTE') COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_partido`,`rol`),
  UNIQUE KEY `uq_partido_equipo` (`id_partido`,`id_equipo`),
  KEY `fk_pe_equipo` (`id_equipo`),
  CONSTRAINT `fk_pe_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`) ON DELETE RESTRICT,
  CONSTRAINT `fk_pe_partido` FOREIGN KEY (`id_partido`) REFERENCES `partido` (`id_partido`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `partido_equipo`
--

LOCK TABLES `partido_equipo` WRITE;
/*!40000 ALTER TABLE `partido_equipo` DISABLE KEYS */;
INSERT INTO `partido_equipo` VALUES (1,1,'VISITANTE'),(2,1,'VISITANTE'),(1,2,'LOCAL'),(2,3,'LOCAL');
/*!40000 ALTER TABLE `partido_equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pelota`
--

DROP TABLE IF EXISTS `pelota`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pelota` (
  `id_pelota` bigint NOT NULL AUTO_INCREMENT,
  `referencia` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `marca` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_pelota`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pelota`
--

LOCK TABLES `pelota` WRITE;
/*!40000 ALTER TABLE `pelota` DISABLE KEYS */;
INSERT INTO `pelota` VALUES (1,'Pelota de 500g cuadrada','Quico internacional'),(2,'Pelota abelardo con 60 sensores','Exito'),(3,'Pelota de cuero de minecraft','Filuda');
/*!40000 ALTER TABLE `pelota` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posicion_espacial`
--

DROP TABLE IF EXISTS `posicion_espacial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posicion_espacial` (
  `id_posicion` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `id_partido` bigint DEFAULT NULL,
  `id_jugador` bigint DEFAULT NULL,
  `id_pelota` bigint DEFAULT NULL,
  `es_pelota` tinyint(1) NOT NULL DEFAULT '0',
  `x` decimal(8,4) DEFAULT NULL,
  `y` decimal(8,4) DEFAULT NULL,
  `timestamp` datetime(3) DEFAULT NULL,
  PRIMARY KEY (`id_posicion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posicion_espacial`
--

LOCK TABLES `posicion_espacial` WRITE;
/*!40000 ALTER TABLE `posicion_espacial` DISABLE KEYS */;
/*!40000 ALTER TABLE `posicion_espacial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `torneo`
--

DROP TABLE IF EXISTS `torneo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `torneo` (
  `id_torneo` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `estado` enum('INSCRIPCIONES_ABIERTAS','EN_CURSO','FINALIZADO','CANCELADO') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INSCRIPCIONES_ABIERTAS',
  `fecha_cierre_inscripciones` date DEFAULT NULL,
  `id_deporte` bigint NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_torneo`),
  KEY `fk_torneo_deporte` (`id_deporte`),
  CONSTRAINT `fk_torneo_deporte` FOREIGN KEY (`id_deporte`) REFERENCES `deporte` (`id_deporte`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_cierre_inscripciones` CHECK (((`fecha_cierre_inscripciones` is null) or (`fecha_inicio` is null) or (`fecha_cierre_inscripciones` <= `fecha_inicio`))),
  CONSTRAINT `chk_fechas_torneo` CHECK (((`fecha_fin` is null) or (`fecha_inicio` is null) or (`fecha_fin` >= `fecha_inicio`)))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `torneo`
--

LOCK TABLES `torneo` WRITE;
/*!40000 ALTER TABLE `torneo` DISABLE KEYS */;
INSERT INTO `torneo` VALUES (1,'Torneo en homenaje al chapecoense','2026-11-30','2026-12-24','INSCRIPCIONES_ABIERTAS','2026-11-28',1,1),(2,'Torneo del poder','2026-11-30','2026-12-24','INSCRIPCIONES_ABIERTAS','2026-11-28',6,1),(3,'Torneo mayor','2026-11-29','2026-11-30','INSCRIPCIONES_ABIERTAS','2026-11-27',3,1);
/*!40000 ALTER TABLE `torneo` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-04 18:50:43

-- Conversación privada entre exactamente dos aficionados.
-- id_aficionado_1 < id_aficionado_2 garantiza una sola conversación por par.
CREATE TABLE IF NOT EXISTS conversacion (
    id_conversacion  BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_aficionado_1  BIGINT   NOT NULL,
    id_aficionado_2  BIGINT   NOT NULL,
    fecha_creacion   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_conversacion_par UNIQUE (id_aficionado_1, id_aficionado_2),
    CONSTRAINT ck_conversacion_orden CHECK (id_aficionado_1 < id_aficionado_2),
    CONSTRAINT fk_conversacion_aficionado_1 FOREIGN KEY (id_aficionado_1)
        REFERENCES aficionado (id_aficionado) ON DELETE RESTRICT,
    CONSTRAINT fk_conversacion_aficionado_2 FOREIGN KEY (id_aficionado_2)
        REFERENCES aficionado (id_aficionado) ON DELETE RESTRICT
) ENGINE = InnoDB;

-- Historial de mensajes de texto (máximo 1000 caracteres, nunca vacíos).
CREATE TABLE IF NOT EXISTS mensaje (
    id_mensaje           BIGINT AUTO_INCREMENT PRIMARY KEY,
    id_conversacion      BIGINT       NOT NULL,
    id_aficionado_emisor BIGINT       NOT NULL,
    contenido            VARCHAR(1000) NOT NULL,
    fecha_envio          DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    leido                TINYINT(1)   NOT NULL DEFAULT 0,

    CONSTRAINT ck_mensaje_contenido CHECK (CHAR_LENGTH(TRIM(contenido)) > 0),
    CONSTRAINT fk_mensaje_conversacion FOREIGN KEY (id_conversacion)
        REFERENCES conversacion (id_conversacion) ON DELETE CASCADE,
    CONSTRAINT fk_mensaje_emisor FOREIGN KEY (id_aficionado_emisor)
        REFERENCES aficionado (id_aficionado) ON DELETE RESTRICT,
    INDEX idx_mensaje_conversacion_id (id_conversacion, id_mensaje)
) ENGINE = InnoDB;
