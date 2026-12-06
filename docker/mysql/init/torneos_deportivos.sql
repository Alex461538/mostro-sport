CREATE DATABASE IF NOT EXISTS torneos_deportivos
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE torneos_deportivos;

-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: ms_negocio_deportes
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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `posicion_espacial`
--

DROP TABLE IF EXISTS `posicion_espacial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posicion_espacial` (
  `id_posicion` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id_posicion`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
  PRIMARY KEY (`id_metodo_pago`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
  PRIMARY KEY (`id_metodo_aficionado`),
  UNIQUE KEY `uq_metodo_aficionado` (`id_metodo_aficionado`,`id_aficionado`),
  KEY `fk_mpa_aficionado` (`id_aficionado`),
  KEY `fk_mpa_metodo` (`id_metodo_pago`),
  CONSTRAINT `fk_mpa_aficionado` FOREIGN KEY (`id_aficionado`) REFERENCES `aficionado` (`id_aficionado`) ON DELETE CASCADE,
  CONSTRAINT `fk_mpa_metodo` FOREIGN KEY (`id_metodo_pago`) REFERENCES `metodo_pago` (`id_metodo_pago`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `conversacion`
--

DROP TABLE IF EXISTS `conversacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conversacion` (
  `id_conversacion` bigint NOT NULL AUTO_INCREMENT,
  `id_aficionado_1` bigint NOT NULL,
  `id_aficionado_2` bigint NOT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_conversacion`),
  UNIQUE KEY `uq_conversacion_par` (`id_aficionado_1`,`id_aficionado_2`),
  KEY `fk_conversacion_aficionado_2` (`id_aficionado_2`),
  CONSTRAINT `fk_conversacion_aficionado_1` FOREIGN KEY (`id_aficionado_1`) REFERENCES `aficionado` (`id_aficionado`) ON DELETE RESTRICT,
  CONSTRAINT `fk_conversacion_aficionado_2` FOREIGN KEY (`id_aficionado_2`) REFERENCES `aficionado` (`id_aficionado`) ON DELETE RESTRICT,
  CONSTRAINT `ck_conversacion_orden` CHECK ((`id_aficionado_1` < `id_aficionado_2`))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mensaje`
--

DROP TABLE IF EXISTS `mensaje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mensaje` (
  `id_mensaje` bigint NOT NULL AUTO_INCREMENT,
  `id_conversacion` bigint NOT NULL,
  `id_aficionado_emisor` bigint NOT NULL,
  `contenido` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_envio` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `leido` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_mensaje`),
  KEY `fk_mensaje_emisor` (`id_aficionado_emisor`),
  KEY `idx_mensaje_conversacion_id` (`id_conversacion`,`id_mensaje`),
  CONSTRAINT `fk_mensaje_conversacion` FOREIGN KEY (`id_conversacion`) REFERENCES `conversacion` (`id_conversacion`) ON DELETE CASCADE,
  CONSTRAINT `fk_mensaje_emisor` FOREIGN KEY (`id_aficionado_emisor`) REFERENCES `aficionado` (`id_aficionado`) ON DELETE RESTRICT,
  CONSTRAINT `ck_mensaje_contenido` CHECK ((char_length(trim(`contenido`)) > 0))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
-- Host: localhost    Database: ms_negocio_deportes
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
-- Dumping data for table `deporte`
--

LOCK TABLES `deporte` WRITE;
/*!40000 ALTER TABLE `deporte` DISABLE KEYS */;
INSERT INTO `deporte` VALUES (1,'Fútbol','Deporte de conjunto con balón, 11 vs 11',NULL,1),(2,'Fútbol 11','Fútbol tradicional en campo de césped',1,1),(3,'Fútbol Sala','Fútbol en cancha cubierta, 5 vs 5',1,1),(4,'Baloncesto','Baloncesto 5 vs 5',NULL,1),(5,'Voleibol','Voleibol de sala 6 vs 6',NULL,1),(6,'Tenis de Mesa','Deporte de raqueta (descontinuado en la liga)',NULL,0);
/*!40000 ALTER TABLE `deporte` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `equipo`
--

LOCK TABLES `equipo` WRITE;
/*!40000 ALTER TABLE `equipo` DISABLE KEYS */;
INSERT INTO `equipo` VALUES (1,'Real Mostro FC','MASCULINO','2020-01-15',1),(2,'Atlético Metropolitano','MASCULINO','2019-05-20',1),(3,'Titanes del Valle','MASCULINO','2021-08-10',1),(4,'Halcones del Norte','MASCULINO','2022-03-01',1),(5,'Amazonas FC','FEMENINO','2021-02-14',1),(6,'Tigresas Ucaldas','FEMENINO','2023-06-30',1),(7,'Deportivo Mixto Caldas','MIXTO','2022-09-09',1),(8,'Club Veteranos 80','MASCULINO','2015-11-01',0),(9,'FC BARCELONA','MASCULINO','2024-06-14',1),(10,'REAL MADRID','MIXTO','2021-02-18',1);
/*!40000 ALTER TABLE `equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `equipo_deporte`
--

LOCK TABLES `equipo_deporte` WRITE;
/*!40000 ALTER TABLE `equipo_deporte` DISABLE KEYS */;
INSERT INTO `equipo_deporte` VALUES (1,2),(2,2),(3,2),(4,2),(5,2),(6,2),(8,2),(10,2),(5,3),(6,3),(7,3),(7,5);
/*!40000 ALTER TABLE `equipo_deporte` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `jugador`
--

LOCK TABLES `jugador` WRITE;
/*!40000 ALTER TABLE `jugador` DISABLE KEYS */;
INSERT INTO `jugador` VALUES (1,'Carlos','Valderrama','1001001001','1995-09-02',4,1),(2,'Radamel','Falcao','1001001002','1996-02-10',6,1),(3,'David','Ospina','1001001003','1994-08-31',1,1),(4,'Mario','Yepes','1001001004','1993-01-13',2,1),(5,'James','Rodríguez','1001001005','1997-07-12',4,1),(6,'Luis','Díaz','1001001006','1998-01-13',5,1),(7,'Juan','Cuadrado','1001001007','1995-05-26',3,1),(8,'Yerry','Mina','1001001008','1996-09-23',2,1),(9,'Camilo','Vargas','1001001009','1992-03-09',1,1),(10,'Jhon','Córdoba','1001001010','1999-05-11',6,1),(11,'Daniel','Muñoz','1001001011','1996-05-26',3,1),(12,'Jefferson','Lerma','1001001012','1994-10-25',4,1),(13,'Linda','Caicedo','1001001013','2005-02-23',6,1),(14,'Catalina','Usme','1001001014','1989-12-25',6,1),(15,'Natalia','Giraldo','1001001015','1998-04-17',4,1),(16,'Manuela','Vanegas','1001001016','2000-08-02',1,1),(17,'Sofía','Ramírez','1001001017','2001-11-30',2,1),(18,'Andrés','Ocampo','1001001018','1999-07-07',8,1),(19,'Felipe','Marín','1001001019','1997-01-19',7,1),(20,'Pedro','Retirado','1001001020','1980-06-06',2,0),(21,'Lionel','Messi','10234567','1987-07-24',5,1),(22,'Vinicius','Junior','24879659','2002-08-02',5,1);
/*!40000 ALTER TABLE `jugador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `equipo_jugador`
--

LOCK TABLES `equipo_jugador` WRITE;
/*!40000 ALTER TABLE `equipo_jugador` DISABLE KEYS */;
INSERT INTO `equipo_jugador` VALUES (1,1,1,'2023-01-01',NULL),(2,1,2,'2023-01-01',NULL),(3,1,3,'2023-01-01',NULL),(4,1,4,'2023-01-01',NULL),(5,1,9,'2024-02-01',NULL),(6,2,5,'2023-01-01',NULL),(7,2,6,'2023-01-01',NULL),(8,2,7,'2023-01-01',NULL),(9,2,8,'2023-01-01',NULL),(10,3,10,'2024-01-15',NULL),(11,3,11,'2024-01-15',NULL),(12,3,12,'2024-01-15',NULL),(13,4,7,'2021-01-01','2022-12-31'),(14,4,12,'2022-01-01','2023-12-31'),(15,5,13,'2023-03-01',NULL),(16,5,14,'2023-03-01','2026-11-24'),(17,6,15,'2024-03-01',NULL),(18,6,16,'2024-03-01',NULL),(19,6,17,'2024-03-01',NULL),(20,7,18,'2024-05-01',NULL),(21,7,19,'2024-05-01',NULL),(22,8,20,'2015-11-01','2020-12-31'),(23,5,21,'2026-11-17','2028-06-24'),(24,5,11,'2026-06-24','2030-02-24'),(25,10,2,'2026-11-04','2029-07-24');
/*!40000 ALTER TABLE `equipo_jugador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `posicion_espacial`
--

LOCK TABLES `posicion_espacial` WRITE;
/*!40000 ALTER TABLE `posicion_espacial` DISABLE KEYS */;
INSERT INTO `posicion_espacial` VALUES (1,'Portero','Guardameta responsable del arco'),(2,'Defensa Central','Zaguero líder de la línea defensiva'),(3,'Lateral','Defensa por banda con proyección ofensiva'),(4,'Mediocampista','Volante creador de juego y distribución'),(5,'Extremo','Atacante por banda'),(6,'Delantero Centro','Atacante goleador de área'),(7,'Base','Armador de juego en baloncesto'),(8,'Pívot','Jugador interior en baloncesto');
/*!40000 ALTER TABLE `posicion_espacial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `habilidad`
--

LOCK TABLES `habilidad` WRITE;
/*!40000 ALTER TABLE `habilidad` DISABLE KEYS */;
INSERT INTO `habilidad` VALUES (1,'Tiro con Chanfle','Remates curvados de media y larga distancia'),(2,'Visión de Juego','Precisión en pases filtrados y cambios de frente'),(3,'Regate Corto','Eludir defensores en espacios reducidos'),(4,'Velocidad Explosiva','Gran aceleración en contragolpes'),(5,'Atajadas Reflejas','Reacción inmediata bajo los tres palos'),(6,'Juego Aéreo','Dominio del cabezazo en balón parado'),(7,'Marca Personal','Anticipación y marca al hombre'),(8,'Tiro Libre','Especialista en balón parado directo');
/*!40000 ALTER TABLE `habilidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `habilidad_jugador`
--

LOCK TABLES `habilidad_jugador` WRITE;
/*!40000 ALTER TABLE `habilidad_jugador` DISABLE KEYS */;
INSERT INTO `habilidad_jugador` VALUES (2,1),(5,1),(14,1),(1,2),(5,2),(8,2),(15,2),(1,3),(6,3),(7,3),(13,3),(2,4),(6,4),(10,4),(13,4),(3,5),(9,5),(16,5),(2,6),(4,6),(8,6),(10,6),(4,7),(8,7),(17,7),(1,8),(5,8);
/*!40000 ALTER TABLE `habilidad_jugador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `torneo`
--

LOCK TABLES `torneo` WRITE;
/*!40000 ALTER TABLE `torneo` DISABLE KEYS */;
INSERT INTO `torneo` VALUES (1,'champions league','2026-11-26','2026-12-30','INSCRIPCIONES_ABIERTAS','2026-11-25',2,1),(3,'Copa Mostro 2026','2026-12-01','2026-12-30','INSCRIPCIONES_ABIERTAS','2026-11-30',2,1);
/*!40000 ALTER TABLE `torneo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `fase`
--

LOCK TABLES `fase` WRITE;
/*!40000 ALTER TABLE `fase` DISABLE KEYS */;
INSERT INTO `fase` VALUES (1,'Fase de grupos','GRUPO',1,1),(2,'Fase final','FINAL',2,1);
/*!40000 ALTER TABLE `fase` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `grupo`
--

LOCK TABLES `grupo` WRITE;
/*!40000 ALTER TABLE `grupo` DISABLE KEYS */;
INSERT INTO `grupo` VALUES (1,1,'Grupo A'),(2,1,'Grupo B');
/*!40000 ALTER TABLE `grupo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `fase_final`
--

LOCK TABLES `fase_final` WRITE;
/*!40000 ALTER TABLE `fase_final` DISABLE KEYS */;
INSERT INTO `fase_final` VALUES (2,'SEMIFINAL');
/*!40000 ALTER TABLE `fase_final` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `grupo_equipo`
--

LOCK TABLES `grupo_equipo` WRITE;
/*!40000 ALTER TABLE `grupo_equipo` DISABLE KEYS */;
INSERT INTO `grupo_equipo` VALUES (1,1,1),(1,1,2),(2,1,3),(2,1,4);
/*!40000 ALTER TABLE `grupo_equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `inscripcion`
--

LOCK TABLES `inscripcion` WRITE;
/*!40000 ALTER TABLE `inscripcion` DISABLE KEYS */;
INSERT INTO `inscripcion` VALUES (1,1,1,'2026-11-20','ACTIVA'),(2,1,2,'2026-11-20','ACTIVA'),(3,1,3,'2026-11-21','ACTIVA'),(4,1,4,'2026-11-21','ACTIVA'),(5,3,4,'2026-11-24','INSCRITO'),(6,3,3,'2026-11-24','INSCRITO'),(7,3,1,'2026-11-24','INSCRITO'),(8,1,5,'2026-11-24','INSCRITO'),(9,1,10,'2026-11-24','INSCRITO'),(10,1,6,'2026-11-24','INSCRITO');
/*!40000 ALTER TABLE `inscripcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `escenario`
--

LOCK TABLES `escenario` WRITE;
/*!40000 ALTER TABLE `escenario` DISABLE KEYS */;
INSERT INTO `escenario` VALUES (1,'Complejo Deportivo Palogrande','Cra 23 # 65-00, Manizales',NULL,1),(2,'Estadio Palogrande','Cra 23 # 65-00, Manizales',1,1),(3,'Coliseo Menor Palogrande','Cra 23 # 65-00, Manizales',1,1),(4,'Estadio Metropolitano Mostro','Av. Deportiva 123, Sector Norte',NULL,1),(5,'Coliseo El Campín','Calle 57 con Cra 30, Bogotá',NULL,1),(6,'Cancha Sintética La Enea','Km 5 Vía al Magdalena, Manizales',NULL,0);
/*!40000 ALTER TABLE `escenario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `escenario_torneo`
--

LOCK TABLES `escenario_torneo` WRITE;
/*!40000 ALTER TABLE `escenario_torneo` DISABLE KEYS */;
INSERT INTO `escenario_torneo` VALUES (2,1),(3,1),(5,1),(2,3);
/*!40000 ALTER TABLE `escenario_torneo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `localidad`
--

LOCK TABLES `localidad` WRITE;
/*!40000 ALTER TABLE `localidad` DISABLE KEYS */;
INSERT INTO `localidad` VALUES (1,'Occidental VIP',500,2),(2,'Oriental Preferencial',2000,2),(3,'Norte Popular',3500,2),(4,'Sur Popular',3500,2),(5,'Platea Coliseo Menor',800,3),(6,'Tribuna General Menor',1500,3),(7,'Occidental Metropolitano',1200,4),(8,'Oriental Metropolitano',2500,4),(9,'Platea Principal',1200,5),(10,'Gradería Alta',2000,5);
/*!40000 ALTER TABLE `localidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `pelota`
--

LOCK TABLES `pelota` WRITE;
/*!40000 ALTER TABLE `pelota` DISABLE KEYS */;
INSERT INTO `pelota` VALUES (1,'Al Rihla Pro 2026','Adidas'),(2,'Flight FIFA Pro','Nike'),(3,'BG5000','Molten'),(4,'Mikasa V200W','Mikasa'),(5,'Strike Sala 62','Golty');
/*!40000 ALTER TABLE `pelota` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `partido`
--

LOCK TABLES `partido` WRITE;
/*!40000 ALTER TABLE `partido` DISABLE KEYS */;
INSERT INTO `partido` VALUES (1,'2026-11-24 02:45:00','PROGRAMADO',1,NULL,2,1),(2,'2026-11-26 04:00:00','FINALIZADO',3,NULL,1,3),(3,'2026-11-30 00:00:00','FINALIZADO',1,1,2,5),(4,'2026-11-24 17:10:00','FINALIZADO',3,NULL,4,4);
/*!40000 ALTER TABLE `partido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `partido_equipo`
--

LOCK TABLES `partido_equipo` WRITE;
/*!40000 ALTER TABLE `partido_equipo` DISABLE KEYS */;
INSERT INTO `partido_equipo` VALUES (1,1,'LOCAL'),(3,1,'LOCAL'),(2,3,'LOCAL'),(2,4,'VISITANTE'),(1,9,'VISITANTE'),(3,9,'VISITANTE'),(4,9,'LOCAL'),(4,10,'VISITANTE');
/*!40000 ALTER TABLE `partido_equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `anotacion`
--

LOCK TABLES `anotacion` WRITE;
/*!40000 ALTER TABLE `anotacion` DISABLE KEYS */;
INSERT INTO `anotacion` VALUES (1,20,'Gol',3,9),(2,20,'Gol',3,18),(3,30,'Gol',2,10);
/*!40000 ALTER TABLE `anotacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `metodo_pago`
--

LOCK TABLES `metodo_pago` WRITE;
/*!40000 ALTER TABLE `metodo_pago` DISABLE KEYS */;
INSERT INTO `metodo_pago` VALUES (1,'Tarjeta de Crédito','Visa / Mastercard mediante pasarela bancaria'),(2,'Tarjeta Débito','Débito directo a cuenta'),(3,'Nequi','Billetera digital móvil'),(4,'PSE','Pago de servicios electrónicos bancarios'),(5,'Daviplata','Billetera digital Davivienda');
/*!40000 ALTER TABLE `metodo_pago` ENABLE KEYS */;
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
