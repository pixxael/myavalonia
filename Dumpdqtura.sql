-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: ana
-- ------------------------------------------------------
-- Server version	5.1.73-community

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
  `id` int(10) unsigned NOT NULL,
  `name` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Детская обувь'),(2,'Женская обувь'),(3,'Мужская обувь');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manufacturers`
--

DROP TABLE IF EXISTS `manufacturers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manufacturers` (
  `id` int(10) unsigned NOT NULL,
  `name` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manufacturers`
--

LOCK TABLES `manufacturers` WRITE;
/*!40000 ALTER TABLE `manufacturers` DISABLE KEYS */;
INSERT INTO `manufacturers` VALUES (15,'Азимут'),(10,'Барбари'),(16,'Берестов'),(6,'Весна'),(7,'Здоровый шаг'),(8,'Карапуз'),(13,'Кожевенные традиции'),(3,'Лапушка'),(9,'Маленький франт'),(1,'Малыш-Спорт'),(14,'Модный силуэт'),(5,'Северята'),(12,'Стиль и комфорт'),(11,'Твой комфорт'),(4,'Тёплые ножки'),(2,'Топ-Топ');
/*!40000 ALTER TABLE `manufacturers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int(10) unsigned NOT NULL,
  `order_id` int(10) unsigned NOT NULL,
  `product_id` int(10) unsigned NOT NULL,
  `size` decimal(4,1) NOT NULL,
  `quantity` int(10) unsigned NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_oi_order` (`order_id`),
  KEY `fk_oi_prod` (`product_id`),
  CONSTRAINT `fk_oi_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_oi_prod` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,1,25.0,1,2190.00),(2,1,7,23.0,2,2790.00),(3,2,2,34.0,1,2490.00),(4,2,4,26.0,1,3490.00),(5,2,9,22.0,1,2390.00),(6,3,3,20.0,1,1990.00),(7,3,8,28.0,2,1690.00),(8,4,6,28.0,1,4290.00),(9,4,5,26.0,1,3190.00),(10,4,9,21.0,1,2390.00),(11,5,10,37.0,1,25000.00),(12,5,29,42.0,1,21500.00),(13,6,25,42.0,2,9567.00),(14,6,27,43.0,1,10155.00),(15,6,24,42.0,1,7890.00),(16,7,15,38.0,1,7130.00),(17,7,16,37.0,1,12340.00),(18,7,12,39.0,1,17000.00),(19,7,13,37.0,1,7500.00),(20,7,21,38.0,2,8765.00),(21,8,18,39.0,1,7550.00),(22,8,22,38.0,1,7795.00),(23,8,11,40.0,1,15000.00),(24,9,24,42.0,1,7890.00),(25,9,30,42.0,1,14567.00),(26,9,31,44.0,1,15670.00),(27,9,26,43.0,1,24569.00),(28,10,9,21.0,1,2390.00),(29,10,16,39.0,1,12340.00),(30,10,12,39.0,1,17000.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int(10) unsigned NOT NULL,
  `order_number` int(10) unsigned NOT NULL,
  `order_date` datetime NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `total` decimal(12,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_number` (`order_number`),
  KEY `fk_orders_user` (`user_id`),
  CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,'2026-04-01 00:00:00','Сидорова Анна Дмитриевна',3,7770.00),(2,2,'2026-04-02 00:00:00','Смирнов Дмитрий Владимирович',5,10760.00),(3,3,'2026-04-03 00:00:00','Васильева Ольга Игоревна',7,5370.00),(4,4,'2026-04-03 00:00:00','Михайлова Татьяна Юрьевна',9,9870.00),(5,5,'2026-04-03 00:00:00','Морозов Сергей Павлович',12,46500.00),(6,6,'2026-05-04 00:00:00','Алексеев Артём Евгеньевич',14,37179.00),(7,7,'2026-05-05 00:00:00','Лебедева Ирина Владимировна',15,59440.00),(8,8,'2026-05-07 00:00:00','Павлова Елена Петровна',17,30345.00),(9,9,'2026-05-08 00:00:00','Николаев Владимир Иванович',20,52696.00),(10,10,'2026-05-08 00:00:00','Павлова Елена Петровна',17,31730.00);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_stock`
--

DROP TABLE IF EXISTS `product_stock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_stock` (
  `id` int(10) unsigned NOT NULL,
  `product_id` int(10) unsigned NOT NULL,
  `size` decimal(4,1) NOT NULL,
  `quantity` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_stock` (`product_id`,`size`),
  CONSTRAINT `fk_stock_prod` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_stock`
--

LOCK TABLES `product_stock` WRITE;
/*!40000 ALTER TABLE `product_stock` DISABLE KEYS */;
INSERT INTO `product_stock` VALUES (1,1,20.0,20),(2,1,21.0,20),(3,1,22.0,20),(4,1,23.0,20),(5,1,24.0,20),(6,1,25.0,20),(7,1,26.0,20),(8,1,27.0,20),(9,1,28.0,20),(10,1,29.0,20),(11,1,30.0,20),(12,1,31.0,20),(13,2,33.0,1),(14,2,34.0,1),(15,3,19.0,30),(16,3,20.0,30),(17,3,25.0,30),(18,3,26.0,30),(19,4,19.0,15),(20,4,20.0,15),(21,4,26.0,15),(22,4,30.0,15),(23,4,32.0,15),(24,5,21.0,5),(25,5,26.0,5),(26,6,27.0,4),(27,6,28.0,4),(28,6,29.0,4),(29,7,21.0,3),(30,7,22.0,3),(31,7,23.0,3),(32,7,24.0,3),(33,8,27.0,7),(34,8,28.0,7),(35,8,29.0,7),(36,8,30.0,7),(37,9,18.0,7),(38,9,19.0,7),(39,9,20.0,7),(40,9,21.0,7),(41,9,22.0,7),(42,9,23.0,7),(43,10,36.0,12),(44,10,37.0,12),(45,11,39.0,2),(46,11,40.0,2),(47,12,37.0,5),(48,12,39.0,5),(49,12,40.0,5),(50,12,41.0,5),(51,13,36.0,10),(52,13,37.0,10),(53,13,38.0,10),(54,13,39.0,10),(55,13,40.0,10),(56,14,35.0,3),(57,15,37.0,23),(58,15,39.0,23),(59,15,40.0,23),(60,16,36.0,25),(61,16,37.0,25),(62,16,38.0,25),(63,16,39.0,25),(64,16,40.0,25),(65,16,41.0,25),(66,17,36.0,2),(67,17,38.0,2),(68,17,39.0,2),(69,17,40.0,2),(70,18,35.0,9),(71,18,36.0,9),(72,18,39.0,9),(73,19,35.0,3),(74,19,36.0,3),(75,20,37.0,5),(76,20,37.5,5),(77,20,38.0,5),(78,20,38.5,5),(79,21,35.0,16),(80,21,36.0,16),(81,21,37.0,16),(82,21,38.0,16),(83,21,39.0,16),(84,21,40.0,16),(85,22,35.0,3),(86,22,38.0,3),(87,23,41.5,18),(88,23,42.0,18),(89,23,42.5,18),(90,23,43.0,18),(91,23,44.0,18),(92,23,45.0,18),(93,24,35.0,50),(94,24,36.0,50),(95,24,36.5,50),(96,24,37.0,50),(97,24,37.5,50),(98,24,38.0,50),(99,24,38.5,50),(100,24,39.0,50),(101,24,39.5,50),(102,24,40.0,50),(103,24,41.0,50),(104,24,42.0,50),(105,24,43.0,50),(106,24,44.0,50),(107,24,45.0,50),(108,25,41.0,1),(109,25,42.0,1),(110,25,44.0,1),(111,26,40.0,23),(112,26,41.0,23),(113,26,42.0,23),(114,26,43.0,23),(115,26,44.0,23),(116,26,45.0,23),(117,27,42.0,15),(118,27,43.0,15),(119,27,44.0,15),(120,28,44.0,2),(121,29,41.0,3),(122,29,42.0,3),(123,30,40.0,20),(124,30,42.0,20),(125,30,44.0,20),(126,31,42.0,30),(127,31,44.0,30),(128,31,45.0,30);
/*!40000 ALTER TABLE `product_stock` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int(10) unsigned NOT NULL,
  `category_id` int(10) unsigned NOT NULL,
  `subcategory_id` int(10) unsigned NOT NULL,
  `manufacture_id` int(10) unsigned NOT NULL,
  `image` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `description` text COLLATE utf8_unicode_ci,
  `composition` text COLLATE utf8_unicode_ci,
  `price` decimal(10,2) NOT NULL,
  `size_range` varchar(50) COLLATE utf8_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_prod_cat` (`category_id`),
  KEY `fk_prod_subcat` (`subcategory_id`),
  KEY `fk_prod_man` (`manufacture_id`),
  CONSTRAINT `fk_prod_cat` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  CONSTRAINT `fk_prod_man` FOREIGN KEY (`manufacture_id`) REFERENCES `manufacturers` (`id`),
  CONSTRAINT `fk_prod_subcat` FOREIGN KEY (`subcategory_id`) REFERENCES `subcategories` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,1,1,'IMG_KS_195217.png','Кроссовки детские «Звёздочка» экокожа','Кроссовки детские «Звёздочка» экокожа. Производитель: ООО «Малыш-Спорт», г. Смоленск','Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ',2190.00,'20-31'),(2,1,1,2,'IMG_KS_195213.png','Кроссовки детские «Гонщик» экокожа','Кроссовки детские «Гонщик» экокожа. Производитель: Фабрика «Топ-Топ», г. Киров','Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — ТЭП',2490.00,'22-34'),(3,1,1,3,'IMG_KS_195222.png','Кроссовки детские «Радуга» экокожа перфорированная','Кроссовки детские «Радуга» экокожа перфорированная. Производитель: ИП Смирнова Л.В. (бренд «Лапушка»), г. Вологда','Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА',1990.00,'19-30'),(4,1,2,4,'IMG_KB_185501.png','Сапожки детские «Снежинка» зимние на меху','Сапожки детские «Снежинка» зимние на меху. Производитель: ООО «Тёплые ножки», г. Новосибирск','Верх — экокожа морозостойкая, утеплитель — искусственный мех, подкладка — флис, подошва — ТЭП',3490.00,'19-32'),(5,1,2,5,'IMG_KB_164816.png','Сапожки детские «Медвежонок» демисезонные непромокаемые','Сапожки детские «Медвежонок» демисезонные непромокаемые. Производитель: Компания «Северята», г. Архангельск','Верх — плащёвая ткань с водоотталкивающей пропиткой, отделка — экокожа, подкладка — микрофибра, мембрана AirTex, подошва — резина',3190.00,'21-33'),(6,1,2,6,'IMG_KB_164811.png','Сапожки детские «Принцесса» кожаные','Сапожки детские «Принцесса» кожаные. Производитель: Мастерская «Весна», г. Тула','Верх — натуральная кожа (КРС), подкладка — шерсть натуральная 70%, байка 30%, стелька — войлочная, подошва — полиуретан',4290.00,'18-29'),(7,1,3,7,'IMG_KSd_195207.png','Сандалии детские «Пчёлка» ортопедические летние','Сандалии детские «Пчёлка» ортопедические летние. Производитель: ООО «Здоровый шаг», г. Воронеж','Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором, подошва — каучук',2790.00,'18-28'),(8,1,3,8,'IMG_KSd_185508.png','Сандалии детские «Морячок» текстильные с фиксатором','Сандалии детские «Морячок» текстильные с фиксатором. Производитель: ИП Кузнецов А.Д. (бренд «Карапуз»), г. Краснодар','Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая',1690.00,'19-30'),(9,1,4,9,'IMG_KSho_185512.png','Туфли детские «Бантик» лаковые праздничные','Туфли детские «Бантик» лаковые праздничные. Производитель: Дом обуви «Маленький франт», г. Москва','Верх — искусственная лаковая кожа (ПВХ), носок усиленный — ТПУ, подкладка — кожа искусственная дышащая, стелька — анатомическая, подошва — полиуретан',2390.00,'18-28'),(10,2,5,10,'IMG_WB_170905.png','Сапоги зимние натуральная кожа','Сапоги женские зимние, нескользящая устойчивая подошва, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск','Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина',25000.00,'36-41'),(11,2,5,10,'IMG_WB_170859.png','Сапоги осенние натуральная кожа','Сапоги женские демисезонные из высококачественной натуральной кожи. Производитель: Дом обуви «Барбари», г. Новороссийск','Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР',15000.00,'36-41'),(12,2,5,11,'IMG_WB_170906.png','Сапоги трубы демисезонные замшевые','Сапоги женские демисезонные замшевые. Производитель: ОАО «Твой комфорт», г. Ярославль','Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина',17000.00,'36-41'),(13,2,6,12,'IMG_WSd_174332.png','Босоножки «Песчаный берег» коричневые','Коричневая кожаная модель с открытым носком, боковой пряжкой и закрытым каблуком. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург','Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа',7500.00,'36-40'),(14,2,6,13,'IMG_WSd_185156.png','Женские босоножки «Черный кофе» со скульптурным каблуком','Открытый носок и ремешок со сборной пряжкой, низкий каблук и резиновая подошва. Производитель: ЗАО «Кожевенные традиции», г. Вятка','Верх — кожа собственного производства, подкладка — кожа; подошва: резина',5600.00,'35-39'),(15,2,6,14,'IMG_WSd_185551.png','Босоножки женские «Летний бриз»','Босоножки женские кожаные белые, регулируемый ремешок, закрытый каблук и кожаная подошва. Производитель: ООО «Модный силуэт», г. Кострома','Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа',7130.00,'36-40'),(16,2,7,14,'IMG_WSho_174409.png','Демисезонные туфли натуральная кожа','Комфортные лаконичные лодочки, классический дизайн с современными акцентами. Производитель: ООО «Модный силуэт», г. Кострома','Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина',12340.00,'36-41'),(17,2,7,13,'IMG_WSho_185202.png','Туфли женские натуральная кожа с металлическими вставками','Стильные туфли для весеннего и летнего сезона. Производитель: ЗАО «Кожевенные традиции», г. Вятка','Верх — натуральная телячья кожа, металлическая пряжка, подкладка и стелька — натуральная овечья кожа, подошва — резина',7757.00,'36-40'),(18,2,7,12,'IMG_WSho_185545.png','Туфли классические лодочки натуральная кожа','Модель из натуральной кожи, классический острый носок и изящная шпилька. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург','Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит',7550.00,'35-40'),(19,2,8,2,'IMG_WS_174110.png','Кроссовки белые с оранжевым и красным','Многослойный верх из кожи и текстиля. Производитель: Фабрика «Топ-Топ», г. Киров','Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина',9450.00,'35-40'),(20,2,8,2,'IMG_WS_185528.png','Кроссовки летние кожаные','Уверенность на каждом шагу. Производитель: Фабрика «Топ-Топ», г. Киров','Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик',8565.00,'35-40'),(21,2,8,12,'IMG_WS_185535.png','Кроссовки кожаные','Кроссовки женские из натуральной кожи. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург','Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан',8765.00,'35-40'),(22,2,8,12,'IMG_WS_185538.png','Кроссовки «Стиль и комфорт»','Кроссовки женские из натуральной кожи и синтетических материалов, сетчатые вставки. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург','Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ',7795.00,'35-40'),(23,3,9,15,'IMG_MS_185531.png','Кроссовки для бега «Драйв»','Сочетание стиля, комфорта и современных технологий. Производитель: Фабрика «Азимут», г. Санкт-Петербург','Верх — сетка, подкладка — текстиль, подошва — резина',6550.00,'39-45'),(24,3,9,15,'IMG_MS_185532.png','Кроссовки «Азимут Бег»','Универсальный выбор для повседневного использования. Производитель: Фабрика «Азимут», г. Санкт-Петербург','Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина',7890.00,'35-45'),(25,3,9,2,'IMG_MS_185533.png','Кроссовки','Кроссовки для мужчин. Производитель: Фабрика «Топ-Топ», г. Киров','Верх — 56% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина',9567.00,'40-45'),(26,3,10,10,'IMG_MSho_190514.png','Черные туфли в классическом стиле — база для деловых образов','Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Барбари», г. Новороссийск','Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина',24569.00,'40-45'),(27,3,10,16,'IMG_MSho_190518.png','Туфли мужские светлые классика демисезонные','Туфли на низком каблуке кожаные','Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП',10155.00,'40-44'),(28,3,10,16,'IMG_MSho_191612.png','Туфли из натуральной кожи','Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Берестов», г. Москва','Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина',25625.00,'41-44'),(29,3,11,10,'IMG_MB_174349.png','Ботинки мужские демисезонные','Ботинки из натуральной кожи темно-коричневого и черного цвета на шнурках. Производитель: Дом обуви «Берестов», г. Москва','Верх — натуральная кожа, подкладка — текстиль, подошва — искусственный материал',21500.00,'39-45'),(30,3,11,13,'IMG_MB_191200.png','Ботинки черные из натуральной кожи','Ботинки из натуральной кожи насыщенного черного цвета. Производитель: ЗАО «Кожевенные традиции», г. Вятка','Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит',14567.00,'39-45'),(31,3,11,10,'IMG_MB_191205.png','Ботинки зимние классические','Натуральная кожа, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск','Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП',15670.00,'39-45');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subcategories`
--

DROP TABLE IF EXISTS `subcategories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subcategories` (
  `id` int(10) unsigned NOT NULL,
  `category_id` int(10) unsigned NOT NULL,
  `name` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_subcat` (`category_id`,`name`),
  CONSTRAINT `fk_subcat_cat` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subcategories`
--

LOCK TABLES `subcategories` WRITE;
/*!40000 ALTER TABLE `subcategories` DISABLE KEYS */;
INSERT INTO `subcategories` VALUES (3,1,'Босоножки'),(1,1,'Кроссовки'),(2,1,'Сапоги'),(4,1,'Туфли'),(6,2,'Босоножки'),(8,2,'Кроссовки'),(5,2,'Сапоги'),(7,2,'Туфли'),(11,3,'Ботинки'),(9,3,'Кроссовки'),(10,3,'Туфли');
/*!40000 ALTER TABLE `subcategories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role`
--

DROP TABLE IF EXISTS `user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_role` (
  `id` int(10) unsigned NOT NULL,
  `role` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `role` (`role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role`
--

LOCK TABLES `user_role` WRITE;
/*!40000 ALTER TABLE `user_role` DISABLE KEYS */;
INSERT INTO `user_role` VALUES (3,'Авторизованный пользователь'),(1,'Администратор'),(2,'Менеджер');
/*!40000 ALTER TABLE `user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int(10) unsigned NOT NULL,
  `lastname` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `firstname` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `middlename` varchar(100) COLLATE utf8_unicode_ci DEFAULT NULL,
  `login` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `role_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `login` (`login`),
  KEY `fk_users_role` (`role_id`),
  CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `user_role` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Иванов','Иван','Сергеевич','isivanov',1),(2,'Петров','Пётр','Алексеевич','papetrov',2),(3,'Сидорова','Анна','Дмитриевна','asidorova',3),(4,'Кузнецова','Екатерина','Андреевна','ekuznetsova',2),(5,'Смирнов','Дмитрий','Владимирович','dsmirnov',3),(6,'Попов','Алексей','Николаевич','apopov',1),(7,'Васильева','Ольга','Игоревна','ovasileva',3),(8,'Соколов','Павел','Викторович','psokolov',2),(9,'Михайлова','Татьяна','Юрьевна','tmikhailova',3),(10,'Новикова','Наталья','Сергеевна','nnovikova',2),(11,'Фёдоров','Андрей','Максимович','afedorov',1),(12,'Морозов','Сергей','Павлович','smorozov',3),(13,'Волкова','Юлия','Александровна','jvolkova',2),(14,'Алексеев','Артём','Евгеньевич','aalekseev',3),(15,'Лебедева','Ирина','Владимировна','ilebedeva',3),(16,'Егоров','Никита','Денисович','negorov',2),(17,'Павлова','Елена','Петровна','epavlova',3),(18,'Козлов','Роман','Олегович','rkozlov',1),(19,'Степанова','Виктория','Романовна','vstepanova',2),(20,'Николаев','Владимир','Иванович','vnikolaev',3),(21,'Николь','Николь','—','ANA',1);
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

-- Dump completed on 2026-12-15 11:21:46
