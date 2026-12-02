-- phpMyAdmin SQL Dump
-- Database: `kopi_pablo`
-- Bersih & Ringkas (Hanya Tabel Inti Toko Kopi Pablo)
-- Generated for MySQL / MariaDB

SET NAMES utf8mb4;
SET TIME_ZONE='+00:00';
SET FOREIGN_KEY_CHECKS = 0;

-- --------------------------------------------------------

--
-- 1. Table structure for table `users` (Pengguna: Admin & Customer)
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'customer',
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- 2. Table structure for table `categories` (Kategori Menu)
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'fa-solid fa-mug-hot',
  `order` int(11) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- 3. Table structure for table `products` (Daftar Menu & Harga)
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `category_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` bigint(20) unsigned NOT NULL DEFAULT '0',
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT '1',
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `total_sold` int(10) unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `products_slug_unique` (`slug`),
  KEY `products_category_id_foreign` (`category_id`),
  CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- 4. Table structure for table `orders` (Daftar Pesanan)
--

DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `order_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `table_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'menunggu',
  `total_amount` bigint(20) unsigned NOT NULL DEFAULT '0',
  `payment_method` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'qris',
  `pickup_time` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Secepatnya',
  `reschedule_status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reschedule_notes` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `orders_order_number_unique` (`order_number`),
  KEY `orders_user_id_foreign` (`user_id`),
  CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- 5. Table structure for table `order_details` (Rincian Item Pesanan)
--

DROP TABLE IF EXISTS `order_details`;
CREATE TABLE `order_details` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned DEFAULT NULL,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` bigint(20) unsigned NOT NULL,
  `quantity` int(10) unsigned NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtotal` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_details_order_id_foreign` (`order_id`),
  KEY `order_details_product_id_foreign` (`product_id`),
  CONSTRAINT `order_details_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Dumping data for core tables
-- --------------------------------------------------------

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `role`, `phone`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES 
('1', 'Admin Kopi Pablo', 'admin@kopipablo.id', 'admin', '081188997766', NULL, '$2y$12$TZSViId5CmxwxM5YeBt4Ne.jYs.j3ruF7G1nwz3UqddAzY4fvisym', NULL, '2026-07-12 10:33:08', '2026-07-12 10:33:08'),
('2', 'Mahasiswa Skripsi', 'customer@kopipablo.id', 'customer', '081234567890', NULL, '$2y$12$GaLCQAhNFMYlmLyB5gfj1eusOBxta5F1OovS4XmUS6Rg9YAyWIayW', NULL, '2026-07-12 10:33:08', '2026-07-12 10:33:08');

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `icon`, `order`, `is_active`, `created_at`, `updated_at`) VALUES 
('1', 'Kopi Susu Series', 'kopi-susu-series', NULL, 'fa-coffee', '1', '1', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('2', 'Flavoured Latte Series', 'flavoured-latte-series', NULL, 'fa-mug-hot', '2', '1', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('3', 'Coldbrew Series', 'coldbrew-series', NULL, 'fa-wine-bottle', '3', '1', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('4', 'Pabloricano Series', 'pabloricano-series', NULL, 'fa-glass-water', '4', '1', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('5', 'Non Coffee Series', 'non-coffee-series', NULL, 'fa-cubes', '5', '1', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('6', 'Sebotol Pablo (1 Liter)', 'sebotol-pablo', NULL, 'fa-bottle-water', '6', '1', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('7', 'Adds On (Topping)', 'adds-on', NULL, 'fa-plus-circle', '7', '1', '2026-07-14 19:28:40', '2026-07-14 19:28:40');

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `slug`, `description`, `price`, `image`, `is_available`, `is_featured`, `total_sold`, `created_at`, `updated_at`) VALUES 
('1', '1', 'Kopi Susu Pablo (Reguler)', 'kopi-susu-pablo-reguler', 'Iced palm sugar latte khas Kopi Pablo (Reguler: 10K / Large: 16K)', '10000', '/img/products/compressed/dsc5390.jpg', '1', '1', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('2', '1', 'Kopi Susu Pablo (Large)', 'kopi-susu-pablo-large', 'Iced palm sugar latte ukuran Large (16K)', '16000', '/img/products/compressed/dsc5390.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('3', '1', 'Kopi Susu Strong (Reguler)', 'kopi-susu-strong-reguler', 'Iced palm sugar latte with double espresso (Reguler: 13K / Large: 19K)', '13000', '/img/products/compressed/dsc5549.jpg', '1', '1', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('4', '1', 'Kopi Susu Strong (Large)', 'kopi-susu-strong-large', 'Iced palm sugar latte with double espresso ukuran Large (19K)', '19000', '/img/products/compressed/dsc5549.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('5', '1', 'Kopi Susu Coconut', 'kopi-susu-coconut', 'Iced latte with coconut milk (Reguler: 12K / Large: 18K)', '12000', '/img/products/compressed/dsc5387.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('6', '1', 'Kopi Susu Strawberry', 'kopi-susu-strawberry', 'Iced latte with creamy strawberry milk (Reguler: 12K / Large: 18K)', '12000', '/img/products/compressed/dsc5385.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('7', '1', 'Kopi Susu Less Sugar', 'kopi-susu-less-sugar', 'Iced palm sugar latte with less sugar (Reguler: 10K / Large: 16K)', '10000', '/img/products/compressed/dsc5449.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('8', '2', 'Salted Caramel Latte', 'salted-caramel-latte', 'Creamy latte with salted caramel sauce (Reguler: 12K / Large: 18K)', '12000', '/img/products/compressed/dsc5480.jpg', '1', '1', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('9', '2', 'Butterscotch Sea Salt Latte', 'butterscotch-sea-salt-latte', 'Butterscotch flavoured latte with sea salt cream and cookie crumble on top (Reguler: 15K / Large: 21K)', '15000', '/img/products/compressed/dsc5351.jpg', '1', '1', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('10', '2', 'Cheese Cream Latte', 'cheese-cream-latte', 'Cheese flavoured latte with cream cheese on top (Reguler: 15K / Large: 21K)', '15000', '/img/products/compressed/dsc8424.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('11', '2', 'Hazelnut Latte', 'hazelnut-latte', 'Iced latte with hazelnut syrup (Reguler: 12K / Large: 18K)', '12000', '/img/products/compressed/dsc5468.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('12', '3', 'Coffee Cranberry / Kopi Hitam Pablo', 'coffee-cranberry', 'Coldbrew with cranberry juice (Reguler: 10K / Large: 16K)', '10000', '/img/products/compressed/dsc5464.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('13', '3', 'Coldbrew Cream', 'coldbrew-cream', 'Coldbrew with Butterscotch cream (Reguler: 15K / Large: 21K)', '15000', '/img/products/compressed/dsc5595.jpg', '1', '1', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('14', '4', 'Pabloricano Original', 'pabloricano-original', '100% Arabica Americano, no sugar (Reguler: 10K / Large: 16K)', '10000', '/img/products/compressed/dsc5345.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('15', '4', 'Pabloricano Peach', 'pabloricano-peach', 'Peach Flavoured 100% Arabica Americano (Reguler: 12K / Large: 18K)', '12000', '/img/products/compressed/dsc5280.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('16', '4', 'Pabloricano Berry Mint', 'pabloricano-berry-mint', 'Berry and Mint flavoured 100% Arabica Americano (Reguler: 12K / Large: 18K)', '12000', '/img/products/compressed/dsc5475.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('17', '5', 'Strawberry Milk', 'strawberry-milk', 'Fresh strawberry jam with smooth, creamy milk (Reguler: 12K / Large: 18K)', '12000', '/img/products/compressed/dsc5283.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('18', '5', 'Orange Vanilla', 'orange-vanilla', 'Fresh orange juice with creamy vanilla milk (Reguler: 10K / Large: 16K)', '10000', '/img/products/compressed/dsc5607.jpg', '1', '1', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('19', '5', 'Choco Hazelnut', 'choco-hazelnut', 'Creamy chocolate milk with hazelnut syrup (Reguler: 12K / Large: 18K)', '12000', '/img/products/compressed/dsc5457.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('20', '5', 'Choco Cheese Cream', 'choco-cheese-cream', 'Chocolate milk with cheese cream on top (Reguler: 15K / Large: 21K)', '15000', '/img/products/compressed/dsc5297.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('21', '5', 'Luo Han Kuo Honey Lime', 'luo-han-kuo-honey-lime', 'Herbal drink with Luo Han Kuo, fresh lime, and natural honey (Reguler: 12K / Large: 18K)', '12000', '/img/products/compressed/dsc5325.jpg', '1', '1', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('22', '6', 'Sebotol Kopi Susu Pablo (1 Liter)', 'sebotol-kopi-susu-pablo', 'Kopi Susu Pablo kemasan botol 1 Liter siap saji (70K)', '70000', '/img/products/compressed/dsc5309.jpg', '1', '1', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('23', '6', 'Sebotol Kopi Susu Less Sugar (1 Liter)', 'sebotol-kopi-susu-less-sugar', 'Kopi Susu Less Sugar kemasan botol 1 Liter (75K)', '75000', '/img/products/compressed/dsc5340.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('24', '6', 'Sebotol Choco Hazelnut (1 Liter)', 'sebotol-choco-hazelnut', 'Choco Hazelnut creamy kemasan botol 1 Liter (75K)', '75000', '/img/products/compressed/dsc5390.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('25', '6', 'Sebotol Orange Vanilla (1 Liter)', 'sebotol-orange-vanilla', 'Orange Vanilla creamy kemasan botol 1 Liter (75K)', '75000', '/img/products/compressed/dsc5549.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('26', '6', 'Sebotol Kopi Susu Strong (1 Liter)', 'sebotol-kopi-susu-strong', 'Kopi Susu Strong Double Espresso kemasan botol 1 Liter (85K)', '85000', '/img/products/compressed/dsc5387.jpg', '1', '1', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('27', '6', 'Sebotol Kopi Susu Coconut (1 Liter)', 'sebotol-kopi-susu-coconut', 'Kopi Susu Coconut kemasan botol 1 Liter (85K)', '85000', '/img/products/compressed/dsc5385.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('28', '6', 'Sebotol Kopi Susu Strawberry (1 Liter)', 'sebotol-kopi-susu-strawberry', 'Kopi Susu Strawberry kemasan botol 1 Liter (85K)', '85000', '/img/products/compressed/dsc5449.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('29', '6', 'Sebotol Salted Caramel Latte (1 Liter)', 'sebotol-salted-caramel-latte', 'Salted Caramel Latte kemasan botol 1 Liter (85K)', '85000', '/img/products/compressed/dsc5480.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('30', '6', 'Sebotol Strawberry Milk (1 Liter)', 'sebotol-strawberry-milk', 'Strawberry Milk kemasan botol 1 Liter (85K)', '85000', '/img/products/compressed/dsc5351.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('31', '7', 'Extra Shot Espresso', 'extra-shot-espresso', 'Tambahan 1 shot espresso murni (3K)', '3000', '/img/products/compressed/dsc8424.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('32', '7', 'Sea Salt Cream', 'sea-salt-cream', 'Tambahan topping cream sea salt gurih (3K)', '3000', '/img/products/compressed/dsc5468.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('33', '7', 'Cheese Cream', 'cheese-cream', 'Tambahan topping cream cheese lembut (3K)', '3000', '/img/products/compressed/dsc5464.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40'),
('34', '7', 'Extra Caramel Crumble', 'extra-caramel-crumble', 'Tambahan remahan cookie caramel renyah (3K)', '3000', '/img/products/compressed/dsc5595.jpg', '1', '0', '0', '2026-07-14 19:28:40', '2026-07-14 19:28:40');

-- Dumping data for table `orders`: 0 rows

-- Dumping data for table `order_details`: 0 rows

-- --------------------------------------------------------
-- 6. Table structure for table `migrations` (Catatan Migrasi Laravel)
-- --------------------------------------------------------

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_01_01_000003_create_kopi_pablo_tables', 1),
(5, '2026_07_22_000001_add_pickup_schedule_to_orders_table', 1);

SET FOREIGN_KEY_CHECKS = 1;
