CREATE DATABASE  IF NOT EXISTS `gestaoeventos_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `gestaoeventos_db`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: gestaoeventos_db
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `evento_orador`
--

DROP TABLE IF EXISTS `evento_orador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento_orador` (
  `id_evento` int(11) NOT NULL,
  `id_orador` int(11) NOT NULL,
  PRIMARY KEY (`id_evento`,`id_orador`),
  KEY `id_orador` (`id_orador`),
  CONSTRAINT `evento_orador_ibfk_1` FOREIGN KEY (`id_evento`) REFERENCES `eventos` (`id_evento`),
  CONSTRAINT `evento_orador_ibfk_2` FOREIGN KEY (`id_orador`) REFERENCES `oradores` (`id_orador`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento_orador`
--

LOCK TABLES `evento_orador` WRITE;
/*!40000 ALTER TABLE `evento_orador` DISABLE KEYS */;
INSERT INTO `evento_orador` VALUES (1,1),(1,2),(2,1),(3,1),(3,4),(4,5),(4,6),(5,10);
/*!40000 ALTER TABLE `evento_orador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventos`
--

DROP TABLE IF EXISTS `eventos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventos` (
  `id_evento` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `local` varchar(100) NOT NULL,
  `data_inicio` datetime NOT NULL,
  `data_fim` datetime NOT NULL,
  `capacidade` int(11) NOT NULL,
  `preco_inscricao` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_evento`),
  CONSTRAINT `chk_capacidade` CHECK (`capacidade` > 0),
  CONSTRAINT `chk_datas` CHECK (`data_fim` > `data_inicio`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos`
--

LOCK TABLES `eventos` WRITE;
/*!40000 ALTER TABLE `eventos` DISABLE KEYS */;
INSERT INTO `eventos` VALUES (1,'Conferência de Tecnologia do Uíge','Auditório nº02 ISP-Uige','2026-05-10 08:00:00','2026-05-12 18:00:00',300,5000.00),(2,'Workshop de Flutter Avançado','Pavilhão de Engenharia Informática','2026-06-15 09:00:00','2026-06-15 17:00:00',50,2500.00),(3,'Simpósio de Redes de Computadores','Auditório nº01 ISP-Uige','2026-07-20 10:00:00','2026-07-21 16:00:00',100,3000.00),(4,'Fórum de Cibersegurança','Cine Ginásio','2026-08-05 08:30:00','2026-08-05 15:30:00',150,0.00),(5,'Jornadas de Inteligência Artificial','Auditório nº02 ISP-Uige','2026-09-12 09:00:00','2026-09-14 18:00:00',200,4500.00);
/*!40000 ALTER TABLE `eventos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inscricoes`
--

DROP TABLE IF EXISTS `inscricoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscricoes` (
  `id_inscricao` int(11) NOT NULL AUTO_INCREMENT,
  `id_evento` int(11) NOT NULL,
  `id_participante` int(11) NOT NULL,
  `data_inscricao` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_inscricao`),
  UNIQUE KEY `id_evento` (`id_evento`,`id_participante`),
  KEY `id_participante` (`id_participante`),
  CONSTRAINT `inscricoes_ibfk_1` FOREIGN KEY (`id_evento`) REFERENCES `eventos` (`id_evento`),
  CONSTRAINT `inscricoes_ibfk_2` FOREIGN KEY (`id_participante`) REFERENCES `participantes` (`id_participante`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscricoes`
--

LOCK TABLES `inscricoes` WRITE;
/*!40000 ALTER TABLE `inscricoes` DISABLE KEYS */;
INSERT INTO `inscricoes` VALUES (61,1,51,'2026-04-02 19:19:11'),(62,1,52,'2026-04-02 19:19:11'),(63,1,53,'2026-04-02 19:19:11'),(64,1,54,'2026-04-02 19:19:11'),(65,1,55,'2026-04-02 19:19:11'),(66,1,56,'2026-04-02 19:19:11'),(67,2,57,'2026-04-02 19:19:11'),(68,2,58,'2026-04-02 19:19:11'),(69,2,59,'2026-04-02 19:19:11'),(70,2,60,'2026-04-02 19:19:11'),(71,2,61,'2026-04-02 19:19:11'),(72,2,62,'2026-04-02 19:19:11'),(73,3,63,'2026-04-02 19:19:11'),(74,3,64,'2026-04-02 19:19:11'),(75,3,65,'2026-04-02 19:19:11'),(76,3,66,'2026-04-02 19:19:11'),(77,3,67,'2026-04-02 19:19:11'),(78,3,68,'2026-04-02 19:19:11'),(79,4,69,'2026-04-02 19:19:11'),(80,4,70,'2026-04-02 19:19:11'),(81,4,71,'2026-04-02 19:19:11'),(82,4,72,'2026-04-02 19:19:11'),(83,4,73,'2026-04-02 19:19:11'),(84,4,74,'2026-04-02 19:19:11'),(85,5,75,'2026-04-02 19:19:11'),(86,5,51,'2026-04-02 19:19:11'),(87,5,52,'2026-04-02 19:19:11'),(88,5,53,'2026-04-02 19:19:11'),(89,5,54,'2026-04-02 19:19:11'),(90,5,55,'2026-04-02 19:19:11');
/*!40000 ALTER TABLE `inscricoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oradores`
--

DROP TABLE IF EXISTS `oradores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oradores` (
  `id_orador` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `especialidade` varchar(100) NOT NULL,
  `biografia` text DEFAULT NULL,
  PRIMARY KEY (`id_orador`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oradores`
--

LOCK TABLES `oradores` WRITE;
/*!40000 ALTER TABLE `oradores` DISABLE KEYS */;
INSERT INTO `oradores` VALUES (1,'João José','Desenvolvimento Mobile','Especialista em Dart.'),(2,'Pedro Bengui','Base de Dados','Consultor SQL.'),(3,'Ariel Manuel','Segurança Ofensiva','Analista de Sistemas.'),(4,'Matondo Kuanzambi','Infraestrutura de Redes','Engenheiro de Redes.'),(5,'Francisco Figueiredo','Engenharia de Software','Arquiteto de Dados.'),(6,'Jozz Silva','Desenvolvimento Web','Fullstack Developer.'),(7,'Matondo Samuel','Criptografia','Especialista em IA.'),(8,'Nzongo Manuel','Gestão de Projetos','Project Manager.'),(9,'Nkanga Pedro','Análise de Negócio','Business Analyst.'),(10,'Moyo Kanivengidio','SGBD','Mestre em Informática.');
/*!40000 ALTER TABLE `oradores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `participantes`
--

DROP TABLE IF EXISTS `participantes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `participantes` (
  `id_participante` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `contato` int(9) NOT NULL,
  `instituicao` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id_participante`),
  UNIQUE KEY `contato` (`contato`)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `participantes`
--

LOCK TABLES `participantes` WRITE;
/*!40000 ALTER TABLE `participantes` DISABLE KEYS */;
INSERT INTO `participantes` VALUES (51,'Arnano Makiesse',935784641,'UNIKIVI'),(52,'Ana Paula',954250247,'ISPPU'),(53,'Arnaldo Santos',925684759,'F.E'),(54,'Kumbi Domingos',935705841,'UNIKIVI'),(55,'Ilda Fineza',924250247,'NZENZU'),(56,'Isabel Jorge',925677759,'UAN'),(57,'Rorona Zoro',938785641,'One Piece'),(58,'Freddy Catraio',954980247,'ISCED'),(59,'Vademiro Manuel',920684759,'ISCED'),(60,'Ntinani Capela',935785841,'Cor Mariae'),(61,'Miranda Mateus',924250147,'NZENZU'),(62,'Emanuel Braúlio',925637759,'ITS-Uige'),(63,'Mano António Tamba',935785611,'UNIKIVI'),(64,'SIlvia Carolina',944250247,'ISPPU'),(65,'Santos Jorge',925654759,'F.E'),(66,'Naruto Jozz',935785861,'UNIKIVI'),(67,'Samuel Kaluma',934200247,'IPS'),(68,'Monkey D. Luffy',928677759,'One Piece'),(69,'Rorona Zoro',938785343,'One Piece'),(70,'Ussop Pinóquio',971980247,'ISCED'),(71,'Garcia Fernando',920984759,'ISCED'),(72,'Madre Adelina',935785848,'Cor Mariae'),(73,'Mateus Sousa',944250147,'NZENZU'),(74,'Melody Manuel da Silva',925637959,'Dysney'),(75,'Beatriz Jorge',975252778,'UNIKIVI');
/*!40000 ALTER TABLE `participantes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessoes`
--

DROP TABLE IF EXISTS `sessoes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessoes` (
  `id_sessao` int(11) NOT NULL AUTO_INCREMENT,
  `id_evento` int(11) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `data_hora` datetime NOT NULL,
  `sala` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_sessao`),
  KEY `id_evento` (`id_evento`),
  CONSTRAINT `sessoes_ibfk_1` FOREIGN KEY (`id_evento`) REFERENCES `eventos` (`id_evento`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessoes`
--

LOCK TABLES `sessoes` WRITE;
/*!40000 ALTER TABLE `sessoes` DISABLE KEYS */;
INSERT INTO `sessoes` VALUES (1,1,'Abertura e Painel de Inovação','2026-05-10 09:00:00','Auditório nº02 ISP-Uige'),(2,1,'Workshop: Segurança em Redes','2026-05-10 14:00:00','Pavilhão de Engenharia Informática'),(3,2,'Introdução ao Dart','2026-06-15 09:30:00','Auditório nº01 ISP-Uige'),(4,2,'Construindo Layouts com Flutter','2026-06-15 13:30:00','Auditório nº01 ISP-Uige'),(5,3,'Protocolos de Roteamento','2026-07-20 10:00:00','Cine Ginásio'),(6,3,'Configuração de Switchs L3','2026-07-21 11:00:00','Cine Ginásio'),(7,4,'Desafio Hackathon: Ideação','2026-08-05 09:00:00','Cine Ginásio'),(8,4,'Pitch Final e Premiação','2026-08-05 15:00:00','CAuditório nº02 ISP-Uige'),(9,5,'IA na Educação: O Futuro','2026-09-12 09:00:00','Auditório nº02 ISP-Uige');
/*!40000 ALTER TABLE `sessoes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'gestaoeventos_db'
--

--
-- Dumping routines for database 'gestaoeventos_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-03  8:55:05
