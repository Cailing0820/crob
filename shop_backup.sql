-- MySQL dump 10.13  Distrib 8.4.0, for Win64 (x86_64)
--
-- Host: localhost    Database: shop
-- ------------------------------------------------------
-- Server version	8.4.0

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
-- Current Database: `shop`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `shop` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `shop`;

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'abc','123');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`,`product_id`),
  KEY `product_id_idx` (`quantity`),
  KEY `id_idx` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (0,1,2,60.00),(0,2,22,660.00),(0,3,1,40.00);
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comment`
--

DROP TABLE IF EXISTS `comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comment` (
  `comment_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `comment` text NOT NULL,
  `rating` int DEFAULT NULL,
  `comment_date` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`comment_id`),
  CONSTRAINT `comment_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comment`
--

LOCK TABLES `comment` WRITE;
/*!40000 ALTER TABLE `comment` DISABLE KEYS */;
INSERT INTO `comment` VALUES (1,1,'1','好吃',5,'2025-05-30 14:55:38'),(2,1,'1','1',5,'2025-05-30 14:57:13'),(3,1,'1','1',5,'2025-05-30 15:00:45'),(4,1,'1','1',5,'2025-05-30 15:04:18'),(5,1,'1','1',5,'2025-05-30 15:04:38'),(6,1,'1','1',5,'2025-05-30 15:04:48'),(7,2,'123','好吃',4,'2025-05-30 15:12:55'),(8,2,'Hello','GOOD!',5,'2025-05-30 15:13:23'),(9,1,'123','BAD',1,'2025-05-30 15:14:10'),(10,1,'Hello','還行',4,'2025-05-30 15:14:27'),(11,1,'小明','普通',3,'2025-05-30 15:14:59'),(12,1,'5','5星!!!',5,'2025-05-30 15:15:40'),(13,1,'666','簡單好吃',5,'2025-05-30 15:16:02'),(14,1,'test','123',4,'2025-05-30 15:33:01'),(15,2,'1','1',5,'2025-05-30 16:16:47'),(16,2,'1','1',2,'2025-05-30 16:16:55'),(17,2,'1','1',5,'2025-05-30 16:17:00'),(18,2,'1','1',4,'2025-05-30 16:17:08'),(19,11,'Hello','666',5,'2025-05-31 00:18:19'),(20,1,'一','u ',5,'2025-06-01 12:27:30');
/*!40000 ALTER TABLE `comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coupon2`
--

DROP TABLE IF EXISTS `coupon2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coupon2` (
  `id` int NOT NULL,
  `coupon_item` varchar(50) NOT NULL,
  `coupon_id` varchar(45) NOT NULL,
  `receive_date` datetime NOT NULL,
  `expiration_date` datetime NOT NULL,
  `quantity` int DEFAULT NULL,
  `remaining` int DEFAULT NULL,
  PRIMARY KEY (`id`,`coupon_item`,`coupon_id`),
  CONSTRAINT `coupon2_ibfk_1` FOREIGN KEY (`id`) REFERENCES `data` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coupon2`
--

LOCK TABLES `coupon2` WRITE;
/*!40000 ALTER TABLE `coupon2` DISABLE KEYS */;
INSERT INTO `coupon2` VALUES (1,'新會員特殊款餅乾兌換券','3','2025-05-22 00:00:00','2026-07-10 00:00:00',5,5),(1,'生日禮兌換券','2','2025-05-27 00:00:00','2026-07-20 00:00:00',1,1),(50,'新會員特殊款餅乾兌換券','3','2025-05-20 00:00:00','2026-07-10 00:00:00',5,5),(50,'生日禮兌換券','2','2025-05-30 00:00:00','2026-07-20 00:00:00',3,3),(54,'新會員特殊款餅乾兌換券','3','2025-05-20 00:00:00','2026-07-10 00:00:00',3,3),(54,'生日禮兌換券','2','2025-05-11 00:00:00','2026-07-20 00:00:00',1,1);
/*!40000 ALTER TABLE `coupon2` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `data`
--

DROP TABLE IF EXISTS `data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data` (
  `id` int NOT NULL AUTO_INCREMENT,
  `phone` varchar(20) DEFAULT NULL,
  `mail` varchar(100) DEFAULT NULL,
  `account` varchar(50) DEFAULT NULL,
  `pwd` varchar(20) DEFAULT NULL,
  `birth` varchar(20) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `account` (`account`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `data`
--

LOCK TABLES `data` WRITE;
/*!40000 ALTER TABLE `data` DISABLE KEYS */;
INSERT INTO `data` VALUES (1,'0912121220','cat123@gmail.com','admin','admin','2003-11-20','admin'),(50,'0970770820','cailing@gmail.com','test','1234','2005-08-20','網路程式設計'),(51,'09222222222','22222222@gmail','五六七','cccccc','2013-07-15','五六七'),(54,'0933333333','333@gm','123456','123','2006-09-20','ab'),(55,'0933432436','sbgrdg@zdfth','54321','abc','2006-09-19','54321'),(56,'0912222222','abc.@gmail.com','321','123','2004-08-14','vber'),(57,'0988888888','wae@gmail.com','abcc','1233','2005-07-20','測試測試');
/*!40000 ALTER TABLE `data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order`
--

DROP TABLE IF EXISTS `order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `id` int DEFAULT NULL,
  `totalprice` int DEFAULT NULL,
  `recipient_name` varchar(45) DEFAULT NULL,
  `recipient_phone` varchar(45) DEFAULT NULL,
  `recipient_email` varchar(225) DEFAULT NULL,
  `receiving_store` varchar(45) DEFAULT NULL,
  `coupon_id` int DEFAULT NULL,
  `order_time` datetime DEFAULT NULL,
  PRIMARY KEY (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order`
--

LOCK TABLES `order` WRITE;
/*!40000 ALTER TABLE `order` DISABLE KEYS */;
INSERT INTO `order` VALUES (6,50,200,'test','0945667894','156481651@gmail.com','薑餅人門市',NULL,'2025-06-05 12:25:43'),(7,50,120,'test','0945667894','156481651@gmail.com','薑餅人門市',NULL,'2025-06-05 12:37:05'),(8,50,150,'test','0945667894','156481651@gmail.com','薑餅人門市',NULL,'2025-06-05 12:38:35'),(9,50,30,'test','0945667894','156481651@gmail.com','薑餅人門市',NULL,'2025-06-05 12:43:36'),(10,50,50,'test','0945667894','156481651@gmail.com','薑餅人門市',NULL,'2025-06-05 12:46:00'),(11,50,30,'test','0945667894','156481651@gmail.com','薑餅人門市',NULL,'2025-06-05 12:48:42'),(12,50,30,'test','0945667894','156481651@gmail.com','薑餅人門市',3,'2025-06-05 12:50:27'),(13,50,30,'test','0945667894','156481651@gmail.com','薑餅人門市',NULL,'2025-06-05 13:37:09'),(16,50,30,'test','0945667894','156481651@gmail.com','薑餅人門市',NULL,'2025-06-05 13:53:23'),(17,50,140,'test','0945667894','156481651@gmail.com','薑餅人門市',NULL,'2025-06-05 14:23:57'),(18,54,90,'123','0938377373376','1243','fvew',NULL,'2025-06-07 22:06:09'),(21,54,30,'fra','0933333333','gtq@gmail.com','gqt',NULL,'2025-06-08 04:15:03'),(23,54,30,'edqw','0933333333','666666@gmail.com','fer',NULL,'2025-06-08 04:17:54'),(24,54,120,'bgd','0933333333','666666','fer',NULL,'2025-06-08 12:03:29');
/*!40000 ALTER TABLE `order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders_detail`
--

DROP TABLE IF EXISTS `orders_detail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_detail` (
  `item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `price` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`item_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders_detail`
--

LOCK TABLES `orders_detail` WRITE;
/*!40000 ALTER TABLE `orders_detail` DISABLE KEYS */;
INSERT INTO `orders_detail` VALUES (1,3,1,'勇敢餅乾',30,3,90.00),(2,3,2,'活潑餅乾',30,1,30.00),(3,6,5,'起司蛋糕餅乾',50,2,100.00),(4,6,8,'糖玻璃餅乾',50,2,100.00),(5,7,1,'勇敢餅乾',30,4,120.00),(6,8,8,'糖玻璃餅乾',50,3,150.00),(7,9,2,'活潑餅乾',30,1,30.00),(8,10,5,'起司蛋糕餅乾',50,1,50.00),(9,11,2,'活潑餅乾',30,1,30.00),(10,12,2,'活潑餅乾',30,1,30.00),(11,13,1,'勇敢餅乾',30,1,30.00),(12,16,2,'活潑餅乾',30,1,30.00),(13,17,4,'萊姆餅乾',45,1,45.00),(14,17,8,'糖玻璃餅乾',50,1,50.00),(15,17,11,'薄荷巧克力餅乾',45,1,45.00),(16,18,10,'奶油蘇打餅乾',50,1,50.00),(17,18,12,'黑巧克力餅乾',40,1,40.00),(18,21,2,'活潑餅乾',30,1,30.00),(19,23,2,'活潑餅乾',30,1,30.00),(20,24,2,'活潑餅乾',30,4,120.00);
/*!40000 ALTER TABLE `orders_detail` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `image_url` varchar(255) DEFAULT NULL,
  `image_alt` varchar(255) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `quote` varchar(255) DEFAULT NULL,
  `price` int DEFAULT NULL,
  `stock` int NOT NULL,
  `description` text,
  `appearance` text,
  `taste` text,
  `image_url2` varchar(255) DEFAULT NULL,
  `created_date` date DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'image/GingerBrave.webp','勇敢餅乾','勇敢餅乾','很高興見到你',30,0,'第一個逃出女巫烤箱的餅乾','棕褐色的餅乾身體，身上帶有簡單的糖霜裝飾','以薑和肉桂的辛香為主並帶有淡淡的丁香、豆蔻和黑糖香氣，混合了麥香與奶油的濃郁味道，咬下時酥脆而不失濕潤，每一口都帶來冬季的溫暖與甜美。','image/GingerBrave2.webp','2016-09-26','經典'),(2,'image/GingerBright.webp','活潑餅乾','活潑餅乾','說不定會有什麼好事發生呢！',30,92,'為了陪伴孤獨的勇敢餅乾而誕生','棕褐色的餅乾身體，搭配深褐色的高馬尾和俏皮的裙邊','以薑和肉桂的辛香為主並帶有淡淡的丁香、豆蔻和黑糖香氣，咬下時酥脆而不失濕潤，每一口都帶來冬季的溫暖與甜美。','image/GingerBright2.webp','2016-09-26','經典'),(3,'image/Strawberry_Cookie.webp','草莓餅乾','草莓餅乾','來當我的好朋友吧！',40,100,'害羞、內向的小餅乾，喜歡獨處但也渴望被理解和接受','穿著粉色帽T，戴上草莓形狀的帽子，身後背著一根草莓味的棒棒糖','融合了自然草莓香氣與經典薑餅人味道的餅乾，微酸的草莓味點綴於糖霜之中，讓人每一口都感受到甜而不膩的幸福感。','image/Strawberry_Cookie2.webp','2016-09-26','水果'),(4,'image/Lime_Cookie.webp','萊姆餅乾','萊姆餅乾','夏天就是要去海邊',45,100,'性格外向，熱愛陽光和大海，自由自在的生活','外觀以青綠色為主，頭髮彎曲如同萊姆果皮一樣帶有光澤，穿上了淺綠色的泳衣並拿著萊姆樣式的排球','製作過程中除了放入微酸的果肉以外還加入了苦澀的萊姆皮，入口時有著清爽的酸味，緊接著是清新的果香，讓人彷彿置身於熱帶海洋，充滿著夏天的活力。','image/Lime_Cookie2.webp','2018-08-16','水果'),(5,'image/Cheesecake_Cookie.webp','起司蛋糕餅乾','起司蛋糕餅乾','每天都是歡樂派對日',50,100,'注重自己的形象，喜歡以耀眼的裝飾展現自己的地位，表面高傲但內心渴望大家的認同','金黃色的肌膚，穿著貂貓大衣，頭頂的皇冠和脖子的珍珠項鏈都是她富貴的象徵','使用整塊起司蛋糕的配方製作，三種不同的起司讓味道格外濃郁，入口就能感受到香滑的乳脂口感，整體味道豐富且餘韻悠長，令人回味無窮。','image/Cheesecake_Cookie2.webp','2016-10-24','點心'),(6,'image/Cream_Puff_Cookie.webp','奶油泡芙餅乾','奶油泡芙餅乾','我正在努力中！',45,100,'看起來天然呆但隱藏著強大的潛力，努力與毅力讓她的魔法一次次進步','服裝以學院風為主，有著魔法師的披風和裝飾，顯示她學徒的身分，泡芙外殼般的帽子下是像奶油一樣柔軟蓬鬆的白髮，彷彿擠在酥皮上的奶油霜','滿滿的奶油內餡但並沒有太過去強烈的甜味，而是一種恰到好處的香甜，口感就像剛出爐的泡芙，酥脆中夾雜著奶油的細膩，伴隨著其濃郁香氣，輕輕一口就能感受到香甜交織的魅力，猶如一場美妙的夢境。','image/Cream_Puff_Cookie2.webp','2016-11-30','點心'),(7,'image/Gumball_Cookie.webp','泡泡糖餅乾','泡泡糖餅乾','受不了無趣的東西啊！',45,100,'熱愛將平淡無奇的世界渲染成五顏六色，發射他的七彩泡泡糖球，完全就是個搗蛋鬼','手上扛著由泡泡糖扭蛋機變成的大炮，身穿著藍色的連身衣並戴上同色系的頭盔，頭盔上的粉色印記，正是他創作時誤傷自己的證明。','泡泡糖脆硬外殼搭配香甜柔軟的內餡，咀嚼時會感受到泡泡糖特有的Q彈口感，酸酸甜甜的果香，讓你馬上回到童年的快樂時光。','image/Gumball_Cookie2.webp','2016-09-26','糖果'),(8,'image/Sugar_Glass_Cookie.webp','糖玻璃餅乾','糖玻璃餅乾','謝謝你把回憶分給我',50,100,'內心雖然柔弱，但依然堅持在乏人問津的溫室揮動著善良的玻璃翅膀','背上的那對透明的蝴蝶翅膀，是用砂糖玻璃碎片細心拼貼而成，身體也是用多塊透明且閃耀的糖玻璃製成，散發著藍色、紅色、紫色的光芒，整體就如同一件教堂窗花般的藝術品','整體散發著清新的果糖香味，帶有些許柑橘、莓果和花蜜的氣息，柔和甜美，卻又不過於濃烈，輕咬時能聽見薄薄的玻璃糖片清脆的破裂聲，入口後就迅速融化，留下細膩的甜感和微微的酸味，能夠感受到豐富的層次感。','image/Sugar_Glass_Cookie2.webp','2021-11-12','糖果'),(9,'image/Soda_Cookie.webp','汽水餅乾','汽水餅乾','好開心呀?呀呼！',45,100,'即使是炎炎夏日也能從他身上感受到清涼感','亮麗的淺藍色頭髮，如同市面上販售的汽水，經過二次烘烤後變得比較黝黑的皮膚，手上的衝浪板其實是蘇打冰棒做的','味道以清新的柑橘香氣為主，融合了檸檬和青檸的酸甜風味，咬下後能感受到一種輕盈的「嘶嘶」氣泡感，如同在品嚐剛開瓶的汽水，最後留下一絲淡淡的甜味，就像剛喝完一口氣水後回味的那股清甜。','image/Soda_Cookie2.webp','2016-09-26','飲料'),(10,'image/Cream_Soda_Cookie.webp','奶油蘇打餅乾','奶油蘇打餅乾','如果你以為我忍耐軟弱那你就錯了',50,100,'成績優異、個性率真，同時又是皇家學院的學生代表，自然成為大家的榜樣，但這都是平時努力堅持不懈的成果','由深到淺的漸層色藍髮，加上髮尾的奶油就像夏日中席捲而來的海浪，身穿皇家學院的制服短裙和外套，頭上帶有皇家學院標誌的蝴蝶結，證明了她在學院中的地位','餅乾上的奶油不額外添加糖，使得其甜而不膩，另外加入的些許蘇打飲料讓味道中帶有蘇打飲料的清香，餅乾本身則帶了更多的空氣感，微妙的口感和豐富的層次，就像是喝一杯冰涼的奶油蘇打，清新卻又充滿滋味。','image/Cream_Soda_Cookie2.webp','2024-07-26','飲料'),(11,'image/Mint_Choco_Cookie.webp','薄荷巧克力餅乾','薄荷巧克力餅乾','我會隨時為您獻上美妙的音樂?',45,100,'不僅能演奏富麗堂皇的音樂，就連外表也同樣閃閃動人，即使被譽為天才但仍保持著謙遜的態度','薄荷綠和白色相間的頭髮給人一種清涼的感覺，身穿一套高雅的燕尾服，攜帶一把精緻的小提琴，琴身散發著微微的薄荷光芒，象徵他與音樂的緊密聯繫','濃郁的巧克力香氣與清涼的薄荷氣息完美結合，帶來一種獨特的平衡感，咬下他時，濃厚的巧克力層與清涼的薄荷糖霜同時融化在口中，既有深沉的甜味又帶著清涼的感覺，讓人感受到舒適而愉悅。','image/Mint_Choco_Cookie2.webp','2016-10-24','巧克力'),(12,'image/Dark_Choco_Cookie.webp','黑巧克力餅乾','黑巧克力餅乾','你是不是想幫我找回夢想？',40,100,'總是伴隨烏雲籠罩、閃電交加，集合了所有恐懼於一身的悲情餅乾','身體是濃郁的黑巧克力色，隱約散發著金屬般的光澤，手持的大劍由黑巧克力融合而成，刀刃鋒利且充滿壓迫感','味道帶著深沉的巧克力香氣，苦味濃郁卻不失細膩，隨後會慢慢滲出淡淡的甜味，形成獨特的層次感，質地密實而堅硬，像是一塊壓縮的黑巧克力磚，每一口都會留下濃厚的餘韻。','image/Dark_Choco_Cookie2.webp','2016-09-26','巧克力'),(13,'image/Herb_Cookie.webp','藥草餅乾','藥草餅乾','我正好需要裝藥草種子的東西呢',60,100,'相處上令人心情放鬆，堅信著每個又哭又笑的日常小事都是美化人生的催化劑','茶褐色的皮膚搭配深淺交錯的綠色頭髮，穿著胸前帶有綠芽的圍裙，手上還拿著一個種滿綠植的盆栽','用健康、不帶刺激性的有機農材料製成，充滿了天然的草本香氣，口感較為鬆軟，每一口都透著自然的氣息，留下的清香就像在草地上曬太陽感受到的放鬆與愉悅。','image/Herb_Cookie2.webp','2016-11-30','特殊'),(14,'image/Squid_Ink_Cookie.webp','墨魚餅乾','墨魚餅乾','我就說我什麼都不知道了',60,100,'空虛又憂傷，漫無目的的漂流，不知道自己為什麼在這裡，又要何去何從','墨魚的墨汁般深沉的墨黑色，表面上還帶有光滑的光澤，眼神的空洞、留下淚水和口水都在述說著自己的孤單','濃稠的墨汁使餅乾變得柔軟，帶著濃郁的海鮮風味，品嚐時還會感受到微妙的鹹味與甘美，最後口中會留下墨汁的餘韻，這種回甘不僅是海洋的味道，隱約帶有一絲煙燻香味，久久不散。','image/Squid_Ink_Cookie2.webp','2018-08-30','特殊'),(15,'image/Peppernut_Cookie.webp','胡椒雪球餅乾','胡椒雪球餅乾','我真的真的好喜歡為小餅乾挑選禮物',60,100,'原本是為了當上聖誕老公公而就讀雪花鈴聖誕學院，即使測驗不合格仍一派輕鬆，因為她在就讀過程中已經找到真正能夠感受到幸福的事物了','奶黃色和淺棕色搭配的頭髮被紅綠相間的蝴蝶結繫成兩個小糰子，頭上戴著與髮色相同並有紅色胡椒粒的貝雷帽，身著有絨毛毛邊的紅色連衣裙，手上還拿著要去裝飾聖誕樹的彩球掛飾','為打造冰涼的雪球感，餅乾經過冰箱冷藏，但卻依舊散發著薑餅的香氣和不過於乾澀的酥脆口感，濃烈的胡椒辛辣感和冰冷的糖霜在融化時的刺激，一入口時在口中同時交織，形成獨特的感官體驗，而後辛辣感消失由甜味取代，帶來多層次的味覺體驗。','image/Peppernut_Cookie2.webp','2024-12-01','節日限定'),(16,'image/Tiramisu_Cookie.webp','提拉米蘇餅乾','提拉米蘇餅乾','快速精準的配送就交給麋鹿貨運',60,100,'雖然是面無表情的把禮物一個一個擺在門口，但一次送這麼多禮物卻一個也沒漏，看來他想把愛傳遞給餅乾的心意，大概早就與麵團融為一體了吧','戴上了長有鹿角的提拉米蘇造型飛行帽，為了抵抗寒風穿上了厚厚的棕色系大衣，向下垂的眼神不是不滿只是沒有表情，通知一下，你的禮物可能已經出現在家門口了喔','加入了大量的馬斯卡彭起司，增添了濃厚的奶香，還混合了咖啡的微苦與可可粉的細膩，香甜的奶油、濕潤的手指餅乾與微苦的咖啡液完美交融，口感變化多端且令人驚喜，咖啡與奶油的餘味在口中停留，整體就像他本身的愛一樣深層。','image/Tiramisu_Cookie2.webp','2024-12-01','節日限定'),(17,'image/Pudding_Cookie.webp','布丁餅乾','布丁餅乾','叮叮噹！鈴聲多響亮?要幸福哦！',50,100,'在平安夜來臨的時候，所有餅乾都在等著聖誕老人，渴望成為聖誕老人的她總是忙著包禮物','戴上了既像鈴鐺也像布丁的帽子，帽子下的奶油正是她的頭髮，有一種藏不住的俏皮感，穿著聖誕老公公的制服，雙手拿著與帽子同款樣式的鈴鐺，擺著走路的姿勢，正要去誰家報佳音呢','布丁餅乾與統一布丁進行了合作，整體的味道與統一布丁一模一樣，除了布丁黃色部分的甜味，在尾韻還帶了焦糖的苦韻，讓口味上更有層次變化，口感上則是較為綿密與一般的薑餅不同，讓你能感受到冬日的溫馨與幸福。','image/Pudding_Cookie2.webp','2024-12-01','節日限定'),(18,'image/Eggnog_Cookie.webp','甜蛋飲餅乾','甜蛋飲餅乾','每個心意滿滿的禮物都值得收藏',55,100,'不畏寒冷，親自拜訪每一個窮鄉僻壤，只希望能為小餅乾們送上滿滿的禮物','龐大的身軀，赤裸著上身，穿上了聖誕氛圍感滿滿的長版開襟毛衣，用左手把裝滿禮物的包裹扛在肩上，準備出發去送禮物啦！','餅乾上的裝飾皆由奶油製成，一口咬下去先是奶油的綿密再是餅乾的酥脆，濃郁的牛奶味、甜味和雞蛋味接著撲鼻而來，並帶有淡淡的肉豆蔻及肉桂的香氣，品嚐完就像是一個溫暖的擁抱驅散了冬日的寒冷。','image/Eggnog_Cookie2.webp','2024-12-01','節日限定'),(19,'image/Lollipop_Cookie.webp','棒棒糖餅乾','棒棒糖餅乾','你很想要這個玩具吧？',50,100,'成天在店裡和小熊娃娃跑來跑去的她。有時會像發條停止運轉的玩具一樣，突然一動也不動地進入夢鄉。','身後插上了棒棒糖發條，整個餅乾不論是發條、頭髮以及裙子都帶著棒棒糖的螺旋紋，手上拿著的小熊娃娃是從玩具店拿來的，快去玩具店找她吧，她似乎有點孤單呢','融合了多種糖果的甜美而製成，為其帶來了豐富的層次感，第一口是果味的甜美，隨後糖霜的細膩感會層層併發，餅乾外殼脆而不硬，內部是細膩的糖霜，咬下去就能感受到甜蜜的內心，像是啃下一根經典的棒棒糖。','image/Lollipop_Cookie2.webp','2024-12-01','節日限定'),(20,'image/Stollen_Cookie.webp','史多倫麵包餅乾','史多倫麵包餅乾','我的駕駛技術可是職業級的哦',55,100,'只要一聽到火車汽笛聲就會揮灑著糖粉飛奔過去，對他來說，手裡握著操縱桿就像是收到禮物一樣開心','潔白的頭髮表層下藏著各種挑染，就像是灑滿糖粉的麵包，頭上戴著的是火車駕駛所帶的大盤帽，還裝飾上了史多倫麵包和可愛的鹿耳，身穿著帶有領帶的淺棕色連衣裙制服，腳上還穿著紅色的毛靴，努力地趕往火車中','製作過程中把頂級蜜漬杏仁和蔓越莓鑲進麵糰裡，因此充滿了果仁、莓果和香料的各種香氣，餅乾的質地柔軟就像剛出爐的麵包，咬下去時除了豐富的滋味外，內部的濕潤感讓口感更加地豐滿，咀嚼後表面的糖粉的甜味逐漸浮現與其他香氣融合，形成了一種和諧的味道。','image/Stollen_Cookie2.webp','2024-12-01','節日限定');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `set_created_date` BEFORE INSERT ON `products` FOR EACH ROW BEGIN
    IF NEW.created_date IS NULL THEN
        SET NEW.created_date = CURRENT_DATE();
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `randad`
--

DROP TABLE IF EXISTS `randad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `randad` (
  `adid` int NOT NULL,
  `file_path` varchar(45) NOT NULL,
  `ad_file` varchar(45) NOT NULL,
  `link` varchar(45) NOT NULL,
  `Alternate` text NOT NULL,
  `ADContent` text NOT NULL,
  PRIMARY KEY (`adid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `randad`
--

LOCK TABLES `randad` WRITE;
/*!40000 ALTER TABLE `randad` DISABLE KEYS */;
INSERT INTO `randad` VALUES (1,'image','T1.png','shop-t1.gg/','T1 shop','T1 shop'),(2,'image','Gen.png','en.gengshop.com/index.html','Gen shop','Gen shop'),(3,'image','HLE.png','wb-play.co.kr/hle.html','HLE shop','HLE shop');
/*!40000 ALTER TABLE `randad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visitor_counter`
--

DROP TABLE IF EXISTS `visitor_counter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visitor_counter` (
  `id` int NOT NULL,
  `count` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visitor_counter`
--

LOCK TABLES `visitor_counter` WRITE;
/*!40000 ALTER TABLE `visitor_counter` DISABLE KEYS */;
INSERT INTO `visitor_counter` VALUES (1,8);
/*!40000 ALTER TABLE `visitor_counter` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlist`
--

DROP TABLE IF EXISTS `wishlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlist` (
  `id` int NOT NULL,
  `product_id` int NOT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`,`product_id`),
  KEY `product_id_idx` (`product_id`),
  CONSTRAINT `product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlist`
--

LOCK TABLES `wishlist` WRITE;
/*!40000 ALTER TABLE `wishlist` DISABLE KEYS */;
INSERT INTO `wishlist` VALUES (0,2,'2025-05-31 16:33:28'),(0,4,'2025-05-31 22:10:15'),(0,9,'2025-05-31 22:20:52'),(0,20,'2025-05-31 22:41:26'),(50,3,'2025-06-04 01:00:08'),(50,5,'2025-06-04 01:00:13'),(50,6,'2025-06-04 01:00:44'),(436814,1,'2025-06-01 12:13:58'),(436814,2,'2025-06-01 12:14:44'),(711313,1,'2025-06-01 14:36:35');
/*!40000 ALTER TABLE `wishlist` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-06-08 19:30:04
