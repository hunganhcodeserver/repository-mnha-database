-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: csdl_t3_shop
-- ------------------------------------------------------
-- Server version	8.0.36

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
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `categoryName` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Điện thoại'),(2,'Laptop'),(3,'Máy tính bảng'),(4,'Tai nghe'),(5,'Phụ kiện');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `source_user` int DEFAULT NULL,
  `content` text NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `source_user` (`source_user`),
  CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`source_user`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES (1,1,'Xin chào, tôi cần tư vấn về sản phẩm iPhone 15 Pro','2025-05-11 20:54:08'),(2,2,'Chúng tôi đã có sản phẩm iPhone 15 Pro, bạn cần tư vấn cụ thể về vấn đề gì?','2025-05-11 20:54:08'),(3,1,'Tôi muốn biết sự khác biệt giữa phiên bản 128GB và 256GB','2025-05-11 20:54:08'),(4,2,'Phiên bản 256GB sẽ cho bạn nhiều không gian lưu trữ hơn, phù hợp nếu bạn quay video 4K nhiều','2025-05-11 20:54:08'),(5,3,'Tôi đang tìm mua một chiếc laptop để làm đồ họa, bạn có thể tư vấn mẫu nào tốt không?','2025-05-12 20:54:08'),(6,1,'MacBook Pro M3 là lựa chọn tốt cho công việc đồ họa với hiệu năng GPU mạnh mẽ','2025-05-12 20:54:08'),(7,3,'Cảm ơn bạn, mức giá của MacBook Pro M3 hiện tại là bao nhiêu?','2025-05-12 20:54:08'),(8,1,'Hiện tại giá của MacBook Pro M3 là 45.990.000đ cho phiên bản 14 inch','2025-05-12 20:54:08'),(9,2,'Tôi có thể mua Galaxy Tab S9 Ultra ở đâu?','2025-05-13 20:54:08'),(10,3,'Bạn có thể mua Galaxy Tab S9 Ultra tại cửa hàng chính hãng Samsung hoặc đặt online','2025-05-13 20:54:08'),(11,4,'hello','2025-05-15 00:37:42'),(12,4,'aaaa','2025-05-15 00:38:12');
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_images` (
  `id` int NOT NULL AUTO_INCREMENT,
  `url_path` varchar(255) NOT NULL,
  `product_id` int DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `product_images_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_images`
--

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
INSERT INTO `product_images` VALUES (1,'/images/iphone15pro_1.jpg',1,'2025-05-14 20:54:08'),(2,'/images/iphone15pro_2.jpg',1,'2025-05-14 20:54:08'),(3,'/images/galaxys24_1.jpg',2,'2025-05-14 20:54:08'),(4,'/images/galaxys24_2.jpg',2,'2025-05-14 20:54:08'),(5,'/images/xiaomi14_1.jpg',3,'2025-05-14 20:54:08'),(6,'/images/macbookprom3_1.jpg',7,'2025-05-14 20:54:08'),(7,'/images/macbookprom3_2.jpg',7,'2025-05-14 20:54:08'),(8,'/images/dellxps13_1.jpg',8,'2025-05-14 20:54:08'),(9,'/images/ipadprom2_1.jpg',13,'2025-05-14 20:54:08'),(10,'/images/galaxytabs9ultra_1.jpg',14,'2025-05-14 20:54:08'),(11,'/images/airpodspro2_1.jpg',19,'2025-05-14 20:54:08'),(12,'/images/sonyxm5_1.jpg',21,'2025-05-14 20:54:08'),(13,'/images/applecharger_1.jpg',25,'2025-05-14 20:54:08'),(14,'/images/ankerpowercore_1.jpg',27,'2025-05-14 20:54:08'),(15,'/images/iphonecase_1.jpg',28,'2025-05-14 20:54:08');
/*!40000 ALTER TABLE `product_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(40) NOT NULL,
  `description` text,
  `category_id` int DEFAULT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `units_in_stock` smallint DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'iPhone 15 Pro','Điện thoại iPhone 15 Pro với chip A17 Pro và camera 48MP',1,28990000.00,50,'2025-05-14 20:54:08'),(2,'Samsung Galaxy S24','Điện thoại Samsung Galaxy S24 với chip Snapdragon 8 Gen 3',1,22990000.00,60,'2025-05-14 20:54:08'),(3,'Xiaomi 14','Điện thoại Xiaomi 14 với chip Snapdragon 8 Gen 3',1,18990000.00,70,'2025-05-14 20:54:08'),(4,'OPPO Find X7','Điện thoại OPPO Find X7 với chip Dimensity 9300',1,21990000.00,45,'2025-05-14 20:54:08'),(5,'Google Pixel 8 Pro','Điện thoại Google Pixel 8 Pro với chip Tensor G3',1,23990000.00,30,'2025-05-14 20:54:08'),(6,'Vivo X100 Pro','Điện thoại Vivo X100 Pro với chip Dimensity 9300',1,19990000.00,55,'2025-05-14 20:54:08'),(7,'MacBook Pro M3','Laptop MacBook Pro với chip M3 và màn hình Liquid Retina XDR',2,45990000.00,20,'2025-05-14 20:54:08'),(8,'Dell XPS 13','Laptop Dell XPS 13 với Intel Core i7 thế hệ 13',2,35990000.00,25,'2025-05-14 20:54:08'),(9,'Lenovo ThinkPad X1 Carbon','Laptop Lenovo ThinkPad X1 Carbon thế hệ 11',2,38990000.00,15,'2025-05-14 20:54:08'),(10,'HP Spectre x360','Laptop HP Spectre x360 với Intel Evo',2,32990000.00,18,'2025-05-14 20:54:08'),(11,'Asus ROG Zephyrus G14','Laptop gaming Asus ROG Zephyrus G14 với AMD Ryzen 9',2,39990000.00,22,'2025-05-14 20:54:08'),(12,'Acer Swift 5','Laptop Acer Swift 5 với Intel Core i7 thế hệ 13',2,29990000.00,30,'2025-05-14 20:54:08'),(13,'iPad Pro M2','Máy tính bảng iPad Pro với chip M2 và màn hình Liquid Retina XDR',3,25990000.00,40,'2025-05-14 20:54:08'),(14,'Samsung Galaxy Tab S9 Ultra','Máy tính bảng Samsung Galaxy Tab S9 Ultra với S Pen',3,23990000.00,35,'2025-05-14 20:54:08'),(15,'Xiaomi Pad 6 Pro','Máy tính bảng Xiaomi Pad 6 Pro với chip Snapdragon 8+ Gen 1',3,12990000.00,45,'2025-05-14 20:54:08'),(16,'Lenovo Tab P12 Pro','Máy tính bảng Lenovo Tab P12 Pro với màn hình AMOLED 12.6 inch',3,14990000.00,25,'2025-05-14 20:54:08'),(17,'Microsoft Surface Pro 9','Máy tính bảng Microsoft Surface Pro 9 với Intel Core i7',3,27990000.00,20,'2025-05-14 20:54:08'),(18,'OPPO Pad 2','Máy tính bảng OPPO Pad 2 với chip Dimensity 9000',3,11990000.00,38,'2025-05-14 20:54:08'),(19,'AirPods Pro 2','Tai nghe AirPods Pro 2 với khả năng chống ồn chủ động',4,5990000.00,100,'2025-05-14 20:54:08'),(20,'Samsung Galaxy Buds3 Pro','Tai nghe Samsung Galaxy Buds3 Pro với âm thanh 360',4,4990000.00,110,'2025-05-14 20:54:08'),(21,'Sony WH-1000XM5','Tai nghe chụp tai Sony WH-1000XM5 với LDAC',4,8490000.00,75,'2025-05-14 20:54:08'),(22,'Bose QuietComfort Ultra','Tai nghe chụp tai Bose QuietComfort Ultra với khả năng chống ồn hàng đầu',4,9990000.00,60,'2025-05-14 20:54:08'),(23,'JBL Tour One M2','Tai nghe chụp tai JBL Tour One M2 với Hi-Res Audio',4,7490000.00,80,'2025-05-14 20:54:08'),(24,'Sennheiser Momentum 4','Tai nghe chụp tai Sennheiser Momentum 4 với thời lượng pin 60 giờ',4,8190000.00,65,'2025-05-14 20:54:08'),(25,'Sạc Apple 20W','Bộ sạc Apple 20W chuẩn USB-C',5,590000.00,200,'2025-05-14 20:54:08'),(26,'Sạc Samsung 45W','Bộ sạc Samsung 45W chuẩn USB-C cho điện thoại và máy tính bảng',5,790000.00,180,'2025-05-14 20:54:08'),(27,'Pin sạc dự phòng Anker PowerCore','Pin sạc dự phòng Anker PowerCore 20000mAh',5,1190000.00,150,'2025-05-14 20:54:08'),(28,'Ốp lưng iPhone 15 Pro','Ốp lưng silicone cho iPhone 15 Pro',5,290000.00,250,'2025-05-14 20:54:08'),(29,'Kính cường lực Galaxy S24','Kính cường lực Galaxy S24 chống xước và chống va đập',5,190000.00,300,'2025-05-14 20:54:08'),(30,'Dock sạc không dây Belkin','Dock sạc không dây Belkin 15W cho điện thoại và tai nghe',5,890000.00,120,'2025-05-14 20:54:08');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'user1','$2a$12$1Dl8pU9T/P3QGYoNnA9fKebpvFG4Eib/c7sQrBGjEz6XHmEoYBs/6','Nguyễn','Văn A','1990-01-15','2025-05-14 20:54:08'),(2,'user2','$2a$12$OY23pP9nJX5Wk1g4S2C4NeXpfJNuwZKt6P/XnMl/iq38L0XiQHI0.','Trần','Thị B','1992-05-20','2025-05-14 20:54:08'),(3,'user3','$2a$12$0kvNlBx4/uG9IhOZ.JGuzOc3v.e8vUZ6n7LBhSsvNRFqGz/67WECO','Lê','Hoàng C','1988-11-10','2025-05-14 20:54:08'),(4,'user4','$2b$12$/NKB5xAkQhBX6yjKbsk/.OEow0fMV7Nn5kKFIzzx2qaZDMXlS37Si','Vinh','Bui','2001-11-11','2025-05-15 00:13:51'),(5,'namnv','123456','Nam','Nguyen Van','2001-11-11','2025-05-15 00:13:51');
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

-- Dump completed on 2025-05-16  3:32:10
