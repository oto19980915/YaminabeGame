-- MySQL dump 10.13  Distrib 26.7.0, for Win64 (x86_64)
--
-- Host: localhost    Database: yaminabe_db
-- ------------------------------------------------------
-- Server version	26.7.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '1ce8d9c7-acdd-11f1-9fe9-b88584bc1531:1-387';

--
-- Table structure for table `food_card`
--

DROP TABLE IF EXISTS `food_card`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `food_card` (
  `food_id` int NOT NULL,
  `name` varchar(50) NOT NULL,
  `field_id` int NOT NULL,
  `copies_per_round` int NOT NULL DEFAULT '3',
  `image_url` varchar(2048) DEFAULT NULL,
  PRIMARY KEY (`food_id`),
  KEY `idx_food_card_field_id` (`field_id`),
  CONSTRAINT `fk_food_card_field` FOREIGN KEY (`field_id`) REFERENCES `food_field` (`field_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `food_card`
--

LOCK TABLES `food_card` WRITE;
/*!40000 ALTER TABLE `food_card` DISABLE KEYS */;
INSERT INTO `food_card` VALUES (1,'カニ',1,3,NULL),(2,'エビ',1,3,NULL),(3,'魚',1,3,NULL),(4,'貝',1,3,NULL),(5,'昆布',1,3,NULL),(6,'白菜',2,3,NULL),(7,'大根',2,3,NULL),(8,'きのこ',2,3,NULL),(9,'じゃがいも',2,3,NULL),(10,'ごはん',2,3,NULL),(11,'牛肉',3,3,NULL),(12,'豚肉',3,3,NULL),(13,'卵',3,3,NULL),(14,'牛乳',3,3,NULL),(15,'チーズ',3,3,NULL),(16,'豆腐',4,3,NULL),(17,'キムチ',4,3,NULL),(18,'梅干し',4,3,NULL),(19,'スパイス',4,3,NULL),(20,'小麦粉',4,3,NULL);
/*!40000 ALTER TABLE `food_card` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `food_field`
--

DROP TABLE IF EXISTS `food_field`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `food_field` (
  `field_id` int NOT NULL,
  `name` varchar(50) NOT NULL,
  `background_color` varchar(7) NOT NULL,
  PRIMARY KEY (`field_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `food_field`
--

LOCK TABLES `food_field` WRITE;
/*!40000 ALTER TABLE `food_field` DISABLE KEYS */;
INSERT INTO `food_field` VALUES (1,'海','#CDE7F7'),(2,'田畑','#D9EED0'),(3,'牧場','#F8D9E5'),(4,'店','#FFE2BC');
/*!40000 ALTER TABLE `food_field` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `game_result`
--

DROP TABLE IF EXISTS `game_result`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `game_result` (
  `game_id` char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `total_score` int NOT NULL,
  `title_id` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`game_id`),
  KEY `idx_game_result_title_id` (`title_id`),
  KEY `idx_game_result_total_score` (`total_score`),
  CONSTRAINT `fk_game_result_title` FOREIGN KEY (`title_id`) REFERENCES `title_master` (`title_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `game_result`
--

LOCK TABLES `game_result` WRITE;
/*!40000 ALTER TABLE `game_result` DISABLE KEYS */;
/*!40000 ALTER TABLE `game_result` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_master`
--

DROP TABLE IF EXISTS `role_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_master` (
  `role_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `required_ids` varchar(255) NOT NULL,
  `score` int NOT NULL,
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_master`
--

LOCK TABLES `role_master` WRITE;
/*!40000 ALTER TABLE `role_master` DISABLE KEYS */;
INSERT INTO `role_master` VALUES (1,'ゆで卵','13',10),(2,'ミルフィーユ鍋','6,12',25),(3,'肉豆腐','11,16',25),(4,'だし巻き卵','13,5',20),(5,'チーズオムレツ','15,13',20),(6,'湯豆腐','16,5',25),(7,'ケイジャンシュリンプ','2,19',25),(8,'サンマの塩焼き','3,7',30),(9,'おでん','7,13,5',40),(10,'エビフライ','2,13,20',40),(11,'ムニエル','3,20,19',50),(12,'キムチ鍋','17,16,12',45),(13,'カレーライス','19,10,9,11',60),(14,'お茶漬け','3,18,5,10',65),(15,'クラムチャウダー','4,14,9,8',60),(16,'パエリア','10,4,12,19',60),(17,'チーズフォンデュ','15,8,14,9',60),(18,'クリームコロッケ','1,14,20,13',75),(19,'カニ鍋','1,6,16,5',95),(20,'チヂミ','17,20,15,2',60),(21,'すき焼き','16,6,11,13,8',80),(22,'時間経過','1',-10),(23,'梅流し','18,7',-5),(24,'胃袋の限界','10,9',-5),(25,'激辛','19,17',-5),(26,'異物','6,8,4',-5);
/*!40000 ALTER TABLE `role_master` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `spell_card`
--

DROP TABLE IF EXISTS `spell_card`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `spell_card` (
  `spell_id` int NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` varchar(255) NOT NULL,
  PRIMARY KEY (`spell_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `spell_card`
--

LOCK TABLES `spell_card` WRITE;
/*!40000 ALTER TABLE `spell_card` DISABLE KEYS */;
INSERT INTO `spell_card` VALUES (0,'オープン','裏向きの手札をすべて表向きにする。裏向きが0枚の場合は使用不可。'),(1,'取り寄せ','ラウンド開始時にランダムで指定された食材を1枚取得する。');
/*!40000 ALTER TABLE `spell_card` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `title_master`
--

DROP TABLE IF EXISTS `title_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `title_master` (
  `title_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `minimum_score` int NOT NULL,
  `maximum_score` int NOT NULL,
  PRIMARY KEY (`title_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `title_master`
--

LOCK TABLES `title_master` WRITE;
/*!40000 ALTER TABLE `title_master` DISABLE KEYS */;
INSERT INTO `title_master` VALUES (1,'ダークマター製造機',-15,-15),(2,'台所出禁',-14,-1),(3,'ゆで卵マスター',0,19),(4,'男子大学生',20,39),(5,'一人暮らし',40,59),(6,'アマチュア料理人',60,79),(7,'料理上手なママ',80,99),(8,'トップシェフ',100,119),(9,'一般鍋奉行',120,139),(10,'闇鍋プロフェッショナル',140,159),(11,'伝説闇鍋職人',160,464),(12,'初心者闇鍋プログラマー',465,465);
/*!40000 ALTER TABLE `title_master` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-09 10:49:26
