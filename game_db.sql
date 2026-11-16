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

--
-- GTID state at the beginning of the backup 
--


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
INSERT INTO `food_card` (`food_id`, `name`, `field_id`, `image_url`) VALUES
(1,'カニ',1,'/images/cards/01_kani.png'),
(2,'エビ',1,'/images/cards/02_ebi.png'),
(3,'魚',1,'/images/cards/03_sakana.png'),
(4,'貝',1,'/images/cards/04_kai.png'),
(5,'昆布',1,'/images/cards/05_konbu.png'),
(6,'白菜',2,'/images/cards/06_hakusai.png'),
(7,'大根',2,'/images/cards/07_daikon.png'),
(8,'きのこ',2,'/images/cards/08_kinoko.png'),
(9,'じゃがいも',2,'/images/cards/09_jagaimo.png'),
(10,'ごはん',2,'/images/cards/10_gohan.png'),
(11,'牛肉',3,'/images/cards/11_gyuniku.png'),
(12,'豚肉',3,'/images/cards/12_butaniku.png'),
(13,'卵',3,'/images/cards/13_tamago.png'),
(14,'牛乳',3,'/images/cards/14_gyunyu.png'),
(15,'チーズ',3,'/images/cards/15_cheese.png'),
(16,'豆腐',4,'/images/cards/16_tofu.png'),
(17,'キムチ',4,'/images/cards/17_kimchi.png'),
(18,'梅干し',4,'/images/cards/18_umeboshi.png'),
(19,'スパイス',4,'/images/cards/19_spice.png'),
(20,'小麦粉',4,'/images/cards/20_komugiko.png');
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
  `back_image_url` VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (`field_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `food_field`
--

INSERT INTO `food_field` VALUES
(1,'海','/images/fields/01_umi_back.png'),
(2,'田畑','/images/fields/02_tahata_back.png'),
(3,'牧場','/images/fields/03_bokujo_back.png'),
(4,'店','/images/fields/04_mise_back.png');

--
-- Table structure for table `score`
--

DROP TABLE IF EXISTS `score`;

/*!40101 SET @saved_cs_client = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

CREATE TABLE `score` (
  `game_id` char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `total_score` int NOT NULL,
  `title_id` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`game_id`),
  KEY `idx_game_result_title_id` (`title_id`),
  KEY `idx_game_result_total_score` (`total_score`),
  CONSTRAINT `fk_score_title` FOREIGN KEY (`title_id`) REFERENCES `title` (`title_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*!40101 SET character_set_client = @saved_cs_client */;
--
-- Dumping data for table `score`
--

LOCK TABLES `score` WRITE;
/*!40000 ALTER TABLE `score` DISABLE KEYS */;
/*!40000 ALTER TABLE `score` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `role_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `required_ids` varchar(255) NOT NULL,
  `score` int NOT NULL,
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'ゆで卵','13',10),(2,'ミルフィーユ鍋','6,12',25),(3,'肉豆腐','11,16',25),(4,'だし巻き卵','13,5',20),(5,'チーズオムレツ','15,13',20),(6,'湯豆腐','16,5',25),(7,'ケイジャンシュリンプ','2,19',25),(8,'サンマの塩焼き','3,7',30),(9,'おでん','7,13,5',40),(10,'エビフライ','2,13,20',40),(11,'ムニエル','3,20,19',50),(12,'キムチ鍋','17,16,12',45),(13,'カレーライス','19,10,9,11',60),(14,'お茶漬け','3,18,5,10',65),(15,'クラムチャウダー','4,14,9,8',60),(16,'パエリア','10,4,12,19',60),(17,'チーズフォンデュ','15,8,14,9',60),(18,'クリームコロッケ','1,14,20,13',75),(19,'カニ鍋','1,6,16,5',95),(20,'チヂミ','17,20,15,2',60),(21,'すき焼き','16,6,11,13,8',80),(22,'時間経過','1',-10),(23,'梅流し','18,7',-5),(24,'胃袋の限界','10,9',-5),(25,'激辛','19,17',-5),(26,'異物','6,8,4',-5);
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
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
-- Table structure for table `title`
--

DROP TABLE IF EXISTS `title`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `title` (
  `title_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `minimum_score` int NOT NULL,
  PRIMARY KEY (`title_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `title`
--

LOCK TABLES `title` WRITE;
/*!40000 ALTER TABLE `title` DISABLE KEYS */;
INSERT INTO `title` VALUES
(1,'ダークマター製造機',-15),
(2,'台所出禁',-14),
(3,'ゆで卵マスター',0),
(4,'男子大学生',20),
(5,'一人暮らし',40),
(6,'アマチュア料理人',60),
(7,'料理上手なママ',80),
(8,'トップシェフ',100),
(9,'一般鍋奉行',120),
(10,'闇鍋プロフェッショナル',140),
(11,'伝説闇鍋職人',160),
(12,'初心者闇鍋プログラマー',465);
/*!40000 ALTER TABLE `title` ENABLE KEYS */;
UNLOCK TABLES;

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-09 10:49:26

