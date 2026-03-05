CREATE DATABASE IF NOT EXISTS guest8;

USE guest8;

-- MySQL dump 10.13  Distrib 8.0.31, for Win64 (x86_64)
--
-- Host: localhost    Database: guest8
-- ------------------------------------------------------
-- Server version	8.0.31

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
-- Dumping data for table `concelho`
--

LOCK TABLES `concelho` WRITE;
/*!40000 ALTER TABLE `concelho` DISABLE KEYS */;
INSERT INTO `concelho` VALUES ('Z2','Povoa de Varzim'),('Z2','Vila do Conde'),('Z3','Vila do Conde'),('Z4','Maia'),('Z5','Matosinhos'),('Z6','Maia'),('Z6','Porto'),('Z6','Gondomar'),('Z6','Vila Nova de Gaia');
/*!40000 ALTER TABLE `concelho` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `inclui`
--

LOCK TABLES `inclui` WRITE;
/*!40000 ALTER TABLE `inclui` DISABLE KEYS */;
INSERT INTO `inclui` VALUES ('E','Aeroporto'),('D','Aliados'),('B','Alto de Pega'),('C','Araujo'),('B','Arvore'),('B','Azurara'),('F','Baguim'),('A','Bolhao'),('B','Bolhao'),('C','Bolhao'),('E','Bolhao'),('F','Bolhao'),('E','Botica'),('A','Brito Capelo'),('D','Camara Gaia'),('A','Camara Matosinhos'),('F','Campainha'),('A','Campanha'),('B','Campanha'),('C','Campanha'),('E','Campanha'),('F','Campanha'),('A','Campo 24 de Agosto'),('B','Campo 24 de Agosto'),('C','Campo 24 de Agosto'),('E','Campo 24 de Agosto'),('F','Campo 24 de Agosto'),('C','Candido dos Reis'),('A','Carolina Michaelis'),('B','Carolina Michaelis'),('C','Carolina Michaelis'),('E','Carolina Michaelis'),('F','Carolina Michaelis'),('F','Carreira'),('A','Casa da Musica'),('B','Casa da Musica'),('C','Casa da Musica'),('E','Casa da Musica'),('F','Casa da Musica'),('C','Castelo da Maia'),('D','Combatentes'),('F','Contumil'),('B','Crestins'),('E','Crestins'),('C','Custio'),('B','Custoias'),('E','Custoias'),('D','D.Joao II'),('B','Espaco Natureza'),('B','Esposade'),('E','Esposade'),('A','Estadio do Dragao'),('B','Estadio do Dragao'),('E','Estadio do Dragao'),('F','Estadio do Dragao'),('A','Estadio do Mar'),('F','Fanzeres'),('D','Faria Guimaraes'),('B','Fonte do Cuco'),('C','Fonte do Cuco'),('E','Fonte do Cuco'),('C','Forum Maia'),('A','Francos'),('B','Francos'),('C','Francos'),('E','Francos'),('F','Francos'),('D','General Torres'),('A','Heroismo'),('B','Heroismo'),('C','Heroismo'),('E','Heroismo'),('F','Heroismo'),('D','Hospital Sao Joao'),('D','IPO'),('C','ISMAI'),('D','Jardim do Morro'),('D','Joao de Deus'),('A','Lapa'),('B','Lapa'),('C','Lapa'),('E','Lapa'),('F','Lapa'),('F','Levada'),('B','Lidador'),('C','Mandim'),('D','Marques'),('A','Matosinhos Sul'),('A','Mercado'),('B','Mindelo'),('B','Modivas Centro'),('B','Modivas Sul'),('F','Nasoni'),('F','Nau Vitoria'),('C','Parque Maia'),('A','Parque Real'),('B','Pedras Rubras'),('A','Pedro Hispano'),('C','Pias'),('D','Polo Universitario'),('B','Portas Fronhas'),('B','Povoa de Varzim'),('A','Ramalde'),('B','Ramalde'),('C','Ramalde'),('E','Ramalde'),('F','Ramalde'),('F','Rio Tinto'),('D','Salgueiros'),('B','Santa Clara'),('D','Santo Ovidio'),('D','Sao Bento'),('B','Sao Bras'),('A','Senhor de Matosinhos'),('A','Senhora da Hora'),('B','Senhora da Hora'),('C','Senhora da Hora'),('E','Senhora da Hora'),('F','Senhora da Hora'),('A','Sete Bicas'),('B','Sete Bicas'),('C','Sete Bicas'),('E','Sete Bicas'),('F','Sete Bicas'),('A','Trindade'),('B','Trindade'),('C','Trindade'),('D','Trindade'),('E','Trindade'),('F','Trindade'),('B','Varziela'),('A','Vasco da Gama'),('B','VC Fashion Outlet/Modivas'),('F','Venda Nova'),('B','Verdes'),('E','Verdes'),('A','Via Rapida/Viso'),('B','Via Rapida/Viso'),('C','Via Rapida/Viso'),('E','Via Rapida/Viso'),('F','Via Rapida/Viso'),('B','Vila do Conde'),('B','Vilar do Pinheiro'),('C','Zona Industrial');
/*!40000 ALTER TABLE `inclui` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `linha`
--

LOCK TABLES `linha` WRITE;
/*!40000 ALTER TABLE `linha` DISABLE KEYS */;
INSERT INTO `linha` VALUES ('A','Estadio do Dragao-Senhor de Matosinhos','Azul','06:00:00-01:00:00',15.6,23),('B','Estadio do Dragao-Povoa de Varzim','Vermelha','06:00:00-01:00:00',33.6,35),('C','Campanha-ISMAI','Verde','06:00:00-01:00:00',15.5,24),('D','Hospital Sao Joao-Santo Ovidio','Amarela','06:00:00-01:00:00',19.6,16),('E','Estadio do Dragao-Aeroporto','Roxo','06:00:00-01:00:00',9.2,21),('F','Fanzeres-Senhora da Hora','Laranja','06:00:00-01:00:00',16.7,24);
/*!40000 ALTER TABLE `linha` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `para`
--

LOCK TABLES `para` WRITE;
/*!40000 ALTER TABLE `para` DISABLE KEYS */;
INSERT INTO `para` VALUES
('Estadio do Dragao', 1 ,'06:04'),('Campanha', 1 ,'06:06'),('Heroismo', 1 ,'06:08'),('Campo 24 de Agosto', 1 ,'06:10'),('Bolhao', 1 ,'06:11'),('Trindade', 1 ,'06:12'),('Lapa', 1 ,'06:15'),('Carolina Michaelis', 1 ,'06:16'),('Casa da Musica', 1, '06:17'),('Francos', 1 ,'06:19'),('Ramalde', 1 ,'06:21'),('Via Rapida/Viso', 1 ,'06:23'),('Sete Bicas', 1 ,'06:24'),('Senhora da Hora', 1 ,'06:26'),('Vasco da Gama', 1 ,'06:29'),('Estadio do Mar', 1 ,'06:31'),('Pedro Hispano', 1 ,'06:33'),('Parque Real', 1 ,'06:35'),('Camara Matosinhos', 1 ,'06:38'),('Matosinhos Sul', 1 ,'06:39'),('Brito Capelo', 1 ,'06:41'),('Mercado', 1 ,'06:43'),('Senhor de Matosinhos', 1 ,'06:45'),
  ('Estadio do Dragao', 2 ,'08:25'),('Campanha', 2 ,'08:27'),('Heroismo', 2 ,'08:29'),('Campo 24 de Agosto', 2 ,'08:31'),('Bolhao', 2 ,'08:32'),('Trindade', 2 ,'08:33'),('Lapa', 2 ,'08:36'),('Carolina Michaelis', 2 ,'08:37'),('Casa da Musica', 2, '08:38'),('Francos', 2 ,'08:40'),('Ramalde', 2 ,'08:42'),('Via Rapida/Viso', 2 ,'08:44'),('Sete Bicas', 2 ,'08:45'),('Senhora da Hora', 2 ,'08:47'),('Vasco da Gama', 2 ,'08:50'),('Estadio do Mar', 2 ,'06:52'),('Pedro Hispano', 2 ,'08:54'),('Parque Real', 2 ,'08:56'),('Camara Matosinhos', 2 ,'08:59'),('Matosinhos Sul', 2 ,'09:00'),('Brito Capelo', 2 ,'09:02'),('Mercado', 2 ,'09:04'),('Senhor de Matosinhos', 2 ,'09:06'),
  ('Estadio do Dragao', 3 ,'14:50'),('Campanha', 3 ,'14:47'),('Heroismo', 3 ,'14:45'),('Campo 24 de Agosto', 3 ,'14:44'),('Bolhao', 3 ,'14:42'),('Trindade', 3 ,'14:41'),('Lapa', 3 ,'14:39'),('Carolina Michaelis', 3 ,'14:38'),('Casa da Musica', 3, '14:36'),('Francos', 3 ,'14:34'),('Ramalde', 3 ,'14:33'),('Via Rapida/Viso', 3 ,'14:31'),('Sete Bicas', 3 ,'14:30'),('Senhora da Hora', 3 ,'14:28'),('Vasco da Gama', 3 ,'14:25'),('Estadio do Mar', 3 ,'14:22'),('Pedro Hispano', 3 ,'14:20'),('Parque Real', 3 ,'14:18'),('Camara Matosinhos', 3 ,'14:16'),('Matosinhos Sul', 3 ,'14:14'),('Brito Capelo', 3 ,'14:12'),('Mercado', 3 ,'14:10'),('Senhor de Matosinhos', 3 ,'14:09'),
  ('Estadio do Dragao', 4 ,'14:00'),('Campanha', 4 ,'14:02'),('Heroismo', 4 ,'14:04'),('Campo 24 de Agosto', 4 ,'14:05'),('Bolhao', 4 ,'14:07'),('Trindade', 4 ,'14:08'),('Lapa', 4 ,'14:10'),('Carolina Michaelis', 4 ,'14:11'),('Casa da Musica', 4, '14:13'),('Francos', 4 ,'14:15'),('Ramalde', 4 ,'14:17'),('Via Rapida/Viso', 4 ,'14:18'),('Sete Bicas', 4 ,'14:20'),('Senhora da Hora', 4 ,'14:21'),('Fonte do Cuco', 4 ,'14:23'),('Custoias', 4 ,'14:25'),('Esposade', 4 ,'14:27'),('Crestins', 4 ,'14:30'),('Verdes', 4 ,'14:31'),('Pedras Rubras', 4 ,'14:33'),('Lidador', 4 ,'14:35'),('Vilar do Pinheiro', 4 ,'14:37'),('Modivas Sul', 4 ,'14:40'),('Modivas Centro', 4 ,'14:41'),('VC Fashion Outlet/Modivas', 4 ,'14:43'),('Mindelo', 4 ,'14:45'),('Espaco Natureza', 4 ,'14:47'),('Varziela', 4 ,'14:49'),('Arvore', 4 ,'14:50'),('Azurara', 4 ,'14:51'),('Santa Clara', 4 ,'14:54'),('Vila do Conde', 4 ,'14:56'),('Alto de Pega', 4 ,'14:57'),('Portas Fronhas', 4 ,'14:59'),('Sao Bras', 4 ,'15:01'),('Povoa de Varzim', 4 ,'15:02'),
  ('Estadio do Dragao', 5 ,'09:00'),('Campanha', 5 ,'09:02'),('Heroismo', 5 ,'09:04'),('Campo 24 de Agosto', 5 ,'09:05'),('Bolhao', 5 ,'09:07'),('Trindade', 5 ,'09:08'),('Lapa', 5 ,'09:10'),('Carolina Michaelis', 5 ,'09:11'),('Casa da Musica', 5, '09:13'),('Francos', 5 ,'09:15'),('Ramalde', 5 ,'09:17'),('Via Rapida/Viso', 5 ,'09:18'),('Sete Bicas', 5 ,'09:20'),('Senhora da Hora', 5 ,'09:21'),('Fonte do Cuco', 5 ,'09:23'),('Custoias', 5 ,'09:25'),('Esposade', 5 ,'09:27'),('Crestins', 5 ,'09:30'),('Verdes', 5 ,'09:31'),('Pedras Rubras', 5 ,'09:33'),('Lidador', 5 ,'09:35'),('Vilar do Pinheiro', 5 ,'09:37'),('Modivas Sul', 5 ,'09:40'),('Modivas Centro', 5 ,'09:41'),('VC Fashion Outlet/Modivas', 5 ,'09:43'),('Mindelo', 5 ,'09:45'),('Espaco Natureza', 5 ,'09:47'),('Varziela', 5 ,'09:49'),('Arvore', 5 ,'09:50'),('Azurara', 5 ,'09:51'),('Santa Clara', 5 ,'09:54'),('Vila do Conde', 5 ,'09:56'),('Alto de Pega', 5 ,'09:57'),('Portas Fronhas', 5 ,'09:59'),('Sao Bras', 5 ,'10:01'),('Povoa de Varzim', 5 ,'10:02'),
  ('Estadio do Dragao', 6 ,'18:33'),('Campanha', 6 ,'18:31'),('Heroismo', 6 ,'18:29'),('Campo 24 de Agosto', 6 ,'18:27'),('Bolhao', 6 ,'18:26'),('Trindade', 6 ,'18:24'),('Lapa', 6 ,'18:21'),('Carolina Michaelis', 6 ,'17:20'),('Casa da Musica', 6, '18:19'),('Francos', 6 ,'18:17'),('Ramalde', 6 ,'18:15'),('Via Rapida/Viso', 6 ,'18:13'),('Sete Bicas', 6 ,'18:11'),('Senhora da Hora', 6 ,'18:10'),('Fonte do Cuco', 6 ,'18:07'),('Custoias', 6 ,'18:05'),('Esposade', 6 ,'18:03'),('Crestins', 6 ,'18:01'),('Verdes', 6 ,'18:00'),('Pedras Rubras', 6 ,'17:57'),('Lidador', 6 ,'17:55'),('Vilar do Pinheiro', 6 ,'17:53'),('Modivas Sul', 6 ,'17:51'),('Modivas Centro', 6 ,'17:50'),('VC Fashion Outlet/Modivas', 6 ,'17:48'),('Mindelo', 6 ,'17:47'),('Espaco Natureza', 6 ,'17:45'),('Varziela', 6 ,'17:43'),('Arvore', 6 ,'17:41'),('Azurara', 6 ,'17:40'),('Santa Clara', 6 ,'17:38'),('Vila do Conde', 6 ,'17:37'),('Alto de Pega', 6 ,'17:35'),('Portas Fronhas', 6 ,'17:34'),('Sao Bras', 6 ,'17:32'),('Povoa de Varzim', 6 ,'17:30'),
  ('Campanha', 7 ,'08:18'),('Heroismo', 7 ,'08:19'),('Campo 24 de Agosto', 7 ,'08:21'),('Bolhao', 7 ,'08:22'),('Trindade', 7 ,'08:23'),('Lapa', 7 ,'08:26'),('Carolina Michaelis', 7 ,'08:27'),('Casa da Musica', 7, '08:28'),('Francos', 7 ,'08:30'),('Ramalde', 7 ,'08:32'),('Via Rapida/Viso', 7 ,'08:34'),('Sete Bicas', 7 ,'08:35'),('Senhora da Hora', 7 ,'08:37'),('Fonte do Cuco', 7 ,'08:39'),('Candido dos Reis', 7 ,'08:41'),('Pias', 7 ,'08:42'),('Araujo', 7 ,'08:44'),('Custio', 7 ,'08:46'),('Parque Maia', 7 ,'08:48'),('Forum Maia', 7 ,'08:51'),('Zona Industrial', 7 ,'08:54'),('Mandim', 7 ,'08:56'),('Castelo da Maia', 7 ,'08:58'),('ISMAI', 7 ,'09:00'),
  ('Campanha', 8 ,'12:07'),('Heroismo', 8 ,'12:08'),('Campo 24 de Agosto', 8 ,'12:09'),('Bolhao', 8 ,'12:11'),('Trindade', 8 ,'12:12'),('Lapa', 8 ,'12:14'),('Carolina Michaelis', 8 ,'12:15'),('Casa da Musica', 8, '12:17'),('Francos', 8 ,'12:19'),('Ramalde', 8 ,'12:21'),('Via Rapida/Viso', 8 ,'12:22'),('Sete Bicas', 8 ,'12:24'),('Senhora da Hora', 8 ,'12:25'),('Fonte do Cuco', 8 ,'12:27'),('Candido dos Reis', 8 ,'14:29'),('Pias', 8 ,'12:31'),('Araujo', 8 ,'12:33'),('Custio', 8 ,'12:35'),('Parque Maia', 8 ,'12:37'),('Forum Maia', 8 ,'12:39'),('Zona Industrial', 8 ,'12:42'),('Mandim', 8 ,'12:44'),('Castelo da Maia', 8 ,'12:47'),('ISMAI', 8 ,'12:48'),
  ('Campanha', 9 ,'22:48'),('Heroismo', 9 ,'22:49'),('Campo 24 de Agosto', 9 ,'22:51'),('Bolhao', 9 ,'22:54'),('Trindade', 9 ,'22:56'),('Lapa', 9 ,'22:59'),('Carolina Michaelis', 9 ,'23:01'),('Casa da Musica', 9,  '23:03'),('Francos', 9 ,'23:05'),('Ramalde', 9 ,'23:07'),('Via Rapida/Viso', 9 ,'23:09'),('Sete Bicas', 9 ,'23:11'),('Senhora da Hora', 9 ,'23:13'),('Fonte do Cuco', 9 ,'23:14'),('Candido dos Reis', 9 ,'23:16'),('Pias', 9 ,'23:17'),('Araujo', 9 ,'23:19'),('Custio', 9 ,'23:21'),('Parque Maia', 9 ,'23:22'),('Forum Maia', 9 ,'23:24'),('Zona Industrial', 9 ,'23:25'),('Mandim', 9 ,'23:27'),('Castelo da Maia', 9 ,'23:28'),('ISMAI', 9 ,'23:30'),
  ('Hospital Sao Joao', 10, '11:48'),('IPO', 10, '11:49'),('Polo Universitario', 10, '11:50'),('Salgueiros', 10, '11:52'),('Combatentes', 10, '11:53'),('Marques', 10, '11:55'),('Faria Guimaraes', 10, '11:57'),('Trindade', 10, '11:59'),('Aliados', 10, '12:01'),('Sao Bento', 10, '12:02'),('Jardim do Morro', 10, '12:04'),('General Torres', 10, '12:07'),('Camara Gaia', 10, '12:09'),('Joao de Deus', 10, '12:11'),('D.Joao II', 10, '12:13'),('Santo Ovidio', 10, '12:15'),
  ('Hospital Sao Joao', 11, '16:12'),('IPO', 11, '16:13'),('Polo Universitario', 11, '16:14'),('Salgueiros', 11, '16:16'),('Combatentes', 11, '16:17'),('Marques', 11, '16:19'),('Faria Guimaraes', 11, '16:21'),('Trindade', 11, '16:23'),('Aliados', 11, '16:25'),('Sao Bento', 11, '16:26'),('Jardim do Morro', 11, '16:28'),('General Torres', 11, '16:31'),('Camara Gaia', 11, '16:33'),('Joao de Deus', 11, '16:35'),('D.Joao II', 11, '16:37'),('Santo Ovidio', 11, '16:39'),
  ('Estadio do Dragao', 12 ,'16:36'),('Campanha', 12 ,'16:38'),('Heroismo', 12 ,'16:40'),('Campo 24 de Agosto', 12 ,'16:41'),('Bolhao', 12 ,'16:43'),('Trindade', 12 ,'16:44'),('Lapa', 12 ,'16:46'),('Carolina Michaelis', 12 ,'16:47'),('Casa da Musica', 12, '16:49'),('Francos', 12 ,'16:51'),('Ramalde', 12 ,'16:53'),('Via Rapida/Viso', 12 ,'16:54'),('Sete Bicas', 12 ,'16:56'),('Senhora da Hora', 12 ,'16:57'),('Fonte do Cuco', 12 ,'16:59'),('Custoias', 12 ,'17:01'),('Esposade', 12 ,'17:03'),('Crestins', 12 ,'17:06'),('Verdes', 12 ,'17:08'),('Botica', 12 ,'17:10'),('Aeroporto', 12 ,'17:11'),
  ('Estadio do Dragao', 13 ,'19:06'),('Campanha', 13 ,'19:08'),('Heroismo', 13 ,'19:10'),('Campo 24 de Agosto', 13 ,'19:12'),('Bolhao', 13 ,'19:13'),('Trindade', 13 ,'19:14'),('Lapa', 13 ,'19:17'),('Carolina Michaelis', 13 ,'19:18'),('Casa da Musica', 13, '19:19'),('Francos', 13 ,'19:21'),('Ramalde', 13 ,'19:23'),('Via Rapida/Viso', 13 ,'19:25'),('Sete Bicas', 13 ,'19:26'),('Senhora da Hora', 13 ,'19:28'),('Fonte do Cuco', 13 ,'19:30'),('Custoias', 13 ,'19:31'),('Esposade', 13 ,'19:34'),('Crestins', 13 ,'19:37'),('Verdes', 13 ,'19:38'),('Botica', 13 ,'19:40'),('Aeroporto', 13 ,'19:42'),
('Bolhao',14,'06:35:00'),('Baguim',14,'06:55:00'),('Campainha',14,'06:53:00'),('Campanha',14,'06:40:00'),('Campo 24 de Agosto',14,'06:36:00'),('Carolina Michaelis',14,'06:30:00'),('Carreira',14,'06:55:00'),('Casa da Musica',14,'06:29:00'),('Contumil',14,'06:44:00'),('Estadio do Dragao',14,'06:43:00'),('Fanzeres',14,'07:00:00'),('Francos',14,'06:27:00'),('Heroismo',14,'06:38:00'),('Lapa',14,'06:32:00'),('Levada',14,'06:50:00'),('Nasoni',14,'06:46:00'),('Nau Vitoria',14,'06:47:00'),('Ramalde',14,'06:25:00'),('Rio Tinto',14,'06:51:00'),('Senhora da Hora',14,'06:21:00'),('Sete Bicas',14,'06:22:00'),('Trindade',14,'06:34:00'),('Venda Nova',14,'06:58:00'),('Via Rapida/Viso',14,'06:24:00'),
 ('Fanzeres', 15, '09:49'),('Venda Nova', 15, '09:48'),('Carreira', 15, '09:46'),('Baguim', 15, '09:44'),('Campainha', 15, '09:43'),('Rio Tinto', 15, '09:40'),('Levada', 15, '09:39'),('Nau Vitoria', 15, '09:37'),('Nasoni', 15, '09:35'),('Contumil', 15, '09:33'),('Estadio do Dragao', 15, '09:32'),('Campanha', 15, '09:29'),('Heroismo', 15, '09:27'),('Campo 24 de Agosto', 15, '09:26'),  ('Bolhao', 15, '09:24'),  ('Trindade', 15, '09:23'),  ('Lapa', 15, '09:21'),  ('Carolina Michaelis', 15, '09:20'),  ('Casa da Musica', 15, '09:18'),  ('Francos', 15, '09:16'),  ('Ramalde', 15, '09:15'),  ('Via Rapida/Viso', 15, '09:13'),  ('Sete Bicas', 15, '09:12'),  ('Senhora da Hora', 15, '09:10'),
 ('Fanzeres', 16, '20:07'),('Venda Nova', 16, '20:08'),('Carreira', 16, '20:10'),('Baguim', 16, '20:12'),('Campainha', 16, '20:13'),('Rio Tinto', 16, '20:16'),('Levada', 16, '20:17'),('Nau Vitoria', 16, '20:20'),('Nasoni', 16, '20:21'),('Contumil', 16, '20:23'),('Estadio do Dragao', 16, '20:25'),('Campanha', 16, '20:27'),('Heroismo', 16, '20:29'),('Campo 24 de Agosto', 16, '20:31'),  ('Bolhao', 16, '20:32'),  ('Trindade', 16, '20:33'),  ('Lapa', 16, '20:36'),  ('Carolina Michaelis', 16, '20:37'),  ('Casa da Musica', 16, '20:38'),  ('Francos', 16, '20:40'),  ('Ramalde', 16, '20:42'),  ('Via Rapida/Viso', 16, '20:44'),  ('Sete Bicas', 16, '20:45'),  ('Senhora da Hora', 16, '20:47');
  
/*!40000 ALTER TABLE `para` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `paragem`
--

LOCK TABLES `paragem` WRITE;
/*!40000 ALTER TABLE `paragem` DISABLE KEYS */;
INSERT INTO `paragem` VALUES ('Alto de Pega','Z2'),('Arvore','Z2'),('Azurara','Z2'),('Espaco Natureza','Z2'),('Mindelo','Z2'),('Portas Fronhas','Z2'),('Povoa de Varzim','Z2'),('Santa Clara','Z2'),('Sao Bras','Z2'),('Varziela','Z2'),('Venda Nova','Z2'),('Vila do Conde','Z2'),('Aeroporto','Z3'),('Botica','Z3'),('Crestins','Z3'),('Lidador','Z3'),('Modivas Centro','Z3'),('Modivas Sul','Z3'),('Pedras Rubras','Z3'),('VC Fashion Outlet/Modivas','Z3'),('Verdes','Z3'),('Vilar do Pinheiro','Z3'),('Araujo','Z4'),('Candido dos Reis','Z4'),('Castelo da Maia','Z4'),('Custio','Z4'),('Custoias','Z4'),('Esposade','Z4'),('Fonte do Cuco','Z4'),('Forum Maia','Z4'),('ISMAI','Z4'),('Mandim','Z4'),('Parque Maia','Z4'),('Pias','Z4'),('Zona Industrial','Z4'),('Brito Capelo','Z5'),('Camara Matosinhos','Z5'),('Estadio do Mar','Z5'),('Matosinhos Sul','Z5'),('Mercado','Z5'),('Parque Real','Z5'),('Pedro Hispano','Z5'),('Ramalde','Z5'),('Senhor de Matosinhos','Z5'),('Senhora da Hora','Z5'),('Sete Bicas','Z5'),('Vasco da Gama','Z5'),('Via Rapida/Viso','Z5'),('Aliados','Z6'),('Baguim','Z6'),('Bolhao','Z6'),('Camara Gaia','Z6'),('Campainha','Z6'),('Campanha','Z6'),('Campo 24 de Agosto','Z6'),('Carolina Michaelis','Z6'),('Carreira','Z6'),('Casa da Musica','Z6'),('Combatentes','Z6'),('Contumil','Z6'),('D.Joao II','Z6'),('Estadio do Dragao','Z6'),('Fanzeres','Z6'),('Faria Guimaraes','Z6'),('Francos','Z6'),('General Torres','Z6'),('Heroismo','Z6'),('Hospital Sao Joao','Z6'),('IPO','Z6'),('Jardim do Morro','Z6'),('Joao de Deus','Z6'),('Lapa','Z6'),('Levada','Z6'),('Marques','Z6'),('Nasoni','Z6'),('Nau Vitoria','Z6'),('Polo Universitario','Z6'),('Rio Tinto','Z6'),('Salgueiros','Z6'),('Santo Ovidio','Z6'),('Sao Bento','Z6'),('Trindade','Z6');
/*!40000 ALTER TABLE `paragem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `possui`
--

LOCK TABLES `possui` WRITE;
/*!40000 ALTER TABLE `possui` DISABLE KEYS */;
INSERT INTO `possui` VALUES ('Z5','A'),('Z6','A'),('Z2','B'),('Z3','B'),('Z4','B'),('Z5','B'),('Z6','B'),('Z4','C'),('Z5','C'),('Z6','C'),('Z6','D'),('Z3','E'),('Z4','E'),('Z5','E'),('Z6','E'),('Z5','F'),('Z6','F');
/*!40000 ALTER TABLE `possui` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `tem_acesso`
--

LOCK TABLES `tem_acesso` WRITE;
/*!40000 ALTER TABLE `tem_acesso` DISABLE KEYS */;
INSERT INTO `tem_acesso` VALUES ('139405069ZX9','Z2'),('145342418ZX5','Z2'),('183946590ZX3','Z2'),('184058390ZZ0','Z2'),('193049589ZX8','Z2'),('126818037ZX5','z3'),('154315618ZZ9','Z3'),('159348498ZY4','Z3'),('173223982ZY1','z3'),('174957291ZY9','Z3'),('184956192ZV3','Z3'),('147593674ZZ9','Z4'),('156312422ZZ5','Z4'),('173849594ZX8','Z4'),('184958291ZY2','Z4'),('125374046ZV8','z5'),('137485900ZX9','Z5'),('144664208ZY8','z5'),('168328313ZZ1','z5'),('184950683ZZ7','Z5'),('149312516ZY2','Z6'),('159312418ZX9','Z6'),('159339418ZZ4','Z6'),('184930278ZV4','Z6'),('194857684ZY7','Z6'),
('131857878ZY2', 'Z3'),
  ('125536160ZZ4', 'Z2'),
  ('113648995ZV2', 'Z6'),
  ('148112544ZZ3', 'Z4'),
  ('130120570ZX0', 'Z5'),
  ('167774620ZZ0', 'Z3'),
  ('136779620ZZ0', 'Z5'),
  ('162471050ZW3', 'Z2'),
  ('197092870ZW9', 'Z4'),
  ('140755390ZY2', 'Z5');
/*!40000 ALTER TABLE `tem_acesso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `veiculo`
--

LOCK TABLES `veiculo` WRITE;
/*!40000 ALTER TABLE `veiculo` DISABLE KEYS */;
INSERT INTO `veiculo` VALUES (1,'A',2,300),(2,'A',2,300),(3,'A',3,450),(4,'B',2,300),(5,'B',2,300),(6,'B',3,450),(7,'C',1,150),(8,'C',2,300),(9,'C',2,300),(10,'D',1,150),(11,'D',2,300),(12,'E',2,300),(13,'E',2,300),(14,'F',2,300),(15,'F',2,300),(16,'F',3,450);
/*!40000 ALTER TABLE `veiculo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `viajante`
--

LOCK TABLES `viajante` WRITE;
/*!40000 ALTER TABLE `viajante` DISABLE KEYS */;
INSERT INTO `viajante` VALUES ('159312418ZX9','Roberto Pereira','2025-11-30',2.85,'000071390682'),('149312516ZY2','Lucas Rao','2025-10-31',2.85,'000071380903'),('145342418ZX5','Maria Andrade','2024-09-02',1.25,'000071390702'),('154315618ZZ9','Joao Correia','2023-07-04',1.60,'000071390444'),('159339418ZZ4','Matheus da Costa','2024-04-25',2.85,'000071370568'),('137485900ZX9','Joao Viana','2025-04-30',2.40,'000071365490'),('159348498ZY4','Beatriz Fernandes','2025-12-27',1.60,'000071350551'),('156312422ZZ5','Kamilly Castro','2026-11-17',2.00,'000071380137'),('194857684ZY7','Danilo Silva','2024-10-19',2.85,'000071394332'),('147593674ZZ9','Alana Almeida','2025-12-14',2.00,'000071345928'),('183946590ZX3','Antonio da Rocha','2025-08-27',1.25,'000071390436'),('184058390ZZ0','Maria Ribeiro','2024-03-29',1.25,'000071380764'),('184956192ZV3','Benjamin da Cunha','2025-01-09',1.60,'000071337443'),('173849594ZX8','Miguel Rocha','2025-12-07',2.00,'000071318034'),('193049589ZX8','Lorenzo Lima','2025-03-18',1.25,'000071398570'),('184930278ZV4','Daniel Souza','2025-08-10',2.85,'000071329290'),('184950683ZZ7','Miguel Freitas','2023-09-28',2.40,'000071329374'),('174957291ZY9','Laura Teixeira','2025-09-26',1.60,'000071301923'),('139405069ZX9','Bruno Jesus','2025-01-20',1.25,'000071309576'),('144664208ZY8','Gustavo Lima','2023-07-02',2.40,'000071334510'),('125374046ZV8','Augusto Rocha','2024-02-25',2.40,'000071301253'),('126818037ZX5','Barbara Barros','2023-10-15',1.60,'000071386532'),('168328313ZZ1','Andre Peixoto','2025-11-02',2.40,'000071354261'),('173223982ZY1','Leandro Santos','2024-12-05',1.60,'000071335126'),('184958291ZY2','Nina Lopes','2025-10-14',2.00,'000071391975'),('131857878ZY2', 'Joana Costela', '2022-01-15', 1.60, '000071315321'),
  ('125536160ZZ4', 'Ana Ramos', '2023-12-23', 1.25, '000071375612'),
  ('113648995ZV2', 'Barbara Nogueira', '2025-11-05', 2.85, '000071398632'),
  ('148112544ZZ3', 'Ana Gonçalves', '2024-04-19', 2.00, '000071312305'),
  ('130120570ZX0', 'Joao Lucas Monteiro', '2023-01-01', 2.40, '000071367353'),
  ('167774620ZZ0', 'Maria Fernanda Cardoso', '2022-07-16', 1.60, '000071333624'),
  ('136779620ZZ0', 'Joao Guilherme Teixeira', '2025-08-25', 2.40, '000071300326'),
  ('162471050ZW3', 'Maria Luiza Oliveira', '2024-02-28', 1.25, '000071345321'),
  ('197092870ZW9', 'Bruno Viana', '2025-10-03', 2.00, '000071323336'),
  ('140755390ZY2', 'Sofia Moraes', '2023-03-29', 2.40, '000071378961');
/*!40000 ALTER TABLE `viajante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `zona`
--

LOCK TABLES `zona` WRITE;
/*!40000 ALTER TABLE `zona` DISABLE KEYS */;
INSERT INTO `zona` VALUES ('Z2','PV_VC|VCD3'),('Z3','VCD8'),('Z4','MAI1|MAI2'),('Z5','MTS1|PRT2'),('Z6','PRT1|PRT3|MAI4|GDM1|VNG1');
/*!40000 ALTER TABLE `zona` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2022-12-22 16:28:07
