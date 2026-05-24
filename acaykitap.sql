CREATE DATABASE  IF NOT EXISTS `acaykitap` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `acaykitap`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: acaykitap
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
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  `description` text COLLATE utf8mb4_turkish_ci,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Roman','Yerli ve yabancı romanlar',1),(2,'Kişisel Gelişim','Kişisel gelişim ve motivasyon kitapları',1),(3,'Tarih','Tarih ve biyografi kitapları',1),(4,'Bilim & Teknoloji','Bilim, teknoloji ve programlama kitapları',1),(5,'Çocuk Kitapları','Çocuklar için hikaye ve eğitim kitapları',1),(6,'Şiir','Şiir ve edebiyat kitapları',1),(7,'Mühendislik Kitapları','Mühendislik okuyan öğrenciler ve akademisyenler için kitaplar',1),(8,'Polisiye Kitapları','Polisiye kitapları',1);
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,10,1,65.00,65.00),(2,2,12,1,500.00,500.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `order_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('Beklemede','Hazırlanıyor','Kargoya Verildi','Tamamlandı','İptal Edildi') COLLATE utf8mb4_turkish_ci DEFAULT 'Beklemede',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,3,'2026-05-06 15:11:05',65.00,'Beklemede'),(2,4,'2026-05-24 14:01:21',500.00,'Beklemede');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `name` varchar(200) COLLATE utf8mb4_turkish_ci NOT NULL,
  `description` text COLLATE utf8mb4_turkish_ci,
  `price` decimal(10,2) NOT NULL,
  `stock` int DEFAULT '0',
  `image_url` varchar(255) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,'İnce Memed','Yaşar Kemal\'in başyapıtı. Toroslar\'ın eteklerinde geçen unutulmaz bir direniş hikayesi.',89.90,50,'ince-memed.jpg',1,'2026-05-05 17:05:31'),(2,1,'Tutunamayanlar','Oğuz Atay\'ın Türk edebiyatının en önemli romanlarından biri.',120.00,30,'tutunamayanlar.jpg',1,'2026-05-05 17:05:31'),(3,1,'Simyacı','Paulo Coelho\'nun dünya genelinde milyonlarca okuyucuya ulaşan eseri.',75.00,45,'simyaci.jpg',1,'2026-05-05 17:05:31'),(4,2,'Atom Alışkanlıklar','James Clear\'ın alışkanlık oluşturma üzerine çığır açan kitabı.',110.00,60,'atom-aliskanliklar.jpg',1,'2026-05-05 17:05:31'),(5,2,'Şimdi Burada Ol','Eckhart Tolle\'nin bilinç ve farkındalık üzerine eseri.',95.00,40,'simdi-burada-ol.jpg',1,'2026-05-05 17:05:31'),(6,3,'Osmanlı Tarihi','Osmanlı İmparatorluğu\'nun kuruluşundan yıkılışına kapsamlı bir anlatım.',150.00,25,'osmanli-tarihi.jpg',1,'2026-05-05 17:05:31'),(7,3,'Atatürk','Andrew Mango\'nun kapsamlı Atatürk biyografisi.',175.00,20,'ataturk.jpg',1,'2026-05-05 17:05:31'),(8,4,'Temiz Kod','Robert Martin\'in yazılım geliştirme prensipleri üzerine klasik eseri.',200.00,15,'temiz-kod.jpg',1,'2026-05-05 17:05:31'),(9,4,'Yapay Zeka','Yapay zeka ve makine öğrenmesine giriş kitabı.',185.00,20,'yapay-zeka.jpg',1,'2026-05-05 17:05:31'),(10,5,'Küçük Prens','Antoine de Saint-Exupéry\'nin tüm yaşlara hitap eden masalı.',65.00,79,'kucuk-prens.jpg',1,'2026-05-05 17:05:31'),(11,6,'Sabahattin Ali Şiirleri','Sabahattin Ali\'nin seçme şiirleri.',55.00,35,'sabahattin-ali-siir.jpg',1,'2026-05-05 17:05:31'),(12,7,'Bilgisayar Mühendisliğine Giriş','Bilgisayar ve Yazılım Mühendisliği Bölümleri için en temel kitap.',500.00,9,'muhgiris.jpg',1,'2026-05-06 15:17:46'),(13,8,'Yırtıcı Kuşlar Zamanı','Ahmet Ümit - Yırtıcı Kuşlar Zamanı',200.00,10,'yirticikuslar.jpg',1,'2026-05-24 14:04:06');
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
  `full_name` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_turkish_ci,
  `role` enum('customer','admin') COLLATE utf8mb4_turkish_ci DEFAULT 'customer',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin','admin@acaykitap.com','admin123','5551234567','İstanbul','admin','2026-05-05 17:05:31'),(2,'samet acay','asdas@gmail.com','1234','05343526986','dsfcsv','customer','2026-05-06 09:05:24'),(3,'cvcd','acay@gmail.com','1234','23ewdf24','sdv','customer','2026-05-06 15:10:48'),(4,'samet acay','samet@gmail.com','123','05427991698','samsun atakum körfez mahallesi','customer','2026-05-24 14:00:40');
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

-- Dump completed on 2026-05-24 17:28:11
