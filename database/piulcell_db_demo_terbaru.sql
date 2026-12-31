-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: piulcell_db
-- ------------------------------------------------------
-- Server version	8.0.30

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
-- Table structure for table `banners`
--

DROP TABLE IF EXISTS `banners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `banners` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_desktop` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_mobile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_text` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` enum('hero','promo','brand') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'hero',
  `sort_order` int DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banners`
--

LOCK TABLES `banners` WRITE;
/*!40000 ALTER TABLE `banners` DISABLE KEYS */;
INSERT INTO `banners` VALUES (1,'iPhone 15 Pro Max','Titanium. So strong. So light. So Pro.','banners_1781823763_3874.jpg','banners_1781823763_3874.jpg','/produk/iphone-15-pro-max','Beli Sekarang','hero',1,1,NULL,NULL,'2026-06-17 07:45:53'),(2,'Samsung Galaxy S24 Ultra','AI is now. Galaxy AI is here.','banner-s24.jpg','banner-s24-m.jpg','/produk/samsung-galaxy-s24-ultra','Lihat Detail','hero',2,1,NULL,NULL,'2026-06-17 07:45:53'),(3,'Flash Sale Weekend','Diskon hingga 30% untuk semua aksesoris','banner-promo.jpg','banner-promo-m.jpg','/katalog?kategori=aksesoris','Belanja Sekarang','promo',1,1,NULL,NULL,'2026-06-17 07:45:53');
/*!40000 ALTER TABLE `banners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `brands`
--

DROP TABLE IF EXISTS `brands`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brands` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_featured` tinyint(1) DEFAULT '0',
  `sort_order` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brands`
--

LOCK TABLES `brands` WRITE;
/*!40000 ALTER TABLE `brands` DISABLE KEYS */;
INSERT INTO `brands` VALUES (1,'Apple','apple','apple.svg','Premium smartphones dari Cupertino',1,1,'2026-06-17 07:45:53'),(2,'Samsung','samsung','samsung.svg','Inovasi Android kelas atas',1,2,'2026-06-17 07:45:53'),(3,'Xiaomi','xiaomi','xiaomi.svg','Spek tinggi, harga bersahabat',1,3,'2026-06-17 07:45:53'),(4,'OPPO','oppo','oppo.svg','Kamera selfie terbaik',1,4,'2026-06-17 07:45:53'),(5,'Vivo','vivo','vivo.svg','Stylish & powerful',1,5,'2026-06-17 07:45:53'),(6,'Realme','realme','realme.svg','Dare to leap',1,6,'2026-06-17 07:45:53'),(7,'Infinix','infinix','infinix.svg','Smartphone gaming terjangkau',0,7,'2026-06-17 07:45:53'),(8,'Google','google','google.svg','Pixel ÔÇö pure Android experience',0,8,'2026-06-17 07:45:53');
/*!40000 ALTER TABLE `brands` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carts`
--

DROP TABLE IF EXISTS `carts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned DEFAULT NULL,
  `session_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `variant_id` int unsigned NOT NULL,
  `quantity` int unsigned NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `variant_id` (`variant_id`),
  CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `carts_ibfk_2` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carts`
--

LOCK TABLES `carts` WRITE;
/*!40000 ALTER TABLE `carts` DISABLE KEYS */;
INSERT INTO `carts` VALUES (6,3,NULL,16,1,'2026-06-19 10:16:44','2026-06-19 10:16:44'),(8,4,NULL,22,1,'2026-06-21 06:57:14','2026-06-21 06:57:14'),(9,3,NULL,23,2,'2026-12-02 04:36:48','2026-12-02 04:39:32');
/*!40000 ALTER TABLE `carts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` int unsigned DEFAULT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) DEFAULT '1',
  `sort_order` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `parent_id` (`parent_id`),
  CONSTRAINT `categories_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,NULL,'Smartphone','smartphone','phone',NULL,'Semua jenis HP terbaru',1,1,'2026-06-17 07:45:53'),(2,NULL,'Tablet','tablet','tablet-landscape',NULL,'iPad & tablet Android',1,2,'2026-06-17 07:45:53'),(3,NULL,'Aksesoris','aksesoris','plug',NULL,'Charger, kabel, headset, dll',1,3,'2026-06-17 07:45:53'),(4,NULL,'Audio','audio','headphones',NULL,'TWS, headset, speaker',1,4,'2026-06-17 07:45:53'),(5,NULL,'Wearable','wearable','watch',NULL,'Smartwatch & smartband',1,5,'2026-06-17 07:45:53');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned NOT NULL,
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,1,'new_order','Pesanan Baru','Pesanan #PIUL-20260617-6255 dari Andi Pembeli','/admin/orders/1',0,'2026-06-17 08:05:33'),(2,2,'new_order','Pesanan Baru','Pesanan #PIUL-20260617-6255 dari Andi Pembeli','/admin/orders/1',1,'2026-06-17 08:05:33'),(3,1,'new_order','Pesanan Baru','Pesanan #PIUL-20260617-2117 dari Andi Pembeli','/admin/orders/2',0,'2026-06-17 08:06:29'),(4,2,'new_order','Pesanan Baru','Pesanan #PIUL-20260617-2117 dari Andi Pembeli','/admin/orders/2',1,'2026-06-17 08:06:29'),(5,1,'new_order','Pesanan Baru','Pesanan #PIUL-20260617-8496 dari Andi Pembeli','/admin/orders/3',0,'2026-06-17 08:07:31'),(6,2,'new_order','Pesanan Baru','Pesanan #PIUL-20260617-8496 dari Andi Pembeli','/admin/orders/3',1,'2026-06-17 08:07:31'),(7,1,'payment_proof','Bukti Bayar Baru','Order #PIUL-20260617-8496 menunggu verifikasi pembayaran','/admin/payments/pending',0,'2026-06-17 08:10:15'),(8,2,'payment_proof','Bukti Bayar Baru','Order #PIUL-20260617-8496 menunggu verifikasi pembayaran','/admin/payments/pending',1,'2026-06-17 08:10:15'),(9,3,'order_update','Status Pesanan: Sedang Diproses','Pesanan #PIUL-20260617-8496 kini Sedang Diproses','/akun/pesanan/3',1,'2026-06-17 08:11:30'),(10,3,'order_update','Status Pesanan: Dikirim','Pesanan #PIUL-20260617-8496 kini Dikirim','/akun/pesanan/3',1,'2026-06-17 08:11:44'),(11,3,'payment_verified','Pembayaran Dikonfirmasi','Pesanan #PIUL-20260617-8496 sedang diproses.','/akun/pesanan/3',1,'2026-06-17 08:12:14'),(12,3,'order_update','Status Pesanan: Dikirim','Pesanan #PIUL-20260617-8496 kini Dikirim','/akun/pesanan/3',1,'2026-06-17 08:12:32'),(13,1,'new_order','Pesanan Baru','Pesanan #PIUL-20260619-5023 dari Andi Pembeli','/admin/orders/4',0,'2026-06-19 02:11:51'),(14,2,'new_order','Pesanan Baru','Pesanan #PIUL-20260619-5023 dari Andi Pembeli','/admin/orders/4',1,'2026-06-19 02:11:51'),(15,1,'new_order','Pesanan Baru','Pesanan #PIUL-20260620-3586 dari Santar Goblag','/admin/orders/5',0,'2026-06-20 00:06:37'),(16,2,'new_order','Pesanan Baru','Pesanan #PIUL-20260620-3586 dari Santar Goblag','/admin/orders/5',1,'2026-06-20 00:06:37'),(17,4,'order_update','Status Pesanan: Sedang Diproses','Pesanan #PIUL-20260620-3586 kini Sedang Diproses','/akun/pesanan/5',0,'2026-06-20 00:07:27'),(18,4,'order_update','Status Pesanan: Dikirim','Pesanan #PIUL-20260620-3586 kini Dikirim','/akun/pesanan/5',0,'2026-06-20 00:07:39'),(19,4,'order_update','Status Pesanan: Dikirim','Pesanan #PIUL-20260620-3586 kini Dikirim','/akun/pesanan/5',0,'2026-11-25 11:32:17');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int unsigned NOT NULL,
  `variant_id` int unsigned NOT NULL,
  `product_id` int unsigned NOT NULL,
  `product_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `variant_combination` json NOT NULL,
  `price` decimal(12,0) NOT NULL,
  `quantity` int unsigned NOT NULL,
  `subtotal` decimal(14,0) NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `variant_id` (`variant_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`),
  CONSTRAINT `order_items_ibfk_3` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,11,4,'OPPO Reno 11 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Rock Grey\", \"Storage\": \"512GB\"}',9499000,1,9499000,'opporeno11pro-grey.jpg'),(2,2,22,9,'AirPods Pro 2','{\"Warna\": \"White\"}',3999000,1,3999000,'airpodspro2.jpg'),(3,3,10,4,'OPPO Reno 11 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Pearl White\", \"Storage\": \"256GB\"}',8499000,1,8499000,'opporeno11pro-white.jpg'),(4,4,24,10,'Samsung Galaxy Watch 6','{\"Warna\": \"Silver\"}',3999000,1,3999000,'galaxywatch6-silver.jpg'),(5,5,19,8,'Redmi Note 13 Pro','{\"RAM\": \"8GB\", \"Warna\": \"Midnight Black\", \"Storage\": \"256GB\"}',3899000,1,3899000,'redminote13pro-black.jpg'),(6,6,5,2,'Samsung Galaxy S24 Ultra','{\"RAM\": \"12GB\", \"Warna\": \"Titanium Black\", \"Storage\": \"256GB\"}',19999000,1,19999000,'s24ultra.jpg'),(7,7,21,8,'Redmi Note 13 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Forest Green\", \"Storage\": \"256GB\"}',4299000,1,4299000,'redminote13pro.jpg'),(8,8,23,10,'Samsung Galaxy Watch 6','{\"Warna\": \"Graphite\"}',3999000,1,3999000,'galaxywatch6.jpg'),(9,9,17,7,'Samsung Galaxy A55 5G','{\"RAM\": \"8GB\", \"Warna\": \"Navy\", \"Storage\": \"256GB\"}',5499000,1,5499000,'galaxya55.jpg'),(10,10,23,10,'Samsung Galaxy Watch 6','{\"Warna\": \"Graphite\"}',3999000,1,3999000,'galaxywatch6.jpg'),(11,11,19,8,'Redmi Note 13 Pro','{\"RAM\": \"8GB\", \"Warna\": \"Midnight Black\", \"Storage\": \"256GB\"}',3899000,1,3899000,'redminote13pro-black.jpg'),(12,12,5,2,'Samsung Galaxy S24 Ultra','{\"RAM\": \"12GB\", \"Warna\": \"Titanium Black\", \"Storage\": \"256GB\"}',19999000,1,19999000,'s24ultra.jpg'),(13,13,12,5,'Vivo X100 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Asteroid Black\", \"Storage\": \"256GB\"}',13999000,1,13999000,'vivox100pro.jpg'),(14,14,23,10,'Samsung Galaxy Watch 6','{\"Warna\": \"Graphite\"}',3999000,2,7998000,'galaxywatch6.jpg'),(15,15,16,7,'Samsung Galaxy A55 5G','{\"RAM\": \"8GB\", \"Warna\": \"Iceblue\", \"Storage\": \"128GB\"}',4999000,1,4999000,'galaxya55.jpg'),(16,16,17,7,'Samsung Galaxy A55 5G','{\"RAM\": \"8GB\", \"Warna\": \"Navy\", \"Storage\": \"256GB\"}',5499000,1,5499000,'galaxya55.jpg'),(17,17,19,8,'Redmi Note 13 Pro','{\"RAM\": \"8GB\", \"Warna\": \"Midnight Black\", \"Storage\": \"256GB\"}',3899000,1,3899000,'redminote13pro-black.jpg'),(18,18,5,2,'Samsung Galaxy S24 Ultra','{\"RAM\": \"12GB\", \"Warna\": \"Titanium Black\", \"Storage\": \"256GB\"}',19999000,1,19999000,'s24ultra.jpg'),(19,19,8,3,'Xiaomi 14 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Black\", \"Storage\": \"256GB\"}',13499000,1,13499000,'xiaomi14pro.jpg'),(20,20,10,4,'OPPO Reno 11 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Pearl White\", \"Storage\": \"256GB\"}',8499000,1,8499000,'opporeno11pro-white.jpg'),(21,21,23,10,'Samsung Galaxy Watch 6','{\"Warna\": \"Graphite\"}',3999000,1,3999000,'galaxywatch6.jpg'),(22,22,10,4,'OPPO Reno 11 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Pearl White\", \"Storage\": \"256GB\"}',8499000,1,8499000,'opporeno11pro-white.jpg'),(23,23,12,5,'Vivo X100 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Asteroid Black\", \"Storage\": \"256GB\"}',13999000,1,13999000,'vivox100pro.jpg'),(24,24,10,4,'OPPO Reno 11 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Pearl White\", \"Storage\": \"256GB\"}',8499000,1,8499000,'opporeno11pro-white.jpg'),(25,25,22,9,'AirPods Pro 2','{\"Warna\": \"White\"}',3999000,1,3999000,'airpodspro2.jpg'),(26,26,22,9,'AirPods Pro 2','{\"Warna\": \"White\"}',3999000,1,3999000,'airpodspro2.jpg'),(27,27,8,3,'Xiaomi 14 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Black\", \"Storage\": \"256GB\"}',13499000,1,13499000,'xiaomi14pro.jpg'),(28,28,22,9,'AirPods Pro 2','{\"Warna\": \"White\"}',3999000,1,3999000,'airpodspro2.jpg'),(29,29,10,4,'OPPO Reno 11 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Pearl White\", \"Storage\": \"256GB\"}',8499000,1,8499000,'opporeno11pro-white.jpg'),(30,30,19,8,'Redmi Note 13 Pro','{\"RAM\": \"8GB\", \"Warna\": \"Midnight Black\", \"Storage\": \"256GB\"}',3899000,1,3899000,'redminote13pro-black.jpg'),(31,31,17,7,'Samsung Galaxy A55 5G','{\"RAM\": \"8GB\", \"Warna\": \"Navy\", \"Storage\": \"256GB\"}',5499000,1,5499000,'galaxya55.jpg'),(32,32,19,8,'Redmi Note 13 Pro','{\"RAM\": \"8GB\", \"Warna\": \"Midnight Black\", \"Storage\": \"256GB\"}',3899000,1,3899000,'redminote13pro-black.jpg'),(33,33,10,4,'OPPO Reno 11 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Pearl White\", \"Storage\": \"256GB\"}',8499000,1,8499000,'opporeno11pro-white.jpg'),(34,34,5,2,'Samsung Galaxy S24 Ultra','{\"RAM\": \"12GB\", \"Warna\": \"Titanium Black\", \"Storage\": \"256GB\"}',19999000,1,19999000,'s24ultra.jpg'),(35,35,17,7,'Samsung Galaxy A55 5G','{\"RAM\": \"8GB\", \"Warna\": \"Navy\", \"Storage\": \"256GB\"}',5499000,1,5499000,'galaxya55.jpg'),(36,36,17,7,'Samsung Galaxy A55 5G','{\"RAM\": \"8GB\", \"Warna\": \"Navy\", \"Storage\": \"256GB\"}',5499000,1,5499000,'galaxya55.jpg'),(37,37,5,2,'Samsung Galaxy S24 Ultra','{\"RAM\": \"12GB\", \"Warna\": \"Titanium Black\", \"Storage\": \"256GB\"}',19999000,1,19999000,'s24ultra.jpg'),(38,38,8,3,'Xiaomi 14 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Black\", \"Storage\": \"256GB\"}',13499000,1,13499000,'xiaomi14pro.jpg'),(39,39,17,7,'Samsung Galaxy A55 5G','{\"RAM\": \"8GB\", \"Warna\": \"Navy\", \"Storage\": \"256GB\"}',5499000,1,5499000,'galaxya55.jpg'),(40,40,8,3,'Xiaomi 14 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Black\", \"Storage\": \"256GB\"}',13499000,1,13499000,'xiaomi14pro.jpg'),(41,41,10,4,'OPPO Reno 11 Pro','{\"RAM\": \"12GB\", \"Warna\": \"Pearl White\", \"Storage\": \"256GB\"}',8499000,1,8499000,'opporeno11pro-white.jpg');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_logs`
--

DROP TABLE IF EXISTS `order_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_logs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int unsigned NOT NULL,
  `status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_by` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `order_logs_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=179 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_logs`
--

LOCK TABLES `order_logs` WRITE;
/*!40000 ALTER TABLE `order_logs` DISABLE KEYS */;
INSERT INTO `order_logs` VALUES (1,1,'pending','Pesanan dibuat. Metode: QRIS',3,'2026-06-17 08:05:33'),(2,2,'pending','Pesanan dibuat. Metode: Transfer Bank',3,'2026-06-17 08:06:29'),(3,1,'cancelled','Dibatalkan oleh buyer',3,'2026-06-17 08:07:01'),(4,3,'pending','Pesanan dibuat. Metode: QRIS',3,'2026-06-17 08:07:31'),(5,3,'confirmed','Bukti bayar diupload, menunggu verifikasi admin',3,'2026-06-17 08:10:15'),(6,3,'processing','Status diupdate',2,'2026-06-17 08:11:30'),(7,3,'shipped','Status diupdate',2,'2026-06-17 08:11:44'),(8,3,'tracking','Resi: 1234567890',2,'2026-06-17 08:11:58'),(9,3,'processing','Pembayaran diverifikasi admin',2,'2026-06-17 08:12:14'),(10,3,'tracking','Resi: 1234567890',2,'2026-06-17 08:12:24'),(11,3,'shipped','Status diupdate',2,'2026-06-17 08:12:32'),(12,3,'delivered','Buyer mengkonfirmasi pesanan diterima',3,'2026-06-17 08:13:49'),(13,4,'pending','Pesanan dibuat. Metode: QRIS',3,'2026-06-19 02:11:51'),(14,5,'pending','Pesanan dibuat. Metode: Bayar di Tempat (COD)',4,'2026-06-20 00:06:37'),(15,5,'processing','Status diupdate',2,'2026-06-20 00:07:27'),(16,5,'shipped','Status diupdate',2,'2026-06-20 00:07:39'),(17,5,'shipped','Status diupdate',2,'2026-11-25 11:32:17'),(18,6,'pending',NULL,2,'2026-07-08 03:35:00'),(19,6,'confirmed',NULL,2,'2026-07-08 05:35:00'),(20,6,'processing',NULL,2,'2026-07-08 08:35:00'),(21,6,'shipped',NULL,2,'2026-07-09 03:35:00'),(22,6,'delivered',NULL,2,'2026-07-10 03:35:00'),(23,7,'pending',NULL,2,'2026-07-14 02:52:00'),(24,7,'confirmed',NULL,2,'2026-07-14 04:52:00'),(25,7,'processing',NULL,2,'2026-07-14 07:52:00'),(26,7,'shipped',NULL,2,'2026-07-15 02:52:00'),(27,7,'delivered',NULL,2,'2026-07-16 02:52:00'),(28,8,'pending',NULL,2,'2026-07-14 08:04:00'),(29,8,'confirmed',NULL,2,'2026-07-14 10:04:00'),(30,8,'processing',NULL,2,'2026-07-14 13:04:00'),(31,8,'shipped',NULL,2,'2026-07-15 08:04:00'),(32,8,'delivered',NULL,2,'2026-07-16 08:04:00'),(33,9,'pending',NULL,2,'2026-08-02 11:37:00'),(34,9,'confirmed',NULL,2,'2026-08-02 13:37:00'),(35,9,'processing',NULL,2,'2026-08-02 16:37:00'),(36,9,'shipped',NULL,2,'2026-08-03 11:37:00'),(37,9,'delivered',NULL,2,'2026-08-04 11:37:00'),(38,10,'pending',NULL,2,'2026-08-13 02:14:00'),(39,10,'confirmed',NULL,2,'2026-08-13 04:14:00'),(40,10,'processing',NULL,2,'2026-08-13 07:14:00'),(41,10,'shipped',NULL,2,'2026-08-14 02:14:00'),(42,10,'delivered',NULL,2,'2026-08-15 02:14:00'),(43,11,'pending',NULL,2,'2026-08-19 03:14:00'),(44,11,'confirmed',NULL,2,'2026-08-19 05:14:00'),(45,11,'processing',NULL,2,'2026-08-19 08:14:00'),(46,11,'shipped',NULL,2,'2026-08-20 03:14:00'),(47,11,'delivered',NULL,2,'2026-08-21 03:14:00'),(48,12,'pending',NULL,2,'2026-08-21 12:37:00'),(49,12,'confirmed',NULL,2,'2026-08-21 14:37:00'),(50,12,'processing',NULL,2,'2026-08-21 17:37:00'),(51,12,'shipped',NULL,2,'2026-08-22 12:37:00'),(52,12,'delivered',NULL,2,'2026-08-23 12:37:00'),(53,13,'pending',NULL,2,'2026-09-02 10:54:00'),(54,13,'confirmed',NULL,2,'2026-09-02 12:54:00'),(55,13,'processing',NULL,2,'2026-09-02 15:54:00'),(56,13,'shipped',NULL,2,'2026-09-03 10:54:00'),(57,13,'delivered',NULL,2,'2026-09-04 10:54:00'),(58,14,'pending',NULL,2,'2026-09-05 06:26:00'),(59,14,'confirmed',NULL,2,'2026-09-05 08:26:00'),(60,14,'processing',NULL,2,'2026-09-05 11:26:00'),(61,14,'shipped',NULL,2,'2026-09-06 06:26:00'),(62,14,'delivered',NULL,2,'2026-09-07 06:26:00'),(63,15,'pending',NULL,2,'2026-09-05 10:07:00'),(64,15,'confirmed',NULL,2,'2026-09-05 12:07:00'),(65,15,'processing',NULL,2,'2026-09-05 15:07:00'),(66,15,'shipped',NULL,2,'2026-09-06 10:07:00'),(67,15,'delivered',NULL,2,'2026-09-07 10:07:00'),(68,16,'pending',NULL,2,'2026-09-19 06:35:00'),(69,16,'confirmed',NULL,2,'2026-09-19 08:35:00'),(70,16,'processing',NULL,2,'2026-09-19 11:35:00'),(71,16,'shipped',NULL,2,'2026-09-20 06:35:00'),(72,16,'delivered',NULL,2,'2026-09-21 06:35:00'),(73,17,'pending',NULL,2,'2026-09-27 12:11:00'),(74,17,'confirmed',NULL,2,'2026-09-27 14:11:00'),(75,17,'processing',NULL,2,'2026-09-27 17:11:00'),(76,17,'shipped',NULL,2,'2026-09-28 12:11:00'),(77,17,'delivered',NULL,2,'2026-09-29 12:11:00'),(78,18,'pending',NULL,2,'2026-10-03 11:03:00'),(79,18,'confirmed',NULL,2,'2026-10-03 13:03:00'),(80,18,'processing',NULL,2,'2026-10-03 16:03:00'),(81,18,'shipped',NULL,2,'2026-10-04 11:03:00'),(82,18,'delivered',NULL,2,'2026-10-05 11:03:00'),(83,19,'pending',NULL,2,'2026-10-04 10:45:00'),(84,19,'confirmed',NULL,2,'2026-10-04 12:45:00'),(85,19,'processing',NULL,2,'2026-10-04 15:45:00'),(86,19,'shipped',NULL,2,'2026-10-05 10:45:00'),(87,19,'delivered',NULL,2,'2026-10-06 10:45:00'),(88,20,'pending',NULL,2,'2026-10-04 11:36:00'),(89,20,'confirmed',NULL,2,'2026-10-04 13:36:00'),(90,20,'processing',NULL,2,'2026-10-04 16:36:00'),(91,20,'shipped',NULL,2,'2026-10-05 11:36:00'),(92,20,'delivered',NULL,2,'2026-10-06 11:36:00'),(93,21,'pending',NULL,2,'2026-10-20 05:31:00'),(94,21,'confirmed',NULL,2,'2026-10-20 07:31:00'),(95,21,'processing',NULL,2,'2026-10-20 10:31:00'),(96,21,'shipped',NULL,2,'2026-10-21 05:31:00'),(97,21,'delivered',NULL,2,'2026-10-22 05:31:00'),(98,22,'pending',NULL,2,'2026-10-21 05:23:00'),(99,22,'confirmed',NULL,2,'2026-10-21 07:23:00'),(100,22,'processing',NULL,2,'2026-10-21 10:23:00'),(101,22,'shipped',NULL,2,'2026-10-22 05:23:00'),(102,22,'delivered',NULL,2,'2026-10-23 05:23:00'),(103,23,'pending',NULL,2,'2026-10-22 10:27:00'),(104,23,'confirmed',NULL,2,'2026-10-22 12:27:00'),(105,23,'processing',NULL,2,'2026-10-22 15:27:00'),(106,23,'shipped',NULL,2,'2026-10-23 10:27:00'),(107,23,'delivered',NULL,2,'2026-10-24 10:27:00'),(108,24,'pending',NULL,2,'2026-11-06 13:49:00'),(109,24,'confirmed',NULL,2,'2026-11-06 15:49:00'),(110,24,'processing',NULL,2,'2026-11-06 18:49:00'),(111,24,'shipped',NULL,2,'2026-11-07 13:49:00'),(112,24,'delivered',NULL,2,'2026-11-08 13:49:00'),(113,25,'pending',NULL,2,'2026-11-08 03:36:00'),(114,25,'confirmed',NULL,2,'2026-11-08 05:36:00'),(115,25,'processing',NULL,2,'2026-11-08 08:36:00'),(116,25,'shipped',NULL,2,'2026-11-09 03:36:00'),(117,25,'delivered',NULL,2,'2026-11-10 03:36:00'),(118,26,'pending',NULL,2,'2026-11-10 05:50:00'),(119,26,'confirmed',NULL,2,'2026-11-10 07:50:00'),(120,26,'processing',NULL,2,'2026-11-10 10:50:00'),(121,26,'shipped',NULL,2,'2026-11-11 05:50:00'),(122,26,'delivered',NULL,2,'2026-11-12 05:50:00'),(123,27,'pending',NULL,2,'2026-11-10 10:31:00'),(124,27,'confirmed',NULL,2,'2026-11-10 12:31:00'),(125,27,'processing',NULL,2,'2026-11-10 15:31:00'),(126,27,'shipped',NULL,2,'2026-11-11 10:31:00'),(127,27,'delivered',NULL,2,'2026-11-12 10:31:00'),(128,28,'pending',NULL,2,'2026-11-10 11:04:00'),(129,28,'confirmed',NULL,2,'2026-11-10 13:04:00'),(130,28,'processing',NULL,2,'2026-11-10 16:04:00'),(131,28,'shipped',NULL,2,'2026-11-11 11:04:00'),(132,28,'delivered',NULL,2,'2026-11-12 11:04:00'),(133,29,'pending',NULL,2,'2026-11-11 13:28:00'),(134,29,'confirmed',NULL,2,'2026-11-11 15:28:00'),(135,29,'processing',NULL,2,'2026-11-11 18:28:00'),(136,29,'shipped',NULL,2,'2026-11-12 13:28:00'),(137,29,'delivered',NULL,2,'2026-11-13 13:28:00'),(138,30,'pending',NULL,2,'2026-11-19 09:23:00'),(139,30,'confirmed',NULL,2,'2026-11-19 11:23:00'),(140,30,'processing',NULL,2,'2026-11-19 14:23:00'),(141,30,'shipped',NULL,2,'2026-11-20 09:23:00'),(142,30,'delivered',NULL,2,'2026-11-21 09:23:00'),(143,31,'pending',NULL,2,'2026-11-25 07:29:00'),(144,31,'confirmed',NULL,2,'2026-11-25 09:29:00'),(145,31,'processing',NULL,2,'2026-11-25 12:29:00'),(146,31,'shipped',NULL,2,'2026-11-26 07:29:00'),(147,31,'delivered',NULL,2,'2026-11-27 07:29:00'),(148,32,'pending',NULL,2,'2026-11-26 02:00:00'),(149,32,'confirmed',NULL,2,'2026-11-26 04:00:00'),(150,32,'processing',NULL,2,'2026-11-26 07:00:00'),(151,32,'shipped',NULL,2,'2026-11-27 02:00:00'),(152,32,'delivered',NULL,2,'2026-11-28 02:00:00'),(153,33,'pending',NULL,2,'2026-11-26 22:00:00'),(154,33,'confirmed',NULL,2,'2026-11-27 00:00:00'),(155,33,'processing',NULL,2,'2026-11-27 03:00:00'),(156,33,'shipped',NULL,2,'2026-11-27 22:00:00'),(157,33,'delivered',NULL,2,'2026-11-28 22:00:00'),(158,34,'pending',NULL,2,'2026-11-27 23:00:00'),(159,34,'confirmed',NULL,2,'2026-11-28 01:00:00'),(160,34,'processing',NULL,2,'2026-11-28 04:00:00'),(161,34,'shipped',NULL,2,'2026-11-28 23:00:00'),(162,35,'pending',NULL,2,'2026-11-29 01:00:00'),(163,35,'confirmed',NULL,2,'2026-11-29 03:00:00'),(164,35,'processing',NULL,2,'2026-11-29 06:00:00'),(165,35,'shipped',NULL,2,'2026-11-30 01:00:00'),(166,35,'delivered',NULL,2,'2026-12-01 01:00:00'),(167,36,'pending',NULL,2,'2026-11-30 00:00:00'),(168,36,'confirmed',NULL,2,'2026-11-30 02:00:00'),(169,36,'processing',NULL,2,'2026-11-30 05:00:00'),(170,37,'pending',NULL,2,'2026-11-30 23:00:00'),(171,37,'confirmed',NULL,2,'2026-12-01 01:00:00'),(172,38,'pending',NULL,2,'2026-12-01 01:00:00'),(173,38,'confirmed',NULL,2,'2026-12-01 03:00:00'),(174,38,'processing',NULL,2,'2026-12-01 06:00:00'),(175,38,'shipped',NULL,2,'2026-12-02 01:00:00'),(176,39,'pending','Pesanan dibuat',NULL,'2026-12-02 04:39:01'),(177,40,'pending','Bukti pembayaran diunggah',NULL,'2026-12-01 23:00:00'),(178,41,'pending','Bukti pembayaran diunggah',NULL,'2026-12-02 02:00:00');
/*!40000 ALTER TABLE `order_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_number` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int unsigned NOT NULL,
  `status` enum('pending','confirmed','processing','shipped','delivered','cancelled','refunded') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `subtotal` decimal(14,0) NOT NULL,
  `shipping_cost` decimal(10,0) NOT NULL DEFAULT '0',
  `discount` decimal(10,0) NOT NULL DEFAULT '0',
  `tax` decimal(10,0) NOT NULL DEFAULT '0',
  `total` decimal(14,0) NOT NULL,
  `voucher_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `voucher_id` int unsigned DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `ship_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ship_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ship_province` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ship_city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ship_district` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ship_postal` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ship_address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ship_lat` decimal(10,8) DEFAULT NULL,
  `ship_lng` decimal(11,8) DEFAULT NULL,
  `courier` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `courier_service` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tracking_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipped_at` datetime DEFAULT NULL,
  `delivered_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_number` (`order_number`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'PIUL-20260617-6255',3,'cancelled',9499000,0,0,0,9499000,NULL,NULL,'','Andi Pembeli','081377889900','DKI Jakarta','Jakarta Selatan','Cilandak','12430','Jl. RS Fatmawati No. 12, RT 02/RW 05',-6.29753800,106.79595900,'Internal',NULL,NULL,NULL,NULL,'2026-06-17 08:05:33','2026-06-17 08:07:01'),(2,'PIUL-20260617-2117',3,'pending',3999000,0,0,0,3999000,NULL,NULL,'','Andi Pembeli','081377889900','DKI Jakarta','Jakarta Selatan','Cilandak','12430','Jl. RS Fatmawati No. 12, RT 02/RW 05',-6.29753800,106.79595900,'Internal',NULL,NULL,NULL,NULL,'2026-06-17 08:06:29','2026-06-17 08:06:29'),(3,'PIUL-20260617-8496',3,'delivered',8499000,0,0,0,8499000,NULL,NULL,'','Andi Pembeli','081377889900','DKI Jakarta','Jakarta Selatan','Cilandak','12430','Jl. RS Fatmawati No. 12, RT 02/RW 05',-6.29753800,106.79595900,'Internal','reg','1234567890','2026-06-17 08:12:32','2026-06-17 08:13:49','2026-06-17 08:07:31','2026-06-17 08:13:49'),(4,'PIUL-20260619-5023',3,'pending',3999000,25000,0,0,4024000,NULL,NULL,'','Santar','087810697362','West Java','West Java','Kuningan','45559','Jalan Raya Desa Ciwiru, Dusun Karang Munggaran, Desa Ciwiru, Kecamatan Pasawahan, Kabupaten Kuningan',-6.80416250,108.42775960,'Internal',NULL,NULL,NULL,NULL,'2026-06-19 02:11:51','2026-06-19 02:11:51'),(5,'PIUL-20260620-3586',4,'shipped',3899000,10000,0,0,3909000,NULL,NULL,'','Bantat','087883185732','West Java','West Java','Kuningan','431213','Puncak',-6.97148880,108.43420660,'Internal',NULL,NULL,'2026-11-25 12:32:17',NULL,'2026-06-20 00:06:37','2026-11-25 11:32:17'),(6,'PIUL-20260708-6140',7,'delivered',19999000,25000,0,0,20024000,NULL,NULL,NULL,'Dewi Lestari','081234500103','Jawa Barat','Kabupaten Kuningan','Cigugur','45511','Jl. Raya Cigugur No. 45',NULL,NULL,'JNE','REG','JNE7847766477','2026-07-09 10:35:00','2026-07-10 10:35:00','2026-07-08 03:35:00','2026-07-08 03:35:00'),(7,'PIUL-20260714-5422',8,'delivered',4299000,0,0,0,4299000,NULL,NULL,NULL,'Fajar Ramadhan','081234500104','Jawa Barat','Kabupaten Kuningan','Jalaksana','45511','Jl. Raya Jalaksana No. 3',NULL,NULL,'JNE','REG','JNE9850507787','2026-07-15 09:52:00','2026-07-16 09:52:00','2026-07-14 02:52:00','2026-07-14 02:52:00'),(8,'PIUL-20260714-8301',7,'delivered',3999000,25000,0,0,4024000,NULL,NULL,NULL,'Dewi Lestari','081234500103','Jawa Barat','Kabupaten Kuningan','Cigugur','45511','Jl. Raya Cigugur No. 45',NULL,NULL,'JNE','REG','JNE2490376253','2026-07-15 15:04:00','2026-07-16 15:04:00','2026-07-14 08:04:00','2026-07-14 08:04:00'),(9,'PIUL-20260802-2918',8,'delivered',5499000,10000,200000,0,5309000,'PIULCELL10',NULL,NULL,'Fajar Ramadhan','081234500104','Jawa Barat','Kabupaten Kuningan','Jalaksana','45511','Jl. Raya Jalaksana No. 3',NULL,NULL,'JNE','REG','JNE2234510745','2026-08-03 18:37:00','2026-08-04 18:37:00','2026-08-02 11:37:00','2026-08-02 11:37:00'),(10,'PIUL-20260813-9134',5,'delivered',3999000,15000,0,0,4014000,NULL,NULL,NULL,'Rizki Maulana','081234500101','Jawa Barat','Kabupaten Kuningan','Cijoho','45511','Jl. Siliwangi No. 21',NULL,NULL,'JNE','REG','JNE7224212482','2026-08-14 09:14:00','2026-08-15 09:14:00','2026-08-13 02:14:00','2026-08-13 02:14:00'),(11,'PIUL-20260819-5561',8,'delivered',3899000,0,0,0,3899000,NULL,NULL,NULL,'Fajar Ramadhan','081234500104','Jawa Barat','Kabupaten Kuningan','Jalaksana','45511','Jl. Raya Jalaksana No. 3',NULL,NULL,'JNE','REG','JNE1991070207','2026-08-20 10:14:00','2026-08-21 10:14:00','2026-08-19 03:14:00','2026-08-19 03:14:00'),(12,'PIUL-20260821-4822',5,'delivered',19999000,0,200000,0,19799000,'PIULCELL10',NULL,NULL,'Rizki Maulana','081234500101','Jawa Barat','Kabupaten Kuningan','Cijoho','45511','Jl. Siliwangi No. 21',NULL,NULL,'JNE','REG','JNE6078123983','2026-08-22 19:37:00','2026-08-23 19:37:00','2026-08-21 12:37:00','2026-08-21 12:37:00'),(13,'PIUL-20260902-9758',7,'delivered',13999000,0,200000,0,13799000,'PIULCELL10',NULL,NULL,'Dewi Lestari','081234500103','Jawa Barat','Kabupaten Kuningan','Cigugur','45511','Jl. Raya Cigugur No. 45',NULL,NULL,'JNE','REG','JNE5093524416','2026-09-03 17:54:00','2026-09-04 17:54:00','2026-09-02 10:54:00','2026-09-02 10:54:00'),(14,'PIUL-20260905-1884',8,'delivered',7998000,25000,0,0,8023000,NULL,NULL,NULL,'Fajar Ramadhan','081234500104','Jawa Barat','Kabupaten Kuningan','Jalaksana','45511','Jl. Raya Jalaksana No. 3',NULL,NULL,'JNE','REG','JNE7004663331','2026-09-06 13:26:00','2026-09-07 13:26:00','2026-09-05 06:26:00','2026-09-05 06:26:00'),(15,'PIUL-20260905-2019',6,'delivered',4999000,15000,0,0,5014000,NULL,NULL,NULL,'Siti Nurhaliza','081234500102','Jawa Barat','Kabupaten Kuningan','Kuningan','45511','Jl. Ahmad Yani No. 8',NULL,NULL,'JNE','REG','JNE5229115149','2026-09-06 17:07:00','2026-09-07 17:07:00','2026-09-05 10:07:00','2026-09-05 10:07:00'),(16,'PIUL-20260919-1861',5,'delivered',5499000,0,200000,0,5299000,'PIULCELL10',NULL,NULL,'Rizki Maulana','081234500101','Jawa Barat','Kabupaten Kuningan','Cijoho','45511','Jl. Siliwangi No. 21',NULL,NULL,'JNE','REG','JNE3434317078','2026-09-20 13:35:00','2026-09-21 13:35:00','2026-09-19 06:35:00','2026-09-19 06:35:00'),(17,'PIUL-20260927-2152',6,'delivered',3899000,10000,0,0,3909000,NULL,NULL,NULL,'Siti Nurhaliza','081234500102','Jawa Barat','Kabupaten Kuningan','Kuningan','45511','Jl. Ahmad Yani No. 8',NULL,NULL,'JNE','REG','JNE6859037352','2026-09-28 19:11:00','2026-09-29 19:11:00','2026-09-27 12:11:00','2026-09-27 12:11:00'),(18,'PIUL-20261003-8634',8,'delivered',19999000,0,0,0,19999000,NULL,NULL,NULL,'Fajar Ramadhan','081234500104','Jawa Barat','Kabupaten Kuningan','Jalaksana','45511','Jl. Raya Jalaksana No. 3',NULL,NULL,'JNE','REG','JNE2339395518','2026-10-04 18:03:00','2026-10-05 18:03:00','2026-10-03 11:03:00','2026-10-03 11:03:00'),(19,'PIUL-20261004-5337',8,'delivered',13499000,0,0,0,13499000,NULL,NULL,NULL,'Fajar Ramadhan','081234500104','Jawa Barat','Kabupaten Kuningan','Jalaksana','45511','Jl. Raya Jalaksana No. 3',NULL,NULL,'JNE','REG','JNE3217639874','2026-10-05 17:45:00','2026-10-06 17:45:00','2026-10-04 10:45:00','2026-10-04 10:45:00'),(20,'PIUL-20261004-9899',5,'delivered',8499000,25000,0,0,8524000,NULL,NULL,NULL,'Rizki Maulana','081234500101','Jawa Barat','Kabupaten Kuningan','Cijoho','45511','Jl. Siliwangi No. 21',NULL,NULL,'JNE','REG','JNE4707952786','2026-10-05 18:36:00','2026-10-06 18:36:00','2026-10-04 11:36:00','2026-10-04 11:36:00'),(21,'PIUL-20261020-3736',7,'delivered',3999000,25000,0,0,4024000,NULL,NULL,NULL,'Dewi Lestari','081234500103','Jawa Barat','Kabupaten Kuningan','Cigugur','45511','Jl. Raya Cigugur No. 45',NULL,NULL,'JNE','REG','JNE4662012810','2026-10-21 12:31:00','2026-10-22 12:31:00','2026-10-20 05:31:00','2026-10-20 05:31:00'),(22,'PIUL-20261021-4714',6,'delivered',8499000,15000,0,0,8514000,NULL,NULL,NULL,'Siti Nurhaliza','081234500102','Jawa Barat','Kabupaten Kuningan','Kuningan','45511','Jl. Ahmad Yani No. 8',NULL,NULL,'JNE','REG','JNE6495060795','2026-10-22 12:23:00','2026-10-23 12:23:00','2026-10-21 05:23:00','2026-10-21 05:23:00'),(23,'PIUL-20261022-6640',8,'delivered',13999000,0,0,0,13999000,NULL,NULL,NULL,'Fajar Ramadhan','081234500104','Jawa Barat','Kabupaten Kuningan','Jalaksana','45511','Jl. Raya Jalaksana No. 3',NULL,NULL,'JNE','REG','JNE2566099205','2026-10-23 17:27:00','2026-10-24 17:27:00','2026-10-22 10:27:00','2026-10-22 10:27:00'),(24,'PIUL-20261106-4222',7,'delivered',8499000,0,200000,0,8299000,'PIULCELL10',NULL,NULL,'Dewi Lestari','081234500103','Jawa Barat','Kabupaten Kuningan','Cigugur','45511','Jl. Raya Cigugur No. 45',NULL,NULL,'JNE','REG','JNE5303163444','2026-11-07 20:49:00','2026-11-08 20:49:00','2026-11-06 13:49:00','2026-11-06 13:49:00'),(25,'PIUL-20261108-2964',8,'delivered',3999000,0,0,0,3999000,NULL,NULL,NULL,'Fajar Ramadhan','081234500104','Jawa Barat','Kabupaten Kuningan','Jalaksana','45511','Jl. Raya Jalaksana No. 3',NULL,NULL,'JNE','REG','JNE6061712255','2026-11-09 10:36:00','2026-11-10 10:36:00','2026-11-08 03:36:00','2026-11-08 03:36:00'),(26,'PIUL-20261110-7485',8,'delivered',3999000,0,0,0,3999000,NULL,NULL,NULL,'Fajar Ramadhan','081234500104','Jawa Barat','Kabupaten Kuningan','Jalaksana','45511','Jl. Raya Jalaksana No. 3',NULL,NULL,'JNE','REG','JNE9954659983','2026-11-11 12:50:00','2026-11-12 12:50:00','2026-11-10 05:50:00','2026-11-10 05:50:00'),(27,'PIUL-20261110-1451',6,'delivered',13499000,0,0,0,13499000,NULL,NULL,NULL,'Siti Nurhaliza','081234500102','Jawa Barat','Kabupaten Kuningan','Kuningan','45511','Jl. Ahmad Yani No. 8',NULL,NULL,'JNE','REG','JNE9505349270','2026-11-11 17:31:00','2026-11-12 17:31:00','2026-11-10 10:31:00','2026-11-10 10:31:00'),(28,'PIUL-20261110-3146',5,'delivered',3999000,0,0,0,3999000,NULL,NULL,NULL,'Rizki Maulana','081234500101','Jawa Barat','Kabupaten Kuningan','Cijoho','45511','Jl. Siliwangi No. 21',NULL,NULL,'JNE','REG','JNE5893044616','2026-11-11 18:04:00','2026-11-12 18:04:00','2026-11-10 11:04:00','2026-11-10 11:04:00'),(29,'PIUL-20261111-4486',7,'delivered',8499000,0,200000,0,8299000,'PIULCELL10',NULL,NULL,'Dewi Lestari','081234500103','Jawa Barat','Kabupaten Kuningan','Cigugur','45511','Jl. Raya Cigugur No. 45',NULL,NULL,'JNE','REG','JNE6695080706','2026-11-12 20:28:00','2026-11-13 20:28:00','2026-11-11 13:28:00','2026-11-11 13:28:00'),(30,'PIUL-20261119-6796',8,'delivered',3899000,0,200000,0,3699000,'PIULCELL10',NULL,NULL,'Fajar Ramadhan','081234500104','Jawa Barat','Kabupaten Kuningan','Jalaksana','45511','Jl. Raya Jalaksana No. 3',NULL,NULL,'JNE','REG','JNE3192782745','2026-11-20 16:23:00','2026-11-21 16:23:00','2026-11-19 09:23:00','2026-11-19 09:23:00'),(31,'PIUL-20261125-3454',6,'delivered',5499000,0,0,0,5499000,NULL,NULL,NULL,'Siti Nurhaliza','081234500102','Jawa Barat','Kabupaten Kuningan','Kuningan','45511','Jl. Ahmad Yani No. 8',NULL,NULL,'JNE','REG','JNE4114681390','2026-11-26 14:29:00','2026-11-27 14:29:00','2026-11-25 07:29:00','2026-11-25 07:29:00'),(32,'PIUL-20261126-9695',9,'delivered',3899000,10000,0,0,3909000,NULL,NULL,NULL,'Nanda Pratiwi','081234500105','Jawa Barat','Kabupaten Kuningan','Kramatmulya','45511','Jl. Kramatmulya No. 17',NULL,NULL,'JNE','REG','JNE3406453599','2026-11-27 09:00:00','2026-11-28 09:00:00','2026-11-26 02:00:00','2026-11-26 02:00:00'),(33,'PIUL-20261127-2601',9,'delivered',8499000,0,0,0,8499000,NULL,NULL,NULL,'Nanda Pratiwi','081234500105','Jawa Barat','Kabupaten Kuningan','Kramatmulya','45511','Jl. Kramatmulya No. 17',NULL,NULL,'JNE','REG','JNE3412609344','2026-11-28 05:00:00','2026-11-29 05:00:00','2026-11-26 22:00:00','2026-11-26 22:00:00'),(34,'PIUL-20261128-9282',9,'shipped',19999000,15000,0,0,20014000,NULL,NULL,NULL,'Nanda Pratiwi','081234500105','Jawa Barat','Kabupaten Kuningan','Kramatmulya','45511','Jl. Kramatmulya No. 17',NULL,NULL,'JNE','REG','JNE8270224301','2026-11-29 06:00:00',NULL,'2026-11-27 23:00:00','2026-11-27 23:00:00'),(35,'PIUL-20261129-8832',9,'delivered',5499000,25000,0,0,5524000,NULL,NULL,NULL,'Nanda Pratiwi','081234500105','Jawa Barat','Kabupaten Kuningan','Kramatmulya','45511','Jl. Kramatmulya No. 17',NULL,NULL,'JNE','REG','JNE5051301074','2026-11-30 08:00:00','2026-12-01 08:00:00','2026-11-29 01:00:00','2026-11-29 01:00:00'),(36,'PIUL-20261130-7428',8,'processing',5499000,0,0,0,5499000,NULL,NULL,NULL,'Fajar Ramadhan','081234500104','Jawa Barat','Kabupaten Kuningan','Jalaksana','45511','Jl. Raya Jalaksana No. 3',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-30 00:00:00','2026-11-30 00:00:00'),(37,'PIUL-20261201-4484',7,'confirmed',19999000,0,0,0,19999000,NULL,NULL,NULL,'Dewi Lestari','081234500103','Jawa Barat','Kabupaten Kuningan','Cigugur','45511','Jl. Raya Cigugur No. 45',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-30 23:00:00','2026-11-30 23:00:00'),(38,'PIUL-20261201-3248',8,'shipped',13499000,10000,200000,0,13309000,'PIULCELL10',NULL,NULL,'Fajar Ramadhan','081234500104','Jawa Barat','Kabupaten Kuningan','Jalaksana','45511','Jl. Raya Jalaksana No. 3',NULL,NULL,'JNE','REG','JNE5699233012','2026-12-02 08:00:00',NULL,'2026-12-01 01:00:00','2026-12-01 01:00:00'),(39,'PIUL-20261202-4665',3,'pending',5499000,0,0,0,5499000,NULL,NULL,NULL,'Andi Pembeli','081377889900','Jawa Barat','Kabupaten Kuningan','Cijoho','45511','Jl. RE Martadinata No. 30',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-12-02 04:39:01','2026-12-02 04:39:01'),(40,'PIUL-20261202-7616',7,'pending',13499000,15000,0,0,13514000,NULL,NULL,NULL,'Dewi Lestari','081234500103','Jawa Barat','Kabupaten Kuningan','Cigugur','45511','Jl. Raya Cigugur No. 45',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-12-01 23:00:00','2026-12-01 23:00:00'),(41,'PIUL-20261202-6995',5,'pending',8499000,10000,0,0,8509000,NULL,NULL,NULL,'Rizki Maulana','081234500101','Jawa Barat','Kabupaten Kuningan','Cijoho','45511','Jl. Siliwangi No. 21',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-12-02 02:00:00','2026-12-02 02:00:00');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_accounts`
--

DROP TABLE IF EXISTS `payment_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_accounts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `type` enum('transfer_bank','qris') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_number` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `qris_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `sort_order` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_accounts`
--

LOCK TABLES `payment_accounts` WRITE;
/*!40000 ALTER TABLE `payment_accounts` DISABLE KEYS */;
INSERT INTO `payment_accounts` VALUES (1,'transfer_bank','BCA','1234567890','Piul Cell Store',NULL,1,1,'2026-06-17 07:45:53'),(2,'transfer_bank','BRI','0987654321','Piul Cell Store',NULL,1,2,'2026-06-17 07:45:53'),(3,'transfer_bank','Mandiri','1122334455','Piul Cell Store',NULL,1,3,'2026-06-17 07:45:53'),(4,'transfer_bank','BNI','9988776655','Piul Cell Store',NULL,1,4,'2026-06-17 07:45:53'),(5,'qris',NULL,NULL,'Piul Cell Store','qris/qris_1781682961.jpeg',1,5,'2026-06-17 07:45:53');
/*!40000 ALTER TABLE `payment_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int unsigned NOT NULL,
  `payment_method` enum('transfer_bank','qris','cod') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_number` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(14,0) NOT NULL,
  `proof_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('pending','waiting_verification','verified','rejected','cod_pending','cod_done') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `verified_by` int unsigned DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `reject_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expire_at` datetime DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `verified_by` (`verified_by`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,'qris',NULL,NULL,NULL,9499000,NULL,'pending',NULL,NULL,NULL,'2026-06-18 08:05:33',NULL,'2026-06-17 08:05:33','2026-06-17 08:05:33'),(2,2,'transfer_bank','BCA','1234567890','Piul Cell Store',3999000,NULL,'pending',NULL,NULL,NULL,'2026-06-18 08:06:29',NULL,'2026-06-17 08:06:29','2026-06-17 08:06:29'),(3,3,'qris',NULL,NULL,NULL,8499000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-06-17 08:12:14',NULL,'2026-06-18 08:07:31','','2026-06-17 08:07:31','2026-06-17 08:12:14'),(4,4,'qris',NULL,NULL,NULL,4024000,NULL,'pending',NULL,NULL,NULL,'2026-06-20 02:11:51',NULL,'2026-06-19 02:11:51','2026-06-19 02:11:51'),(5,5,'cod',NULL,NULL,NULL,3909000,NULL,'cod_pending',NULL,NULL,NULL,NULL,NULL,'2026-06-20 00:06:37','2026-06-20 00:06:37'),(6,6,'transfer_bank','BCA','1234567890','Piul Cell Store',20024000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-07-08 12:35:00',NULL,'2026-07-09 10:35:00',NULL,'2026-07-08 03:35:00','2026-12-02 04:39:01'),(7,7,'transfer_bank','BCA','1234567890','Piul Cell Store',4299000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-07-14 11:52:00',NULL,'2026-07-15 09:52:00',NULL,'2026-07-14 02:52:00','2026-12-02 04:39:01'),(8,8,'cod',NULL,NULL,NULL,4024000,NULL,'cod_done',2,'2026-07-14 17:04:00',NULL,'2026-07-15 15:04:00',NULL,'2026-07-14 08:04:00','2026-12-02 04:39:01'),(9,9,'transfer_bank','BCA','1234567890','Piul Cell Store',5309000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-08-02 20:37:00',NULL,'2026-08-03 18:37:00',NULL,'2026-08-02 11:37:00','2026-12-02 04:39:01'),(10,10,'qris',NULL,NULL,NULL,4014000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-08-13 11:14:00',NULL,'2026-08-14 09:14:00',NULL,'2026-08-13 02:14:00','2026-12-02 04:39:01'),(11,11,'transfer_bank','BCA','1234567890','Piul Cell Store',3899000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-08-19 12:14:00',NULL,'2026-08-20 10:14:00',NULL,'2026-08-19 03:14:00','2026-12-02 04:39:01'),(12,12,'cod',NULL,NULL,NULL,19799000,NULL,'cod_done',2,'2026-08-21 21:37:00',NULL,'2026-08-22 19:37:00',NULL,'2026-08-21 12:37:00','2026-12-02 04:39:01'),(13,13,'transfer_bank','BCA','1234567890','Piul Cell Store',13799000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-09-02 19:54:00',NULL,'2026-09-03 17:54:00',NULL,'2026-09-02 10:54:00','2026-12-02 04:39:01'),(14,14,'cod',NULL,NULL,NULL,8023000,NULL,'cod_done',2,'2026-09-05 15:26:00',NULL,'2026-09-06 13:26:00',NULL,'2026-09-05 06:26:00','2026-12-02 04:39:01'),(15,15,'transfer_bank','BCA','1234567890','Piul Cell Store',5014000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-09-05 19:07:00',NULL,'2026-09-06 17:07:00',NULL,'2026-09-05 10:07:00','2026-12-02 04:39:01'),(16,16,'transfer_bank','BCA','1234567890','Piul Cell Store',5299000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-09-19 15:35:00',NULL,'2026-09-20 13:35:00',NULL,'2026-09-19 06:35:00','2026-12-02 04:39:01'),(17,17,'cod',NULL,NULL,NULL,3909000,NULL,'cod_done',2,'2026-09-27 21:11:00',NULL,'2026-09-28 19:11:00',NULL,'2026-09-27 12:11:00','2026-12-02 04:39:01'),(18,18,'cod',NULL,NULL,NULL,19999000,NULL,'cod_done',2,'2026-10-03 20:03:00',NULL,'2026-10-04 18:03:00',NULL,'2026-10-03 11:03:00','2026-12-02 04:39:01'),(19,19,'qris',NULL,NULL,NULL,13499000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-10-04 19:45:00',NULL,'2026-10-05 17:45:00',NULL,'2026-10-04 10:45:00','2026-12-02 04:39:01'),(20,20,'transfer_bank','BCA','1234567890','Piul Cell Store',8524000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-10-04 20:36:00',NULL,'2026-10-05 18:36:00',NULL,'2026-10-04 11:36:00','2026-12-02 04:39:01'),(21,21,'qris',NULL,NULL,NULL,4024000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-10-20 14:31:00',NULL,'2026-10-21 12:31:00',NULL,'2026-10-20 05:31:00','2026-12-02 04:39:01'),(22,22,'cod',NULL,NULL,NULL,8514000,NULL,'cod_done',2,'2026-10-21 14:23:00',NULL,'2026-10-22 12:23:00',NULL,'2026-10-21 05:23:00','2026-12-02 04:39:01'),(23,23,'transfer_bank','BCA','1234567890','Piul Cell Store',13999000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-10-22 19:27:00',NULL,'2026-10-23 17:27:00',NULL,'2026-10-22 10:27:00','2026-12-02 04:39:01'),(24,24,'qris',NULL,NULL,NULL,8299000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-11-06 22:49:00',NULL,'2026-11-07 20:49:00',NULL,'2026-11-06 13:49:00','2026-12-02 04:39:01'),(25,25,'qris',NULL,NULL,NULL,3999000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-11-08 12:36:00',NULL,'2026-11-09 10:36:00',NULL,'2026-11-08 03:36:00','2026-12-02 04:39:01'),(26,26,'cod',NULL,NULL,NULL,3999000,NULL,'cod_done',2,'2026-11-10 14:50:00',NULL,'2026-11-11 12:50:00',NULL,'2026-11-10 05:50:00','2026-12-02 04:39:01'),(27,27,'cod',NULL,NULL,NULL,13499000,NULL,'cod_done',2,'2026-11-10 19:31:00',NULL,'2026-11-11 17:31:00',NULL,'2026-11-10 10:31:00','2026-12-02 04:39:01'),(28,28,'transfer_bank','BCA','1234567890','Piul Cell Store',3999000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-11-10 20:04:00',NULL,'2026-11-11 18:04:00',NULL,'2026-11-10 11:04:00','2026-12-02 04:39:01'),(29,29,'qris',NULL,NULL,NULL,8299000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-11-11 22:28:00',NULL,'2026-11-12 20:28:00',NULL,'2026-11-11 13:28:00','2026-12-02 04:39:01'),(30,30,'cod',NULL,NULL,NULL,3699000,NULL,'cod_done',2,'2026-11-19 18:23:00',NULL,'2026-11-20 16:23:00',NULL,'2026-11-19 09:23:00','2026-12-02 04:39:01'),(31,31,'qris',NULL,NULL,NULL,5499000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-11-25 16:29:00',NULL,'2026-11-26 14:29:00',NULL,'2026-11-25 07:29:00','2026-12-02 04:39:01'),(32,32,'cod',NULL,NULL,NULL,3909000,NULL,'cod_done',2,'2026-11-26 11:00:00',NULL,'2026-11-27 09:00:00',NULL,'2026-11-26 02:00:00','2026-12-02 04:39:01'),(33,33,'cod',NULL,NULL,NULL,8499000,NULL,'cod_done',2,'2026-11-27 07:00:00',NULL,'2026-11-28 05:00:00',NULL,'2026-11-26 22:00:00','2026-12-02 04:39:01'),(34,34,'qris',NULL,NULL,NULL,20014000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-11-28 08:00:00',NULL,'2026-11-29 06:00:00',NULL,'2026-11-27 23:00:00','2026-12-02 04:39:01'),(35,35,'qris',NULL,NULL,NULL,5524000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-11-29 10:00:00',NULL,'2026-11-30 08:00:00',NULL,'2026-11-29 01:00:00','2026-12-02 04:39:01'),(36,36,'transfer_bank','BCA','1234567890','Piul Cell Store',5499000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-11-30 09:00:00',NULL,'2026-12-01 07:00:00',NULL,'2026-11-30 00:00:00','2026-12-02 04:39:01'),(37,37,'transfer_bank','BCA','1234567890','Piul Cell Store',19999000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-12-01 08:00:00',NULL,'2026-12-02 06:00:00',NULL,'2026-11-30 23:00:00','2026-12-02 04:39:01'),(38,38,'qris',NULL,NULL,NULL,13309000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','verified',2,'2026-12-01 10:00:00',NULL,'2026-12-02 08:00:00',NULL,'2026-12-01 01:00:00','2026-12-02 04:39:01'),(39,39,'transfer_bank','BCA','1234567890','Piul Cell Store',5499000,NULL,'pending',NULL,NULL,NULL,'2026-12-03 11:39:01',NULL,'2026-12-02 04:39:01','2026-12-02 04:39:01'),(40,40,'qris',NULL,NULL,NULL,13514000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','waiting_verification',NULL,NULL,NULL,'2026-12-03 06:00:00',NULL,'2026-12-01 23:00:00','2026-12-02 04:39:01'),(41,41,'qris',NULL,NULL,NULL,8509000,'payment_proofs/proof_PIUL-20260617-8496_1781683815.jpeg','waiting_verification',NULL,NULL,NULL,'2026-12-03 09:00:00',NULL,'2026-12-02 02:00:00','2026-12-02 04:39:01');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_images` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `variant_id` int unsigned DEFAULT NULL,
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `alt_text` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  KEY `variant_id` (`variant_id`),
  CONSTRAINT `product_images_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_images_ibfk_2` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_images`
--

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variant_attributes`
--

DROP TABLE IF EXISTS `product_variant_attributes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variant_attributes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `attribute` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `values` json NOT NULL,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `product_variant_attributes_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variant_attributes`
--

LOCK TABLES `product_variant_attributes` WRITE;
/*!40000 ALTER TABLE `product_variant_attributes` DISABLE KEYS */;
INSERT INTO `product_variant_attributes` VALUES (1,1,'Storage','[\"256GB\", \"512GB\", \"1TB\"]'),(2,1,'Warna','[\"Natural Titanium\", \"Blue Titanium\", \"White Titanium\", \"Black Titanium\"]'),(3,2,'RAM','[\"12GB\"]'),(4,2,'Storage','[\"256GB\", \"512GB\", \"1TB\"]'),(5,2,'Warna','[\"Titanium Black\", \"Titanium Gray\", \"Titanium Violet\"]'),(6,3,'RAM','[\"12GB\", \"16GB\"]'),(7,3,'Storage','[\"256GB\", \"512GB\"]'),(8,3,'Warna','[\"Black\", \"White\"]'),(9,4,'RAM','[\"12GB\"]'),(10,4,'Storage','[\"256GB\", \"512GB\"]'),(11,4,'Warna','[\"Pearl White\", \"Rock Grey\"]'),(12,5,'RAM','[\"12GB\", \"16GB\"]'),(13,5,'Storage','[\"256GB\", \"512GB\"]'),(14,5,'Warna','[\"Asteroid Black\", \"Sunset Orange\"]'),(15,6,'RAM','[\"12GB\", \"16GB\"]'),(16,6,'Storage','[\"256GB\", \"512GB\", \"1TB\"]'),(17,6,'Warna','[\"Red Rock\", \"Blue Sea\"]'),(18,7,'RAM','[\"8GB\", \"12GB\"]'),(19,7,'Storage','[\"128GB\", \"256GB\"]'),(20,7,'Warna','[\"Awesome Iceblue\", \"Awesome Lilac\", \"Awesome Navy\"]'),(21,8,'RAM','[\"8GB\", \"12GB\"]'),(22,8,'Storage','[\"256GB\", \"512GB\"]'),(23,8,'Warna','[\"Midnight Black\", \"Aurora Purple\", \"Forest Green\"]'),(24,9,'Warna','[\"White\"]'),(25,10,'Warna','[\"Graphite\", \"Silver\", \"Gold\"]');
/*!40000 ALTER TABLE `product_variant_attributes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variants`
--

DROP TABLE IF EXISTS `product_variants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variants` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `sku` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `combination` json NOT NULL,
  `price` decimal(12,0) NOT NULL,
  `price_promo` decimal(12,0) DEFAULT NULL,
  `stock` int unsigned DEFAULT '0',
  `weight` int unsigned DEFAULT '300',
  `images` json DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sku` (`sku`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `product_variants_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variants`
--

LOCK TABLES `product_variants` WRITE;
/*!40000 ALTER TABLE `product_variants` DISABLE KEYS */;
INSERT INTO `product_variants` VALUES (1,1,'IP15PM-256-NT','{\"Warna\": \"Natural Titanium\", \"Storage\": \"256GB\"}',22999000,21499000,12,221,'[\"iphone15promax-natural.jpg\"]',1,'2026-06-17 07:45:53'),(2,1,'IP15PM-512-NT','{\"Warna\": \"Natural Titanium\", \"Storage\": \"512GB\"}',26499000,24999000,8,221,'[\"iphone15promax-natural.jpg\"]',1,'2026-06-17 07:45:53'),(3,1,'IP15PM-1TB-BT','{\"Warna\": \"Blue Titanium\", \"Storage\": \"1TB\"}',30499000,NULL,5,221,'[\"iphone15promax-blue.jpg\"]',1,'2026-06-17 07:45:53'),(4,1,'IP15PM-256-BT','{\"Warna\": \"Black Titanium\", \"Storage\": \"256GB\"}',22999000,21499000,10,221,'[\"iphone15promax-black.jpg\"]',1,'2026-06-17 07:45:53'),(5,2,'SGS24U-12-256-K','{\"RAM\": \"12GB\", \"Warna\": \"Titanium Black\", \"Storage\": \"256GB\"}',21999000,19999000,15,233,'[\"galaxys24ultra-black.jpg\"]',1,'2026-06-17 07:45:53'),(6,2,'SGS24U-12-512-K','{\"RAM\": \"12GB\", \"Warna\": \"Titanium Black\", \"Storage\": \"512GB\"}',23999000,22499000,7,233,'[\"galaxys24ultra-black.jpg\"]',1,'2026-06-17 07:45:53'),(7,2,'SGS24U-12-256-V','{\"RAM\": \"12GB\", \"Warna\": \"Titanium Violet\", \"Storage\": \"256GB\"}',21999000,19999000,6,233,'[\"galaxys24ultra-violet.jpg\"]',1,'2026-06-17 07:45:53'),(8,3,'X14P-12-256-K','{\"RAM\": \"12GB\", \"Warna\": \"Black\", \"Storage\": \"256GB\"}',14999000,13499000,20,223,'[\"xiaomi14pro-black.jpg\"]',1,'2026-06-17 07:45:53'),(9,3,'X14P-16-512-P','{\"RAM\": \"16GB\", \"Warna\": \"White\", \"Storage\": \"512GB\"}',17999000,16499000,8,223,'[\"xiaomi14pro-white.jpg\"]',1,'2026-06-17 07:45:53'),(10,4,'ORN11P-12-256-P','{\"RAM\": \"12GB\", \"Warna\": \"Pearl White\", \"Storage\": \"256GB\"}',8999000,8499000,17,190,'[\"opporeno11pro-white.jpg\"]',1,'2026-06-17 07:45:53'),(11,4,'ORN11P-12-512-R','{\"RAM\": \"12GB\", \"Warna\": \"Rock Grey\", \"Storage\": \"512GB\"}',9999000,9499000,9,190,'[\"opporeno11pro-grey.jpg\"]',1,'2026-06-17 07:45:53'),(12,5,'VX100P-12-256-K','{\"RAM\": \"12GB\", \"Warna\": \"Asteroid Black\", \"Storage\": \"256GB\"}',14999000,13999000,12,221,'[\"vivox100pro-black.jpg\"]',1,'2026-06-17 07:45:53'),(13,5,'VX100P-16-512-O','{\"RAM\": \"16GB\", \"Warna\": \"Sunset Orange\", \"Storage\": \"512GB\"}',16999000,15999000,5,221,'[\"vivox100pro-orange.jpg\"]',1,'2026-06-17 07:45:53'),(14,6,'RGT5P-12-256-R','{\"RAM\": \"12GB\", \"Warna\": \"Red Rock\", \"Storage\": \"256GB\"}',11999000,10999000,22,218,'[\"realmegt5pro-red.jpg\"]',1,'2026-06-17 07:45:53'),(15,6,'RGT5P-16-512-B','{\"RAM\": \"16GB\", \"Warna\": \"Blue Sea\", \"Storage\": \"512GB\"}',13999000,12999000,11,218,'[\"realmegt5pro-blue.jpg\"]',1,'2026-06-17 07:45:53'),(16,7,'SGA55-8-128-I','{\"RAM\": \"8GB\", \"Warna\": \"Awesome Iceblue\", \"Storage\": \"128GB\"}',5499000,4999000,30,213,'[\"galaxya55-ice.jpg\"]',1,'2026-06-17 07:45:53'),(17,7,'SGA55-8-256-N','{\"RAM\": \"8GB\", \"Warna\": \"Awesome Navy\", \"Storage\": \"256GB\"}',5999000,5499000,25,213,'[\"galaxya55-navy.jpg\"]',1,'2026-06-17 07:45:53'),(18,7,'SGA55-12-256-L','{\"RAM\": \"12GB\", \"Warna\": \"Awesome Lilac\", \"Storage\": \"256GB\"}',6499000,5999000,2,213,'[\"galaxya55-lilac.jpg\"]',1,'2026-06-17 07:45:53'),(19,8,'RN13P-8-256-K','{\"RAM\": \"8GB\", \"Warna\": \"Midnight Black\", \"Storage\": \"256GB\"}',4299000,3899000,39,187,'[\"redminote13pro-black.jpg\"]',1,'2026-06-17 07:45:53'),(20,8,'RN13P-12-512-A','{\"RAM\": \"12GB\", \"Warna\": \"Aurora Purple\", \"Storage\": \"512GB\"}',5099000,4699000,18,187,'[\"redminote13pro-purple.jpg\"]',1,'2026-06-17 07:45:53'),(21,8,'RN13P-12-256-F','{\"RAM\": \"12GB\", \"Warna\": \"Forest Green\", \"Storage\": \"256GB\"}',4699000,4299000,22,187,'[\"redminote13pro-green.jpg\"]',1,'2026-06-17 07:45:53'),(22,9,'APP2-W','{\"Warna\": \"White\"}',4399000,3999000,49,50,'[\"airpodspro2.jpg\"]',1,'2026-06-17 07:45:53'),(23,10,'SGW6-G','{\"Warna\": \"Graphite\"}',4499000,3999000,25,60,'[\"galaxywatch6-graphite.jpg\"]',1,'2026-06-17 07:45:53'),(24,10,'SGW6-S','{\"Warna\": \"Silver\"}',4499000,3999000,19,60,'[\"galaxywatch6-silver.jpg\"]',1,'2026-06-17 07:45:53'),(25,10,'SGW6-GD','{\"Warna\": \"Gold\"}',4699000,4199000,8,60,'[\"galaxywatch6-gold.jpg\"]',1,'2026-06-17 07:45:53');
/*!40000 ALTER TABLE `product_variants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `brand_id` int unsigned NOT NULL,
  `category_id` int unsigned NOT NULL,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(220) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku_base` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `specifications` json DEFAULT NULL,
  `thumbnail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_featured` tinyint(1) DEFAULT '0',
  `is_new` tinyint(1) DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `meta_title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_desc` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sold_count` int unsigned DEFAULT '0',
  `view_count` int unsigned DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `brand_id` (`brand_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`),
  CONSTRAINT `products_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,1,'iPhone 15 Pro Max','iphone-15-pro-max','IP15PM','iPhone 15 Pro Max hadir dengan desain titanium premium, chip A17 Pro, kamera 48MP, dan layar Super Retina XDR 6.7 inci. Pengalaman tertinggi Apple.','{\"Berat\": \"221 g\", \"Layar\": \"6.7\\\" OLED ProMotion 120Hz\", \"Kamera\": \"48MP + 12MP UW + 12MP Tele 5x\", \"Baterai\": \"4422 mAh\", \"Chipset\": \"Apple A17 Pro\", \"Material\": \"Titanium\", \"Konektivitas\": \"5G, Wi-Fi 6E, USB-C\", \"Sistem Operasi\": \"iOS 17\"}','iphone15promax.jpg',1,1,1,NULL,NULL,0,89,'2026-06-17 07:45:53','2026-12-02 04:39:01'),(2,2,1,'Samsung Galaxy S24 Ultra','samsung-galaxy-s24-ultra','SGS24U','Galaxy S24 Ultra dengan AI fotografi, S-Pen, layar Dynamic AMOLED 2X 6.8 inci, dan chipset Snapdragon 8 Gen 3 paling powerful.','{\"Berat\": \"233 g\", \"Fitur\": \"S-Pen, Galaxy AI\", \"Layar\": \"6.8\\\" Dynamic AMOLED 2X 120Hz\", \"Kamera\": \"200MP + 50MP Tele + 12MP UW + 10MP Tele\", \"Baterai\": \"5000 mAh\", \"Chipset\": \"Snapdragon 8 Gen 3\", \"Material\": \"Titanium\", \"Sistem Operasi\": \"One UI 6.1 (Android 14)\"}','galaxys24ultra.jpg',1,1,1,NULL,NULL,5,52,'2026-06-17 07:45:53','2026-12-02 04:39:01'),(3,3,1,'Xiaomi 14 Pro','xiaomi-14-pro','X14P','Xiaomi 14 Pro dengan Leica Optics, chipset Snapdragon 8 Gen 3, layar All-Around Liquid AMOLED, dan pengisian 120W HyperCharge.','{\"Berat\": \"223 g\", \"Layar\": \"6.73\\\" AMOLED 120Hz\", \"Kamera\": \"Leica Triple 50MP\", \"Baterai\": \"4880 mAh\", \"Chipset\": \"Snapdragon 8 Gen 3\", \"Pengisian\": \"120W HyperCharge\", \"Sistem Operasi\": \"HyperOS\"}','xiaomi14pro.jpg',1,1,1,NULL,NULL,3,105,'2026-06-17 07:45:53','2026-12-02 04:39:01'),(4,4,1,'OPPO Reno 11 Pro','oppo-reno-11-pro','ORN11P','OPPO Reno 11 Pro hadir dengan desain premium, kamera portrait 50MP, dan pengisian SUPERVOOC 80W.','{\"Berat\": \"190 g\", \"Layar\": \"6.7\\\" AMOLED 120Hz\", \"Kamera\": \"50MP + 8MP UW + 32MP Tele\", \"Baterai\": \"4700 mAh\", \"Chipset\": \"Snapdragon 8s Gen 3\", \"Pengisian\": \"80W SUPERVOOC\", \"Sistem Operasi\": \"ColorOS 14\"}','opporeno11pro.jpg',1,0,1,NULL,NULL,7,116,'2026-06-17 07:45:53','2026-12-02 04:39:01'),(5,5,1,'Vivo X100 Pro','vivo-x100-pro','VX100P','Vivo X100 Pro dengan kamera ZEISS, telefoto 100mm, dan chipset Dimensity 9300.','{\"Berat\": \"221 g\", \"Layar\": \"6.78\\\" AMOLED 120Hz\", \"Kamera\": \"50MP ZEISS + 50MP UW + 50MP Tele\", \"Baterai\": \"5400 mAh\", \"Chipset\": \"MediaTek Dimensity 9300\", \"Pengisian\": \"100W FlashCharge\", \"Sistem Operasi\": \"Funtouch OS 14\"}','vivox100pro.jpg',1,1,1,NULL,NULL,2,113,'2026-06-17 07:45:53','2026-12-02 04:39:01'),(6,6,1,'Realme GT 5 Pro','realme-gt-5-pro','RGT5P','Realme GT 5 Pro flagship dengan Snapdragon 8 Gen 3, kamera periscope, dan layar 144Hz untuk gaming maksimal.','{\"Berat\": \"218 g\", \"Layar\": \"6.78\\\" AMOLED 144Hz\", \"Kamera\": \"50MP + 50MP UW + 50MP Tele 3x\", \"Baterai\": \"5400 mAh\", \"Chipset\": \"Snapdragon 8 Gen 3\", \"Pengisian\": \"100W SuperVOOC\", \"Sistem Operasi\": \"realme UI 5.0\"}','realmegt5pro.jpg',1,1,1,NULL,NULL,0,83,'2026-06-17 07:45:53','2026-12-02 04:39:01'),(7,2,1,'Samsung Galaxy A55 5G','samsung-galaxy-a55-5g','SGA55','Galaxy A55 5G dengan desain Awesome, kamera OIS, dan baterai tahan lama.','{\"Berat\": \"213 g\", \"Layar\": \"6.6\\\" Super AMOLED 120Hz\", \"Kamera\": \"50MP + 12MP UW + 5MP Macro\", \"Baterai\": \"5000 mAh\", \"Chipset\": \"Exynos 1480\", \"Sistem Operasi\": \"One UI 6.1\"}','galaxya55.jpg',1,1,1,NULL,NULL,6,60,'2026-06-17 07:45:53','2026-12-02 04:39:01'),(8,3,1,'Redmi Note 13 Pro','redmi-note-13-pro','RN13P','Redmi Note 13 Pro dengan kamera 200MP, layar 1.5K AMOLED, dan pengisian 67W.','{\"Berat\": \"187 g\", \"Layar\": \"6.67\\\" AMOLED 1.5K 120Hz\", \"Kamera\": \"200MP + 8MP UW + 2MP Macro\", \"Baterai\": \"5100 mAh\", \"Chipset\": \"Snapdragon 7s Gen 2\", \"Pengisian\": \"67W Turbo\", \"Sistem Operasi\": \"MIUI 14\"}','redminote13pro.jpg',0,1,1,NULL,NULL,5,25,'2026-06-17 07:45:53','2026-12-02 04:39:01'),(9,1,4,'AirPods Pro 2','airpods-pro-2','APP2','AirPods Pro 2 dengan Active Noise Cancellation, Spatial Audio, dan case USB-C.','{\"ANC\": \"Active Noise Cancellation\", \"Case\": \"USB-C charging\", \"Tahan\": \"IPX4\", \"Driver\": \"Custom high-excursion Apple\", \"Baterai\": \"6 jam (30 jam dengan case)\", \"Konektivitas\": \"Bluetooth 5.3\"}','airpodspro2.jpg',0,0,1,NULL,NULL,4,43,'2026-06-17 07:45:53','2026-12-02 04:39:01'),(10,2,5,'Samsung Galaxy Watch 6','galaxy-watch-6','SGW6','Galaxy Watch 6 dengan layar AMOLED bezel tipis, sensor BioActive, dan Wear OS 4.','{\"OS\": \"Wear OS 4 + One UI Watch 5\", \"Layar\": \"1.5\\\" Super AMOLED\", \"Tahan\": \"5ATM + IP68\", \"Sensor\": \"BioActive (PPG + ECG + BIA)\", \"Baterai\": \"425 mAh\", \"Chipset\": \"Exynos W930\"}','galaxywatch6.jpg',0,1,1,NULL,NULL,5,128,'2026-06-17 07:45:53','2026-12-02 04:39:32');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `variant_id` int unsigned DEFAULT NULL,
  `user_id` int unsigned NOT NULL,
  `order_item_id` int unsigned DEFAULT NULL,
  `rating` tinyint(1) NOT NULL,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `images` json DEFAULT NULL,
  `is_approved` tinyint(1) DEFAULT '0',
  `helpful_count` int unsigned DEFAULT '0',
  `reply` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `replied_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `reviews_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipping_zones`
--

DROP TABLE IF EXISTS `shipping_zones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipping_zones` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `province` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city_keywords` json DEFAULT NULL,
  `base_price` decimal(10,0) NOT NULL,
  `price_per_km` decimal(8,0) DEFAULT '0',
  `max_distance` int DEFAULT '0',
  `courier` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'internal',
  `etd_days` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '1-2',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipping_zones`
--

LOCK TABLES `shipping_zones` WRITE;
/*!40000 ALTER TABLE `shipping_zones` DISABLE KEYS */;
INSERT INTO `shipping_zones` VALUES (1,'Lokal (<5 km)',NULL,NULL,5000,0,5,'Kurir Toko','1',1,'2026-06-17 07:45:53'),(2,'Sekitar Kota (<15 km)',NULL,NULL,10000,0,15,'Kurir Toko','1',1,'2026-06-17 07:45:53'),(3,'Dalam Kota (<30 km)',NULL,NULL,15000,0,30,'J&T Express','1-2',1,'2026-06-17 07:45:53'),(4,'Jabodetabek (<60 km)',NULL,NULL,20000,0,60,'J&T / JNE REG','1-2',1,'2026-06-17 07:45:53'),(5,'Luar Kota (>60 km)',NULL,NULL,25000,0,0,'JNE REG','2-3',1,'2026-06-17 07:45:53');
/*!40000 ALTER TABLE `shipping_zones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `static_pages`
--

DROP TABLE IF EXISTS `static_pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `static_pages` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) DEFAULT '1',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `static_pages`
--

LOCK TABLES `static_pages` WRITE;
/*!40000 ALTER TABLE `static_pages` DISABLE KEYS */;
INSERT INTO `static_pages` VALUES (1,'tentang-kami','Tentang Kami','<h2>Tentang Piul Cell</h2><p>Piul Cell adalah toko HP dan aksesoris online terpercaya yang berkomitmen menyediakan smartphone dan aksesoris berkualitas dengan harga terbaik. Berdiri sejak 2020, kami telah melayani ribuan pelanggan di seluruh Indonesia.</p><p>Visi kami adalah menjadi destinasi belanja gadget online nomor satu di Indonesia dengan layanan premium dan pengalaman berbelanja kelas dunia.</p>',1,'2026-06-17 07:45:53'),(2,'cara-belanja','Cara Berbelanja','<h2>Cara Berbelanja di Piul Cell</h2><ol><li>Pilih produk yang Anda inginkan</li><li>Pilih varian (RAM, Storage, Warna)</li><li>Tambahkan ke keranjang atau klik Beli Sekarang</li><li>Isi alamat pengiriman</li><li>Pilih metode pembayaran (Transfer Bank / QRIS / COD)</li><li>Upload bukti bayar (untuk Transfer/QRIS)</li><li>Tunggu konfirmasi admin, pesanan akan diproses dan dikirim</li></ol>',1,'2026-06-17 07:45:53'),(3,'kebijakan-pengiriman','Kebijakan Pengiriman','<h2>Kebijakan Pengiriman</h2><p>Kami mengirim pesanan ke seluruh Indonesia melalui kurir internal & ekspedisi resmi (JNE, J&T, SiCepat). Estimasi tiba 1ÔÇô3 hari kerja tergantung lokasi. Gratis ongkir untuk pembelian minimal Rp 1.500.000.</p>',1,'2026-06-17 07:45:53'),(4,'kebijakan-pengembalian','Kebijakan Pengembalian','<h2>Kebijakan Pengembalian</h2><p>Produk yang cacat dari pabrik dapat ditukar dalam 7 hari setelah diterima. Hubungi customer service kami untuk proses penukaran.</p>',1,'2026-06-17 07:45:53'),(5,'faq','FAQ','<h2>Pertanyaan yang Sering Ditanyakan</h2><h3>Apakah produk bergaransi?</h3><p>Ya, semua produk bergaransi resmi distributor.</p><h3>Berapa lama pengiriman?</h3><p>1ÔÇô3 hari kerja tergantung lokasi.</p><h3>Bisa COD?</h3><p>Bisa, untuk area dalam radius 15 km dari toko.</p>',1,'2026-06-17 07:45:53'),(6,'hubungi-kami','Hubungi Kami','<h2>Hubungi Kami</h2><p>Email: piulcell@email.com<br>WhatsApp: 0812-3456-7890<br>Alamat: Jl. Ir. H. Juanda No. 88, Ciputat, Tangerang Selatan</p>',1,'2026-06-17 07:45:53');
/*!40000 ALTER TABLE `static_pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `store_settings`
--

DROP TABLE IF EXISTS `store_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `store_settings` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `key_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `group_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'general',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `key_name` (`key_name`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `store_settings`
--

LOCK TABLES `store_settings` WRITE;
/*!40000 ALTER TABLE `store_settings` DISABLE KEYS */;
INSERT INTO `store_settings` VALUES (1,'store_name','Piul Cell','general','2026-06-17 07:45:53'),(2,'store_tagline','Toko HP & Aksesoris Terpercaya','general','2026-06-17 07:45:53'),(3,'store_email','piulcell@email.com','general','2026-06-17 07:45:53'),(4,'store_phone','081234567890','general','2026-06-17 07:45:53'),(5,'store_whatsapp','6281234567890','general','2026-06-17 07:45:53'),(6,'store_address','Jl. RE Martadinata No.71, Cijoho, Kuningan, Jawa Barat','general','2026-06-19 10:15:40'),(7,'store_latitude','-6.969567237175022','shipping','2026-06-19 10:15:40'),(8,'store_longitude','108.49328875307363','shipping','2026-06-19 10:15:40'),(9,'free_shipping_min','1500000','shipping','2026-06-17 07:45:53'),(10,'tax_rate','0','finance','2026-06-17 07:45:53'),(11,'payment_expire_hours','24','payment','2026-06-17 07:45:53'),(12,'cod_max_distance','15','payment','2026-06-17 07:45:53'),(13,'cod_enabled','1','payment','2026-06-17 07:45:53'),(14,'transfer_enabled','1','payment','2026-06-17 07:45:53'),(15,'qris_enabled','1','payment','2026-06-17 07:45:53'),(16,'social_instagram','https://instagram.com/piulcell','social','2026-06-17 07:45:53'),(17,'social_facebook','https://facebook.com/piulcell','social','2026-06-17 07:45:53'),(18,'social_tiktok','https://tiktok.com/@piulcell','social','2026-06-17 07:45:53');
/*!40000 ALTER TABLE `store_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_addresses`
--

DROP TABLE IF EXISTS `user_addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_addresses` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned NOT NULL,
  `label` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Rumah',
  `recipient` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `province` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `district` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `postal_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `address_detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `is_primary` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `user_addresses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_addresses`
--

LOCK TABLES `user_addresses` WRITE;
/*!40000 ALTER TABLE `user_addresses` DISABLE KEYS */;
INSERT INTO `user_addresses` VALUES (1,3,'Rumah','Andi Pembeli','081377889900','DKI Jakarta','Jakarta Selatan','Cilandak','12430','Jl. RS Fatmawati No. 12, RT 02/RW 05',-6.29753800,106.79595900,0,'2026-06-17 07:45:53'),(4,3,'Rumah','Santar','087810697362','West Java','West Java','Kuningan','45559','Jalan Raya Desa Ciwiru, Dusun Karang Munggaran, Desa Ciwiru, Kecamatan Pasawahan, Kabupaten Kuningan',-6.80416250,108.42775960,1,'2026-06-19 01:55:31'),(5,4,'Rumah','Bantat','087883185732','West Java','West Java','Kuningan','431213','Puncak',-6.97148880,108.43420660,1,'2026-06-20 00:03:24'),(6,5,'Rumah','Rizki Maulana','081234500101','Jawa Barat','Kabupaten Kuningan','Cijoho','45511','Jl. Siliwangi No. 21',-6.97400000,108.48500000,1,'2026-12-02 04:39:01'),(7,6,'Rumah','Siti Nurhaliza','081234500102','Jawa Barat','Kabupaten Kuningan','Kuningan','45511','Jl. Ahmad Yani No. 8',-6.97200000,108.49400000,1,'2026-12-02 04:39:01'),(8,7,'Rumah','Dewi Lestari','081234500103','Jawa Barat','Kabupaten Kuningan','Cigugur','45511','Jl. Raya Cigugur No. 45',-6.98100000,108.49700000,1,'2026-12-02 04:39:01'),(9,8,'Rumah','Fajar Ramadhan','081234500104','Jawa Barat','Kabupaten Kuningan','Jalaksana','45511','Jl. Raya Jalaksana No. 3',-6.99900000,108.49200000,1,'2026-12-02 04:39:01'),(10,9,'Rumah','Nanda Pratiwi','081234500105','Jawa Barat','Kabupaten Kuningan','Kramatmulya','45511','Jl. Kramatmulya No. 17',-6.97100000,108.46500000,1,'2026-12-02 04:39:01');
/*!40000 ALTER TABLE `user_addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('buyer','admin','owner') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'buyer',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `email_verified_at` datetime DEFAULT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Pemilik Piul Cell','owner@piulcell.com','081234567890','$2y$12$mhSbtJjKp3c1gThhr3Up7eD.IpvomoDJWJJOZuGuPeAAyQYrcNLNq','owner',NULL,1,'2026-06-17 14:45:53',NULL,'2026-06-17 07:45:53','2026-06-17 07:45:53'),(2,'Admin Toko','admin@piulcell.com','081298765432','$2y$12$Oyev4P93GFwIHcJc3JcN9.62LDLCu0u2rv6j/IbB7UvswlyFyHzRG','admin',NULL,1,'2026-06-17 14:45:53',NULL,'2026-06-17 07:45:53','2026-06-17 07:45:53'),(3,'Andi Pembeli','buyer@piulcell.com','081377889900','$2y$12$HX7DgxYCdsoS/gX9cI2MgOScFGTb3w.so9E1a1uez5KgXl32GsajK','buyer',NULL,1,'2026-06-17 14:45:53',NULL,'2026-06-17 07:45:53','2026-06-17 07:45:53'),(4,'Santar Goblag','santarurip@gmail.com','087883185732','$2y$10$dd0fhbyByxj6qak463TlneepiVOsiqOkDvuRXCIq5khm.uPO7S5Uu','buyer',NULL,1,NULL,NULL,'2026-06-20 00:02:22','2026-06-20 00:02:22'),(5,'Rizki Maulana','rizki.maulana@mail.com','081234500101','$2y$12$HX7DgxYCdsoS/gX9cI2MgOScFGTb3w.so9E1a1uez5KgXl32GsajK','buyer',NULL,1,'2026-12-02 11:39:01',NULL,'2026-07-06 03:00:00','2026-12-02 04:39:01'),(6,'Siti Nurhaliza','siti.nur@mail.com','081234500102','$2y$12$HX7DgxYCdsoS/gX9cI2MgOScFGTb3w.so9E1a1uez5KgXl32GsajK','buyer',NULL,1,'2026-12-02 11:39:01',NULL,'2026-07-01 03:00:00','2026-12-02 04:39:01'),(7,'Dewi Lestari','dewi.lestari@mail.com','081234500103','$2y$12$HX7DgxYCdsoS/gX9cI2MgOScFGTb3w.so9E1a1uez5KgXl32GsajK','buyer',NULL,1,'2026-12-02 11:39:01',NULL,'2026-07-02 03:00:00','2026-12-02 04:39:01'),(8,'Fajar Ramadhan','fajar.r@mail.com','081234500104','$2y$12$HX7DgxYCdsoS/gX9cI2MgOScFGTb3w.so9E1a1uez5KgXl32GsajK','buyer',NULL,1,'2026-12-02 11:39:01',NULL,'2026-07-01 03:00:00','2026-12-02 04:39:01'),(9,'Nanda Pratiwi','nanda.p@mail.com','081234500105','$2y$12$HX7DgxYCdsoS/gX9cI2MgOScFGTb3w.so9E1a1uez5KgXl32GsajK','buyer',NULL,1,'2026-12-02 11:39:01',NULL,'2026-07-04 03:00:00','2026-12-02 04:39:01');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vouchers`
--

DROP TABLE IF EXISTS `vouchers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vouchers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('percentage','fixed','free_shipping') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` decimal(10,2) NOT NULL,
  `min_purchase` decimal(12,0) DEFAULT '0',
  `max_discount` decimal(10,0) DEFAULT NULL,
  `quota` int unsigned DEFAULT NULL,
  `used_count` int unsigned DEFAULT '0',
  `user_specific` int unsigned DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `user_specific` (`user_specific`),
  CONSTRAINT `vouchers_ibfk_1` FOREIGN KEY (`user_specific`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vouchers`
--

LOCK TABLES `vouchers` WRITE;
/*!40000 ALTER TABLE `vouchers` DISABLE KEYS */;
INSERT INTO `vouchers` VALUES (1,'PIULCELL10','Diskon 10% Maks Rp 200.000','percentage',10.00,1000000,200000,100,0,NULL,'2026-11-01','2026-12-31',1,'2026-06-17 07:45:53'),(2,'GRATIS50','Potongan Rp 50.000','fixed',50000.00,500000,NULL,200,0,NULL,'2026-11-01','2026-12-31',1,'2026-06-17 07:45:53'),(3,'FREEONGKIR','Gratis Ongkos Kirim','free_shipping',100.00,0,NULL,500,0,NULL,'2026-11-01','2026-12-31',1,'2026-06-17 07:45:53');
/*!40000 ALTER TABLE `vouchers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlists`
--

DROP TABLE IF EXISTS `wishlists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlists` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned NOT NULL,
  `product_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_wishlist` (`user_id`,`product_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `wishlists_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `wishlists_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlists`
--

LOCK TABLES `wishlists` WRITE;
/*!40000 ALTER TABLE `wishlists` DISABLE KEYS */;
INSERT INTO `wishlists` VALUES (1,3,4,'2026-06-17 08:05:06');
/*!40000 ALTER TABLE `wishlists` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-02 12:04:39
