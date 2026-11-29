-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: pi_salao
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `agendamentos`
--

DROP TABLE IF EXISTS `agendamentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agendamentos` (
  `id_agendamento` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int NOT NULL,
  `id_servico` int NOT NULL,
  `data` date NOT NULL,
  `horario` time NOT NULL,
  PRIMARY KEY (`id_agendamento`),
  KEY `id_cliente` (`id_cliente`),
  KEY `id_servico` (`id_servico`),
  CONSTRAINT `agendamentos_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`),
  CONSTRAINT `agendamentos_ibfk_2` FOREIGN KEY (`id_servico`) REFERENCES `servicos` (`id_servico`)
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agendamentos`
--

LOCK TABLES `agendamentos` WRITE;
/*!40000 ALTER TABLE `agendamentos` DISABLE KEYS */;
INSERT INTO `agendamentos` VALUES (28,4,4,'2026-10-01','08:00:00'),(29,5,5,'2026-10-01','12:00:00'),(30,6,6,'2026-10-01','16:00:00'),(31,7,7,'2026-10-02','08:00:00'),(32,8,8,'2026-10-02','12:00:00'),(33,9,4,'2026-10-02','16:00:00'),(34,10,5,'2026-10-03','08:00:00'),(35,11,6,'2026-10-03','12:00:00'),(36,12,7,'2026-10-03','16:00:00'),(37,13,8,'2026-10-04','08:00:00'),(38,14,4,'2026-10-04','12:00:00'),(39,15,5,'2026-10-04','16:00:00'),(40,16,6,'2026-10-05','08:00:00'),(41,17,7,'2026-10-05','12:00:00'),(42,18,8,'2026-10-05','16:00:00'),(43,19,4,'2026-10-06','08:00:00'),(44,20,5,'2026-10-06','12:00:00'),(45,21,6,'2026-10-06','16:00:00'),(46,22,7,'2026-10-07','08:00:00'),(47,23,8,'2026-10-07','12:00:00'),(48,4,4,'2026-10-07','16:00:00'),(49,5,5,'2026-10-08','08:00:00'),(50,6,6,'2026-10-08','12:00:00'),(51,7,7,'2026-10-08','16:00:00'),(52,8,8,'2026-10-09','08:00:00'),(53,9,4,'2026-10-09','12:00:00'),(54,10,5,'2026-10-09','16:00:00'),(55,11,6,'2026-10-10','08:00:00'),(56,12,7,'2026-10-10','12:00:00'),(57,13,8,'2026-10-10','16:00:00'),(58,14,4,'2026-10-11','08:00:00'),(59,15,5,'2026-10-11','12:00:00'),(60,16,6,'2026-10-11','16:00:00'),(61,17,7,'2026-10-12','08:00:00'),(62,18,8,'2026-10-12','12:00:00'),(63,19,4,'2026-10-12','16:00:00'),(64,20,5,'2026-10-13','08:00:00'),(65,21,6,'2026-10-13','12:00:00'),(66,22,7,'2026-10-13','16:00:00'),(67,23,8,'2026-10-14','08:00:00'),(68,4,4,'2026-10-14','12:00:00'),(69,5,5,'2026-10-14','16:00:00'),(70,6,6,'2026-10-15','08:00:00'),(71,7,7,'2026-10-15','12:00:00'),(72,8,8,'2026-10-15','16:00:00'),(73,9,4,'2026-10-16','08:00:00'),(74,10,5,'2026-10-16','12:00:00'),(75,11,6,'2026-10-16','16:00:00'),(76,12,7,'2026-10-17','08:00:00'),(77,13,8,'2026-10-17','12:00:00'),(78,14,4,'2026-10-17','16:00:00'),(79,15,5,'2026-10-18','08:00:00'),(80,16,6,'2026-10-18','12:00:00'),(81,17,7,'2026-10-18','16:00:00'),(82,18,8,'2026-10-19','08:00:00'),(83,19,4,'2026-10-19','12:00:00'),(84,20,5,'2026-10-19','16:00:00'),(85,21,6,'2026-10-20','08:00:00'),(86,22,7,'2026-10-20','12:00:00'),(87,23,8,'2026-10-20','16:00:00'),(88,4,4,'2026-10-21','08:00:00'),(89,5,5,'2026-10-21','12:00:00'),(90,6,6,'2026-10-21','16:00:00'),(91,7,7,'2026-10-22','08:00:00'),(92,8,8,'2026-10-22','12:00:00'),(93,9,4,'2026-10-22','16:00:00'),(94,10,5,'2026-10-23','08:00:00'),(95,11,6,'2026-10-23','12:00:00'),(96,12,7,'2026-10-23','16:00:00'),(97,13,8,'2026-10-24','08:00:00'),(98,14,4,'2026-10-24','12:00:00'),(99,15,5,'2026-10-24','16:00:00'),(100,16,6,'2026-10-25','08:00:00'),(101,17,7,'2026-10-25','12:00:00'),(102,18,8,'2026-10-25','16:00:00'),(103,19,4,'2026-10-26','08:00:00'),(104,20,5,'2026-10-26','12:00:00'),(105,21,6,'2026-10-26','16:00:00'),(106,22,7,'2026-10-27','08:00:00'),(107,23,8,'2026-10-27','12:00:00');
/*!40000 ALTER TABLE `agendamentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (4,'Ana Silva','11990000001','ana@email.com'),(5,'Maria Oliveira','11990000002','maria@email.com'),(6,'Juliana Santos','11990000003','juliana@email.com'),(7,'Camila Souza','11990000004','camila@email.com'),(8,'Fernanda Lima','11990000005','fernanda@email.com'),(9,'Patricia Costa','11990000006','patricia@email.com'),(10,'Beatriz Almeida','11990000007','beatriz@email.com'),(11,'Larissa Pereira','11990000008','larissa@email.com'),(12,'Mariana Rocha','11990000009','mariana@email.com'),(13,'Amanda Ferreira','11990000010','amanda@email.com'),(14,'Carolina Gomes','11990000011','carolina@email.com'),(15,'Gabriela Martins','11990000012','gabriela@email.com'),(16,'Isabela Ribeiro','11990000013','isabela@email.com'),(17,'Leticia Carvalho','11990000014','leticia@email.com'),(18,'Rafaela Alves','11990000015','rafaela@email.com'),(19,'Bruna Mendes','11990000016','bruna@email.com'),(20,'Claudia Nunes','11990000017','claudia@email.com'),(21,'Renata Barros','11990000018','renata@email.com'),(22,'Daniela Cardoso','11990000019','daniela@email.com'),(23,'Priscila Moreira','11990000020','priscila@email.com');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicos`
--

DROP TABLE IF EXISTS `servicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicos` (
  `id_servico` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `preco` decimal(10,2) NOT NULL,
  `duracao` int NOT NULL,
  PRIMARY KEY (`id_servico`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicos`
--

LOCK TABLES `servicos` WRITE;
/*!40000 ALTER TABLE `servicos` DISABLE KEYS */;
INSERT INTO `servicos` VALUES (4,'Corte de Cabelo',60.00,40),(5,'Escova',50.00,40),(6,'Progressiva',180.00,180),(7,'Hidratacao',80.00,60),(8,'Coloracao',150.00,120);
/*!40000 ALTER TABLE `servicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_agendamentos_bi`
--

DROP TABLE IF EXISTS `vw_agendamentos_bi`;
/*!50001 DROP VIEW IF EXISTS `vw_agendamentos_bi`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_agendamentos_bi` AS SELECT 
 1 AS `id_agendamento`,
 1 AS `data`,
 1 AS `horario`,
 1 AS `cliente`,
 1 AS `telefone`,
 1 AS `servico`,
 1 AS `preco`,
 1 AS `duracao`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `vw_agendamentos_bi`
--

/*!50001 DROP VIEW IF EXISTS `vw_agendamentos_bi`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_agendamentos_bi` AS select `a`.`id_agendamento` AS `id_agendamento`,`a`.`data` AS `data`,`a`.`horario` AS `horario`,`c`.`nome` AS `cliente`,`c`.`telefone` AS `telefone`,`s`.`nome` AS `servico`,`s`.`preco` AS `preco`,`s`.`duracao` AS `duracao` from ((`agendamentos` `a` join `clientes` `c` on((`a`.`id_cliente` = `c`.`id_cliente`))) join `servicos` `s` on((`a`.`id_servico` = `s`.`id_servico`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-26 23:52:30
