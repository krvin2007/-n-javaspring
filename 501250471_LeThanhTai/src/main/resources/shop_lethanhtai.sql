DROP DATABASE IF EXISTS `shop_lethanhtai`;
CREATE DATABASE `shop_lethanhtai` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `shop_lethanhtai`;

SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

--
-- Table structure for table `brands`
--
CREATE TABLE `brands` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Table structure for table `categories`
--
CREATE TABLE `categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `sort` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Table structure for table `colors`
--
CREATE TABLE `colors` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `color_code` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Table structure for table `sizes`
--
CREATE TABLE `sizes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Table structure for table `employees`
--
CREATE TABLE `employees` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `role` enum('ADMIN','MANAGER','STAFF') DEFAULT 'STAFF',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Table structure for table `customers`
--
CREATE TABLE `customers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Table structure for table `carts`
--
CREATE TABLE `carts` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) NOT NULL,
  `total_quantity` int(11) NOT NULL DEFAULT 1,
  `total_price` decimal(38,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `customer_id` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Table structure for table `products`
--
CREATE TABLE `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `material` varchar(100) DEFAULT NULL,
  `gender` enum('Nam','Nữ','Unisex') DEFAULT NULL,
  `status` enum('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  KEY `brand_id` (`brand_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  CONSTRAINT `products_ibfk_2` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Table structure for table `product_images`
--
CREATE TABLE `product_images` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `product_images_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Table structure for table `product_variants`
--
CREATE TABLE `product_variants` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `color_id` int(11) NOT NULL,
  `size_id` int(11) NOT NULL,
  `sku` varchar(100) DEFAULT NULL,
  `price` decimal(12,2) NOT NULL,
  `sale_price` decimal(12,2) DEFAULT NULL,
  `stock` int(11) DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sku` (`sku`),
  KEY `product_id` (`product_id`),
  KEY `color_id` (`color_id`),
  KEY `size_id` (`size_id`),
  CONSTRAINT `product_variants_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `product_variants_ibfk_2` FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`),
  CONSTRAINT `product_variants_ibfk_3` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Table structure for table `cart_items`
--
CREATE TABLE `cart_items` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `cart_id` bigint(20) NOT NULL,
  `variant_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(38,2) DEFAULT NULL,
  `total` decimal(38,2) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cart_id` (`cart_id`),
  KEY `variant_id` (`variant_id`),
  CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`),
  CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Stand-in structure for view `vw_product_list`
--
CREATE VIEW `vw_product_list` AS 
SELECT 
  `p`.`id` AS `id`, 
  `p`.`name` AS `name`, 
  `c`.`id` AS `category_id`, 
  `c`.`url` AS `category_url`, 
  (select `pi`.`image_url` from `product_images` `pi` where `pi`.`product_id` = `p`.`id` limit 1) AS `image`, 
  min(coalesce(`pv`.`sale_price`,`pv`.`price`)) AS `price`, 
  sum(`pv`.`stock`) AS `stock`, 
  `p`.`status` AS `status`, 
  `p`.`created_at` AS `created_at` 
FROM ((`products` `p` left join `product_variants` `pv` on(`p`.`id` = `pv`.`product_id`)) join `categories` `c` on(`p`.`category_id` = `c`.`id`)) 
GROUP BY `p`.`id` ;

-- --------------------------------------------------------
-- Dumping data
-- --------------------------------------------------------

INSERT INTO `brands` (`id`, `name`, `logo`, `created_at`) VALUES
(1, 'Xiaomi', 'xiaomi-logo.png', '2026-07-01 08:00:00'),
(2, 'OPPO', 'oppo-logo.png', '2026-07-01 08:00:00'),
(3, 'Lenovo', 'lenovo-logo.png', '2026-07-01 08:00:00'),
(4, 'HP', 'hp-logo.png', '2026-07-01 08:00:00'),
(5, 'Realme', 'realme-logo.png', '2026-07-01 08:00:00'),
(6, 'Anker', 'anker-logo.png', '2026-07-01 08:00:00'),
(7, 'Razer', 'razer-logo.png', '2026-07-01 08:00:00'),
(8, 'Edifier', 'edifier-logo.png', '2026-07-01 08:00:00'),
(9, 'Apple', 'apple-logo.png', '2026-07-01 08:00:00'),
(10, 'Samsung', 'samsung-logo.png', '2026-07-01 08:00:00');

INSERT INTO `categories` (`id`, `name`, `url`, `sort`, `description`, `created_at`) VALUES
(1, 'Điện thoại', 'dien-thoai', '1', 'Smartphone chính hãng giá tốt', '2026-07-01 08:00:00'),
(2, 'Laptop', 'laptop', '2', 'Laptop học tập, văn phòng và gaming', '2026-07-01 08:00:00'),
(3, 'Máy tính bảng', 'may-tinh-bang', '3', 'Tablet màn hình đẹp đa năng', '2026-07-01 08:00:00'),
(4, 'Tai nghe', 'am-thanh', '4', 'Tai nghe và loa chất lượng cao', '2026-07-01 08:00:00'),
(5, 'Phụ kiện', 'phu-kien', '5', 'Sạc, cáp, pin dự phòng chính hãng', '2026-07-01 08:00:00'),
(6, 'Gaming Gear (Bàn phím, Lót chuột, Tay cầm)', 'gaming', '6', 'Chuột, bàn phím cơ chơi game', '2026-07-01 08:00:00');

INSERT INTO `colors` (`id`, `name`, `color_code`) VALUES
(1, 'Đen mờ', '#1C1C1E'),
(2, 'Xanh dương', '#005B94'),
(3, 'Bạc', '#DDDFDE'),
(4, 'Trắng', '#F9F6EE'),
(5, 'Xanh lá', '#2E8B57'),
(6, 'Tím', '#6A0DAD'),
(7, 'Hồng', '#FFC0CB'),
(8, 'Vàng', '#FFD700');

INSERT INTO `sizes` (`id`, `name`) VALUES
(1, '128GB'),
(2, '256GB'),
(3, '512GB'),
(4, '1TB'),
(5, '8GB RAM / 256GB SSD'),
(6, '16GB RAM / 512GB SSD'),
(7, '32GB RAM / 1TB SSD'),
(8, 'Tiêu chuẩn'),
(9, 'Bản Pro'),
(10, 'Bản Max'),
(11, 'Bản Ultra');

INSERT INTO `products` (`id`, `category_id`, `brand_id`, `name`, `description`, `material`, `gender`, `status`, `created_at`) VALUES
(1, 1, 9, 'iPhone 15 Pro Max', 'Flagship Apple cao cấp, khung titan, chip A17 Pro.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(2, 1, 10, 'Samsung Galaxy S24 Ultra', 'Flagship Samsung, camera zoom 100x AI, bút S-Pen.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(3, 1, 1, 'Xiaomi 14 Ultra', 'Flagship Xiaomi camera Leica cảm biến 1 inch siêu khủng.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(4, 1, 2, 'OPPO Find X7 Ultra', 'Camera kép tiềm vọng, màn hình 2K siêu sáng.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(5, 1, 10, 'Google Pixel 8 Pro', 'Chụp ảnh chân thực đỉnh cao, hỗ trợ cập nhật 7 năm.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(6, 1, 1, 'OnePlus 12', 'Sức mạnh hiệu năng đỉnh cao, sạc siêu tốc 100W.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(7, 1, 7, 'Asus ROG Phone 8', 'Điện thoại gaming chuyên nghiệp, LED Anime Matrix.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(8, 1, 2, 'Vivo X100 Pro', 'Ống kính Zeiss cao cấp, chip Dimensity 9300.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(9, 1, 5, 'Realme GT5 Pro', 'Sức mạnh Snapdragon 8 Gen 3 giá tốt nhất.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(10, 1, 9, 'Sony Xperia 1 VI', 'Màn hình 4K HDR OLED chuyên nghiệp.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(11, 1, 9, 'iPhone 15 Pro', 'Màn hình Super Retina XDR 6.1 inch, khung titan.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(12, 1, 10, 'Samsung Galaxy S24+', 'Hiệu năng mạnh mẽ với chip Exynos 2400.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(13, 1, 1, 'Xiaomi 14T Pro', 'Camera Leica cao cấp, Dimensity 9300+ mượt mà.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(14, 1, 2, 'OPPO Reno 12 Pro', 'Chuyên gia chân dung AI thế hệ mới.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(15, 1, 10, 'Google Pixel 8a', 'Trải nghiệm AI thuần khiết giá tiếp cận.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(16, 1, 1, 'OnePlus 12R', 'Sát thủ flagship cấu hình mạnh, pin trâu.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(17, 1, 7, 'Asus Zenfone 11 Ultra', 'Smartphone cao cấp pin khủng, màn hình 144Hz.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(18, 1, 2, 'Điện thoại phổ thông Nokia 105 4G', 'Điện thoại phổ thông bền bỉ, thời lượng pin trâu nghe gọi rõ ràng.', 'Nhựa siêu bền', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(19, 1, 5, 'Realme 12 Pro+', 'Thiết kế mặt lưng da, camera zoom tiềm vọng.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(20, 1, 9, 'Điện thoại phổ thông Nokia 110 4G', 'Điện thoại cơ bản hỗ trợ đài FM, khe thẻ nhớ phát nhạc.', 'Nhựa siêu bền', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(21, 2, 9, 'MacBook Pro M3', 'Apple MacBook Pro M3 mỏng nhẹ, pin trâu 22 tiếng.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(22, 2, 3, 'Dell XPS 15', 'Ultrabook màn hình InfinityEdge OLED cao cấp.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(23, 2, 3, 'ThinkPad X1 Carbon', 'Laptop doanh nhân siêu bền nhẹ khung carbon.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(24, 2, 7, 'Asus ROG Zephyrus G14', 'Laptop gaming mỏng nhẹ, màn ROG Nebula OLED.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(25, 2, 4, 'HP Spectre x360', 'Laptop xoay gập 2-in-1 cao cấp, kèm bút cảm ứng.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(26, 2, 3, 'Acer Predator Helios 16', 'Laptop gaming cấu hình khủng RTX 4070.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(27, 2, 3, 'Lenovo Legion 5 Pro', 'Laptop gaming quốc dân tản nhiệt cực tốt.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(28, 2, 7, 'MSI Creator Z17', 'Laptop thiết kế đồ họa chuyên nghiệp.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(29, 2, 3, 'Gigabyte Aero 16', 'Màn hình OLED 4K cân chỉnh màu hoàn hảo.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(30, 2, 3, 'LG Gram 17', 'Laptop màn hình 17 inch siêu nhẹ chỉ 1.35kg.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(31, 2, 9, 'MacBook Air M3', 'Mỏng nhẹ tuyệt đối, hiệu năng vượt trội với chip M3.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(32, 2, 3, 'Dell Inspiron 16', 'Laptop văn phòng màn hình lớn 16 inch tiện lợi.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(33, 2, 3, 'ThinkPad E16', 'Laptop văn phòng bền bỉ, bàn phím gõ cực êm.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(34, 2, 7, 'Asus TUF Gaming A15', 'Laptop gaming bền bỉ chuẩn quân đội.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(35, 2, 4, 'HP Envy x360', 'Laptop xoay gập giá tốt, màn hình cảm ứng mượt mà.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(36, 2, 3, 'Acer Aspire 7', 'Laptop gaming học sinh sinh viên giá tốt nhất.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(37, 2, 3, 'Lenovo IdeaPad Slim 5', 'Mỏng nhẹ, vỏ nhôm sang trọng hiệu năng cao.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(38, 2, 7, 'MSI Katana 15', 'Laptop gaming RTX 4050 chiến mọi game.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(39, 2, 3, 'Gigabyte G5', 'Laptop gaming quốc dân cấu hình khỏe giá rẻ.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(40, 2, 3, 'LG Gram 14', 'Laptop siêu nhẹ 990g cho người hay di chuyển.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(41, 3, 9, 'iPad Pro M4', 'iPad siêu mỏng nhẹ, chip M4 cực mạnh, màn OLED Ultra.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(42, 3, 10, 'Samsung Galaxy Tab S9 Ultra', 'Màn hình Dynamic AMOLED 2X 14.6 inch chống nước.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(43, 3, 1, 'Xiaomi Pad 6 Max', 'Màn hình 14 inch cực lớn giải trí đỉnh cao.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(44, 3, 3, 'Lenovo Tab P12 Pro', 'Tablet giải trí gia đình màn hình 2K sắc nét.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(45, 3, 1, 'OnePlus Pad', 'Thiết kế kim loại nguyên khối, màn hình tỷ lệ 7:5 độc đáo.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(46, 3, 10, 'Huawei MatePad Pro 13.2', 'Màn hình OLED viền siêu mỏng, siêu nhẹ.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(47, 3, 2, 'Oppo Pad 2', 'Chip Dimensity 9000 mạnh mẽ, sạc SuperVOOC.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(48, 3, 4, 'Surface Pro 10', 'Máy tính 2-in-1 chạy Windows chuyên nghiệp.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(49, 3, 2, 'Vivo Pad 3 Pro', 'Màn hình 144Hz mượt mà chơi game cực đã.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(50, 3, 1, 'Amazon Fire Max 11', 'Tablet bền bỉ giá rẻ cho nhu cầu cơ bản.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(51, 3, 9, 'iPad Air M2', 'Hiệu năng tiệm cận dòng Pro với chip M2.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(52, 3, 10, 'Samsung Galaxy Tab S9 FE', 'Tablet kháng nước IP68 kèm bút S-Pen giá mềm.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(53, 3, 1, 'Xiaomi Pad 6', 'Tablet học tập giải trí quốc dân màn 144Hz.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(54, 3, 3, 'Lenovo Tab M11', 'Màn hình lớn học tập online cho học sinh.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(55, 3, 1, 'OnePlus Pad Go', 'Tablet phân khúc phổ thông pin cực trâu.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(56, 3, 10, 'Huawei MatePad 11.5', 'Màn hình nhám chống chói, hỗ trợ bàn phím.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(57, 3, 2, 'Oppo Pad Neo', 'Thiết kế thời trang, loa quad to rõ.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(58, 3, 4, 'Surface Go 4', 'Máy tính bảng Windows nhỏ gọn làm văn phòng tốt.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(59, 3, 1, 'Honor Pad 9', 'Màn hình 12.1 inch 120Hz siêu mượt.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(60, 3, 1, 'Amazon Fire HD 10', 'Tablet đọc sách xem phim giá rẻ bền bỉ.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(61, 4, 9, 'Tai nghe chụp tai Bluetooth Sony WH-1000XM5', 'Tai nghe chụp tai chống ồn chủ động đỉnh cao.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(62, 4, 9, 'Tai nghe nhét tai Bluetooth AirPods Pro 2', 'Tai nghe in-ear Apple, chống ồn tốt hơn gấp đôi.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(63, 4, 6, 'Tai nghe chụp tai Bluetooth Bose QuietComfort Ultra', 'Chất âm cao cấp và êm ái hàng đầu.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(64, 4, 8, 'Tai nghe chụp tai Bluetooth Sennheiser Momentum 4', 'Thời lượng pin khủng lên đến 60 tiếng.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(65, 4, 8, 'Tai nghe chụp tai Bluetooth JBL Tour One M2', 'Tai nghe chụp tai thông minh điều khiển cảm ứng.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(66, 4, 8, 'Tai nghe chụp tai Bluetooth Marshall Major V', 'Phong cách cổ điển rock n roll biểu tượng.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(67, 4, 8, 'Tai nghe chụp tai Bluetooth Edifier W820NB', 'Tai nghe Bluetooth chống ồn chủ động giá rẻ.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(68, 4, 8, 'Tai nghe nhét tai Bluetooth Soundpeats Engine4', 'Tai nghe True Wireless Hi-Res giá tốt nhất.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(69, 4, 8, 'Tai nghe chụp tai Bluetooth Shure Aonic 50', 'Chất lượng âm thanh phòng thu studio.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(70, 4, 8, 'Tai nghe thể thao Bluetooth Jabra Elite 10', 'Tai nghe thể thao chống nước, bám tai cực tốt.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(71, 4, 9, 'Tai nghe nhét tai Bluetooth Sony WF-1000XM5', 'Tai nghe True Wireless chống ồn đỉnh nhất của Sony.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(72, 4, 9, 'Tai nghe nhét tai Bluetooth AirPods 3', 'Tai nghe mở Apple đeo thoải mái, âm thanh vòm.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(73, 4, 6, 'Tai nghe nhét tai có dây Sony MDR-EX15AP', 'Chất âm trầm ấm áp, dây chống rối siêu bền.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(74, 4, 8, 'Tai nghe chụp tai Bluetooth Sennheiser Accentum', 'Chất âm Sennheiser đặc trưng giá tiếp cận.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(75, 4, 8, 'Tai nghe chụp tai có dây Sennheiser HD 206', 'Tai nghe chụp tai có dây âm thanh chi tiết, thiết kế nhẹ.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(76, 4, 8, 'Tai nghe Gaming có dây Razer BlackShark V2 X', 'Tai nghe gaming có dây, hỗ trợ âm thanh vòm 7.1.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(77, 4, 8, 'Tai nghe Gaming Bluetooth Logitech G435', 'Tai nghe chụp tai gaming kết nối không dây bluetooth siêu nhẹ.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(78, 4, 8, 'Tai nghe nhét tai Bluetooth Soundpeats Air4 Pro', 'Tai nghe chống ồn chủ động giá học sinh.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(79, 4, 9, 'Tai nghe chụp tai Bluetooth Beats Studio Pro', 'Chất âm Beats sôi động, phù hợp nhạc trẻ.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(80, 4, 8, 'Tai nghe thể thao Bluetooth Jabra Elite 8 Active', 'Siêu bền bỉ chuẩn quân đội chống bụi nước.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(81, 5, 6, 'Anker 737 PowerCore 24K', 'Pin dự phòng 24000mAh sạc nhanh 140W.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(82, 5, 6, 'Baseus Blade 100W', 'Pin dự phòng siêu mỏng sạc nhanh cho laptop.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(83, 5, 6, 'Ugreen Nexode 100W Charger', 'Củ sạc GaN 4 cổng tiện dụng an toàn.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(84, 5, 10, 'Samsung Wireless Charger Duo', 'Đế sạc không dây kép cho điện thoại và đồng hồ.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(85, 5, 9, 'Belkin BoostCharge Pro 3-in-1', 'Đế sạc không dây 3-in-1 cao cấp chuẩn MagSafe.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(86, 5, 9, 'Apple MagSafe Charger', 'Sạc không dây nam châm zin cho iPhone.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(87, 5, 6, 'SanDisk Extreme Portable SSD 1TB', 'Ổ cứng di động siêu bền chống va đập.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(88, 5, 6, 'Kingston DataTraveler Max 256GB', 'USB tốc độ cao như ổ cứng SSD.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(89, 5, 6, 'WD My Passport 2TB', 'Ổ cứng HDD di động lưu trữ dung lượng lớn.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(90, 5, 1, 'Xiaomi Power Bank 3 20000mAh', 'Sạc dự phòng dung lượng lớn bền bỉ.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(91, 5, 6, 'Anker Nano Power Bank', 'Sạc dự phòng mini cắm trực tiếp tiện lợi.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(92, 5, 6, 'Baseus Adaman 65W', 'Pin dự phòng vỏ nhôm hiển thị phần trăm pin led.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(93, 5, 6, 'Ugreen 65W GaN Charger', 'Củ sạc 3 cổng nhỏ gọn mang đi làm.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(94, 5, 10, 'Samsung 45W Travel Adapter', 'Sạc siêu nhanh 2.0 cho Galaxy S24 Ultra.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(95, 5, 9, 'Belkin BoostCharge 10K', 'Pin dự phòng 10000mAh nhỏ gọn thời trang.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(96, 5, 9, 'Apple 20W USB-C Adapter', 'Củ sạc nhanh chuẩn hãng cho iPhone.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(97, 5, 10, 'Samsung T7 Shield SSD 1TB', 'SSD di động vỏ cao su chống nước va đập.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(98, 5, 6, 'Kingston XS2000 SSD 1TB', 'SSD siêu nhỏ tốc độ đọc ghi 2000MB/s.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(99, 5, 6, 'WD Elements 1TB', 'Ổ cứng di động sao lưu dữ liệu máy tính.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(100, 5, 1, 'Xiaomi Wireless Charger 30W', 'Đế sạc không dây tản nhiệt quạt gió.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(101, 6, 7, 'Chuột gaming Razer Basilisk V3', 'Chuột gaming công thái học RGB Chroma cực đẹp.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(102, 6, 7, 'Chuột gaming Logitech G502 LightSpeed', 'Chuột gaming không dây huyền thoại độ nhạy cao.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(103, 6, 7, 'Bàn phím cơ Corsair K100 RGB', 'Bàn phím cơ flagship switch quang học.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(104, 6, 7, 'Bàn phím cơ SteelSeries Apex Pro', 'Bàn phím cơ switch OmniPoint chỉnh độ nhạy phím.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(105, 6, 6, 'Tay cầm chơi game DualSense PS5', 'Tay cầm chơi game thế hệ mới của Sony, phản hồi rung chân thực.', 'Nhựa cứng cao cấp', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(106, 6, 7, 'Chuột gaming Asus ROG Harpe Ace', 'Chuột gaming siêu nhẹ chỉ 54g, thiết kế chuyên nghiệp.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(107, 6, 7, 'Lót chuột gaming Glorious Stitch', 'Lót chuột gaming viền khâu siêu bền, bề mặt di mượt.', 'Cao su & Vải', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(108, 6, 7, 'Bàn phím cơ Keychron Q1 Pro', 'Bàn phím cơ custom vỏ nhôm nguyên khối kết nối không dây.', 'Hợp kim nhôm', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(109, 6, 7, 'Bàn phím cơ Razer BlackWidow V4 Pro', 'Bàn phím cơ Razer cao cấp hệ thống phím macro đa năng.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(110, 6, 7, 'Tay cầm chơi game Logitech F310', 'Tay cầm chơi game có dây chuẩn USB cho PC.', 'Nhựa cứng', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(111, 6, 7, 'Chuột gaming Razer DeathAdder V3 Pro', 'Chuột gaming siêu nhẹ form cầm ôm tay chuyên nghiệp.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(112, 6, 7, 'Lót chuột gaming Logitech G240', 'Lót chuột gaming cao su ma sát trung bình tối ưu mắt đọc.', 'Cao su & Vải', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(113, 6, 7, 'Bàn phím cơ Corsair K70 RGB TKL', 'Bàn phím cơ Tenkeyless gọn gàng cho game thủ.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(114, 6, 7, 'Bàn phím cơ SteelSeries Apex 7', 'Bàn phím cơ có màn hình OLED hiển thị thông tin.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(115, 6, 6, 'Tay cầm chơi game Xbox Wireless Controller', 'Tay cầm chơi game không dây kết nối Bluetooth cho PC và Xbox.', 'Nhựa cứng cao cấp', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(116, 6, 7, 'Bàn phím cơ Asus ROG Strix Scope', 'Bàn phím cơ switch ROG RX quang học siêu bền.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(117, 6, 7, 'Bàn phím cơ Glorious GMMK 2', 'Bàn phím cơ hotswap dễ dàng thay thế switch.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(118, 6, 7, 'Bàn phím cơ Keychron V1', 'Bàn phím cơ mạch xuôi nhựa ABS chắc chắn gõ êm.', 'Nhựa ABS', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(119, 6, 7, 'Bàn phím cơ Razer Huntsman V3 Pro', 'Bàn phím cơ switch analog cảm ứng lực nhấn phím.', 'Hợp kim & Kính', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00'),
(120, 6, 7, 'Tay cầm chơi game Razer Wolverine V2', 'Tay cầm chơi game chuyên nghiệp có dây cho PC và Xbox.', 'Nhựa & Cao su', 'Unisex', 'ACTIVE', '2026-07-01 08:00:00');

INSERT INTO `product_images` (`id`, `product_id`, `image_url`) VALUES
(1, 1, 'img/product-1.jpg'),
(2, 2, 'img/product-1.jpg'),
(3, 3, 'img/product-1.jpg'),
(4, 4, 'img/product-1.jpg'),
(5, 5, 'img/product-1.jpg'),
(6, 6, 'img/product-1.jpg'),
(7, 7, 'img/product-1.jpg'),
(8, 8, 'img/product-1.jpg'),
(9, 9, 'img/product-1.jpg'),
(10, 10, 'img/product-1.jpg'),
(11, 11, 'img/product-1.jpg'),
(12, 12, 'img/product-1.jpg'),
(13, 13, 'img/product-1.jpg'),
(14, 14, 'img/product-1.jpg'),
(15, 15, 'img/product-1.jpg'),
(16, 16, 'img/product-1.jpg'),
(17, 17, 'img/product-1.jpg'),
(18, 18, 'img/product-phone-basic.png'),
(19, 19, 'img/product-1.jpg'),
(20, 20, 'img/product-phone-basic.png'),
(21, 21, 'img/product-2.jpg'),
(22, 22, 'img/product-2.jpg'),
(23, 23, 'img/product-2.jpg'),
(24, 24, 'img/product-2.jpg'),
(25, 25, 'img/product-2.jpg'),
(26, 26, 'img/product-2.jpg'),
(27, 27, 'img/product-2.jpg'),
(28, 28, 'img/product-2.jpg'),
(29, 29, 'img/product-2.jpg'),
(30, 30, 'img/product-2.jpg'),
(31, 31, 'img/product-2.jpg'),
(32, 32, 'img/product-2.jpg'),
(33, 33, 'img/product-2.jpg'),
(34, 34, 'img/product-2.jpg'),
(35, 35, 'img/product-2.jpg'),
(36, 36, 'img/product-2.jpg'),
(37, 37, 'img/product-2.jpg'),
(38, 38, 'img/product-2.jpg'),
(39, 39, 'img/product-2.jpg'),
(40, 40, 'img/product-2.jpg'),
(41, 41, 'img/product-3.jpg'),
(42, 42, 'img/product-3.jpg'),
(43, 43, 'img/product-3.jpg'),
(44, 44, 'img/product-3.jpg'),
(45, 45, 'img/product-3.jpg'),
(46, 46, 'img/product-3.jpg'),
(47, 47, 'img/product-3.jpg'),
(48, 48, 'img/product-3.jpg'),
(49, 49, 'img/product-3.jpg'),
(50, 50, 'img/product-3.jpg'),
(51, 51, 'img/product-3.jpg'),
(52, 52, 'img/product-3.jpg'),
(53, 53, 'img/product-3.jpg'),
(54, 54, 'img/product-3.jpg'),
(55, 55, 'img/product-3.jpg'),
(56, 56, 'img/product-3.jpg'),
(57, 57, 'img/product-3.jpg'),
(58, 58, 'img/product-3.jpg'),
(59, 59, 'img/product-3.jpg'),
(60, 60, 'img/product-3.jpg'),
(61, 61, 'img/product-4.jpg'),
(62, 62, 'img/product-earbuds.png'),
(63, 63, 'img/product-4.jpg'),
(64, 64, 'img/product-4.jpg'),
(65, 65, 'img/product-4.jpg'),
(66, 66, 'img/product-4.jpg'),
(67, 67, 'img/product-4.jpg'),
(68, 68, 'img/product-earbuds.png'),
(69, 69, 'img/product-4.jpg'),
(70, 70, 'img/product-4.jpg'),
(71, 71, 'img/product-earbuds.png'),
(72, 72, 'img/product-earbuds.png'),
(73, 73, 'img/product-headphones-wired.png'),
(74, 74, 'img/product-4.jpg'),
(75, 75, 'img/product-headphones-wired.png'),
(76, 76, 'img/product-headphones-wired.png'),
(77, 77, 'img/product-4.jpg'),
(78, 78, 'img/product-4.jpg'),
(79, 79, 'img/product-4.jpg'),
(80, 80, 'img/product-4.jpg'),
(81, 81, 'img/product-5.jpg'),
(82, 82, 'img/product-5.jpg'),
(83, 83, 'img/product-5.jpg'),
(84, 84, 'img/product-5.jpg'),
(85, 85, 'img/product-5.jpg'),
(86, 86, 'img/product-5.jpg'),
(87, 87, 'img/product-5.jpg'),
(88, 88, 'img/product-5.jpg'),
(89, 89, 'img/product-5.jpg'),
(90, 90, 'img/product-5.jpg'),
(91, 91, 'img/product-5.jpg'),
(92, 92, 'img/product-5.jpg'),
(93, 93, 'img/product-5.jpg'),
(94, 94, 'img/product-5.jpg'),
(95, 95, 'img/product-5.jpg'),
(96, 96, 'img/product-5.jpg'),
(97, 97, 'img/product-5.jpg'),
(98, 98, 'img/product-5.jpg'),
(99, 99, 'img/product-5.jpg'),
(100, 100, 'img/product-5.jpg'),
(101, 101, 'img/product-6.jpg'),
(102, 102, 'img/product-6.jpg'),
(103, 103, 'img/product-keyboard.png'),
(104, 104, 'img/product-keyboard.png'),
(105, 105, 'img/product-gamepad.png'),
(106, 106, 'img/product-mousepad.png'),
(107, 107, 'img/product-mousepad.png'),
(108, 108, 'img/product-keyboard.png'),
(109, 109, 'img/product-keyboard.png'),
(110, 110, 'img/product-gamepad.png'),
(111, 111, 'img/product-6.jpg'),
(112, 112, 'img/product-mousepad.png'),
(113, 113, 'img/product-keyboard.png'),
(114, 114, 'img/product-keyboard.png'),
(115, 115, 'img/product-gamepad.png'),
(116, 116, 'img/product-keyboard.png'),
(117, 117, 'img/product-keyboard.png'),
(118, 118, 'img/product-keyboard.png'),
(119, 119, 'img/product-keyboard.png'),
(120, 120, 'img/product-gamepad.png');

INSERT INTO `product_variants` (`id`, `product_id`, `color_id`, `size_id`, `sku`, `price`, `sale_price`, `stock`, `image`) VALUES
(1, 1, 1, 2, 'PROD-1-SKU', 32990000.00, 29691000.00, 51, 'img/product-1.jpg'),
(2, 2, 2, 2, 'PROD-2-SKU', 29990000.00, 26991000.00, 52, 'img/product-1.jpg'),
(3, 3, 3, 2, 'PROD-3-SKU', 27990000.00, 25191000.00, 53, 'img/product-1.jpg'),
(4, 4, 4, 2, 'PROD-4-SKU', 23990000.00, 21591000.00, 54, 'img/product-1.jpg'),
(5, 5, 5, 2, 'PROD-5-SKU', 19990000.00, 17991000.00, 55, 'img/product-1.jpg'),
(6, 6, 6, 2, 'PROD-6-SKU', 18990000.00, 17091000.00, 56, 'img/product-1.jpg'),
(7, 7, 7, 2, 'PROD-7-SKU', 24990000.00, 22491000.00, 57, 'img/product-1.jpg'),
(8, 8, 8, 2, 'PROD-8-SKU', 21990000.00, 19791000.00, 58, 'img/product-1.jpg'),
(9, 9, 1, 2, 'PROD-9-SKU', 14990000.00, 13491000.00, 59, 'img/product-1.jpg'),
(10, 10, 2, 2, 'PROD-10-SKU', 34990000.00, 31491000.00, 60, 'img/product-1.jpg'),
(11, 11, 3, 2, 'PROD-11-SKU', 25990000.00, 23391000.00, 61, 'img/product-1.jpg'),
(12, 12, 4, 2, 'PROD-12-SKU', 22990000.00, 20691000.00, 62, 'img/product-1.jpg'),
(13, 13, 5, 2, 'PROD-13-SKU', 16990000.00, 15291000.00, 63, 'img/product-1.jpg'),
(14, 14, 6, 2, 'PROD-14-SKU', 12990000.00, 11691000.00, 64, 'img/product-1.jpg'),
(15, 15, 7, 2, 'PROD-15-SKU', 11990000.00, 10791000.00, 65, 'img/product-1.jpg'),
(16, 16, 8, 2, 'PROD-16-SKU', 13990000.00, 12591000.00, 66, 'img/product-1.jpg'),
(17, 17, 1, 2, 'PROD-17-SKU', 20990000.00, 18891000.00, 67, 'img/product-1.jpg'),
(18, 18, 2, 2, 'PROD-18-SKU', 750000.00, 750000.00, 68, 'img/product-phone-basic.png'),
(19, 19, 3, 2, 'PROD-19-SKU', 10990000.00, 9891000.00, 69, 'img/product-1.jpg'),
(20, 20, 4, 2, 'PROD-20-SKU', 750000.00, 750000.00, 70, 'img/product-phone-basic.png'),
(21, 21, 5, 6, 'PROD-21-SKU', 39990000.00, 35991000.00, 71, 'img/product-2.jpg'),
(22, 22, 6, 6, 'PROD-22-SKU', 44990000.00, 40491000.00, 72, 'img/product-2.jpg'),
(23, 23, 7, 6, 'PROD-23-SKU', 41990000.00, 37791000.00, 73, 'img/product-2.jpg'),
(24, 24, 8, 6, 'PROD-24-SKU', 36990000.00, 33291000.00, 74, 'img/product-2.jpg'),
(25, 25, 1, 6, 'PROD-25-SKU', 33990000.00, 30591000.00, 75, 'img/product-2.jpg'),
(26, 26, 2, 6, 'PROD-26-SKU', 38990000.00, 35091000.00, 76, 'img/product-2.jpg'),
(27, 27, 3, 6, 'PROD-27-SKU', 29990000.00, 26991000.00, 77, 'img/product-2.jpg'),
(28, 28, 4, 6, 'PROD-28-SKU', 49990000.00, 44991000.00, 78, 'img/product-2.jpg'),
(29, 29, 5, 6, 'PROD-29-SKU', 35990000.00, 32391000.00, 79, 'img/product-2.jpg'),
(30, 30, 6, 6, 'PROD-30-SKU', 31990000.00, 28791000.00, 80, 'img/product-2.jpg'),
(31, 31, 7, 6, 'PROD-31-SKU', 27990000.00, 25191000.00, 81, 'img/product-2.jpg'),
(32, 32, 8, 6, 'PROD-32-SKU', 17990000.00, 16191000.00, 82, 'img/product-2.jpg'),
(33, 33, 1, 6, 'PROD-33-SKU', 18990000.00, 17091000.00, 83, 'img/product-2.jpg'),
(34, 34, 2, 6, 'PROD-34-SKU', 21990000.00, 19791000.00, 84, 'img/product-2.jpg'),
(35, 35, 3, 6, 'PROD-35-SKU', 19990000.00, 17991000.00, 85, 'img/product-2.jpg'),
(36, 36, 4, 6, 'PROD-36-SKU', 15990000.00, 14391000.00, 86, 'img/product-2.jpg'),
(37, 37, 5, 6, 'PROD-37-SKU', 16990000.00, 15291000.00, 87, 'img/product-2.jpg'),
(38, 38, 6, 6, 'PROD-38-SKU', 20990000.00, 18891000.00, 88, 'img/product-2.jpg'),
(39, 39, 7, 6, 'PROD-39-SKU', 16490000.00, 14841000.00, 89, 'img/product-2.jpg'),
(40, 40, 8, 6, 'PROD-40-SKU', 25990000.00, 23391000.00, 90, 'img/product-2.jpg'),
(41, 41, 1, 2, 'PROD-41-SKU', 28990000.00, 26091000.00, 91, 'img/product-3.jpg'),
(42, 42, 2, 2, 'PROD-42-SKU', 24990000.00, 22491000.00, 92, 'img/product-3.jpg'),
(43, 43, 3, 2, 'PROD-43-SKU', 12990000.00, 11691000.00, 93, 'img/product-3.jpg'),
(44, 44, 4, 2, 'PROD-44-SKU', 15990000.00, 14391000.00, 94, 'img/product-3.jpg'),
(45, 45, 5, 2, 'PROD-45-SKU', 10990000.00, 9891000.00, 95, 'img/product-3.jpg'),
(46, 46, 6, 2, 'PROD-46-SKU', 21990000.00, 19791000.00, 96, 'img/product-3.jpg'),
(47, 47, 7, 2, 'PROD-47-SKU', 9990000.00, 8991000.00, 97, 'img/product-3.jpg'),
(48, 48, 8, 2, 'PROD-48-SKU', 27990000.00, 25191000.00, 98, 'img/product-3.jpg'),
(49, 49, 1, 2, 'PROD-49-SKU', 11990000.00, 10791000.00, 99, 'img/product-3.jpg'),
(50, 50, 2, 2, 'PROD-50-SKU', 4990000.00, 4491000.00, 50, 'img/product-3.jpg'),
(51, 51, 3, 2, 'PROD-51-SKU', 16990000.00, 15291000.00, 51, 'img/product-3.jpg'),
(52, 52, 4, 2, 'PROD-52-SKU', 9990000.00, 8991000.00, 52, 'img/product-3.jpg'),
(53, 53, 5, 2, 'PROD-53-SKU', 7990000.00, 7191000.00, 53, 'img/product-3.jpg'),
(54, 54, 6, 2, 'PROD-54-SKU', 4490000.00, 4041000.00, 54, 'img/product-3.jpg'),
(55, 55, 7, 2, 'PROD-55-SKU', 5990000.00, 5391000.00, 55, 'img/product-3.jpg'),
(56, 56, 8, 2, 'PROD-56-SKU', 6990000.00, 6291000.00, 56, 'img/product-3.jpg'),
(57, 57, 1, 2, 'PROD-57-SKU', 6490000.00, 5841000.00, 57, 'img/product-3.jpg'),
(58, 58, 2, 2, 'PROD-58-SKU', 13990000.00, 12591000.00, 58, 'img/product-3.jpg'),
(59, 59, 3, 2, 'PROD-59-SKU', 7490000.00, 6741000.00, 59, 'img/product-3.jpg'),
(60, 60, 4, 2, 'PROD-60-SKU', 2990000.00, 2691000.00, 60, 'img/product-3.jpg'),
(61, 61, 5, 8, 'PROD-61-SKU', 6990000.00, 6291000.00, 61, 'img/product-4.jpg'),
(62, 62, 6, 8, 'PROD-62-SKU', 5790000.00, 5211000.00, 62, 'img/product-4.jpg'),
(63, 63, 7, 8, 'PROD-63-SKU', 8990000.00, 8091000.00, 63, 'img/product-4.jpg'),
(64, 64, 8, 8, 'PROD-64-SKU', 7990000.00, 7191000.00, 64, 'img/product-4.jpg'),
(65, 65, 1, 8, 'PROD-65-SKU', 5990000.00, 5391000.00, 65, 'img/product-4.jpg'),
(66, 66, 2, 8, 'PROD-66-SKU', 3990000.00, 3591000.00, 66, 'img/product-4.jpg'),
(67, 67, 3, 8, 'PROD-67-SKU', 2490000.00, 2241000.00, 67, 'img/product-4.jpg'),
(68, 68, 4, 8, 'PROD-68-SKU', 1490000.00, 1341000.00, 68, 'img/product-4.jpg'),
(69, 69, 5, 8, 'PROD-69-SKU', 9990000.00, 8991000.00, 69, 'img/product-4.jpg'),
(70, 70, 6, 8, 'PROD-70-SKU', 4990000.00, 4491000.00, 70, 'img/product-4.jpg'),
(71, 71, 7, 8, 'PROD-71-SKU', 5490000.00, 4941000.00, 71, 'img/product-4.jpg'),
(72, 72, 8, 8, 'PROD-72-SKU', 3990000.00, 3591000.00, 72, 'img/product-4.jpg'),
(73, 73, 1, 8, 'PROD-73-SKU', 4990000.00, 4491000.00, 73, 'img/product-4.jpg'),
(74, 74, 2, 8, 'PROD-74-SKU', 3990000.00, 3591000.00, 74, 'img/product-4.jpg'),
(75, 75, 3, 8, 'PROD-75-SKU', 2990000.00, 2691000.00, 75, 'img/product-4.jpg'),
(76, 76, 4, 8, 'PROD-76-SKU', 2990000.00, 2691000.00, 76, 'img/product-4.jpg'),
(77, 77, 5, 8, 'PROD-77-SKU', 2790000.00, 2511000.00, 77, 'img/product-4.jpg'),
(78, 78, 6, 8, 'PROD-78-SKU', 1290000.00, 1161000.00, 78, 'img/product-4.jpg'),
(79, 79, 7, 8, 'PROD-79-SKU', 7490000.00, 6741000.00, 79, 'img/product-4.jpg'),
(80, 80, 8, 8, 'PROD-80-SKU', 3990000.00, 3591000.00, 80, 'img/product-4.jpg'),
(81, 81, 1, 8, 'PROD-81-SKU', 2990000.00, 2691000.00, 81, 'img/product-5.jpg'),
(82, 82, 2, 8, 'PROD-82-SKU', 1790000.00, 1611000.00, 82, 'img/product-5.jpg'),
(83, 83, 3, 8, 'PROD-83-SKU', 990000.00, 891000.00, 83, 'img/product-5.jpg'),
(84, 84, 4, 8, 'PROD-84-SKU', 1190000.00, 1071000.00, 84, 'img/product-5.jpg'),
(85, 85, 5, 8, 'PROD-85-SKU', 3490000.00, 3141000.00, 85, 'img/product-5.jpg'),
(86, 86, 6, 8, 'PROD-86-SKU', 990000.00, 891000.00, 86, 'img/product-5.jpg'),
(87, 87, 7, 8, 'PROD-87-SKU', 2590000.00, 2331000.00, 87, 'img/product-5.jpg'),
(88, 88, 8, 8, 'PROD-88-SKU', 890000.00, 801000.00, 88, 'img/product-5.jpg'),
(89, 89, 1, 8, 'PROD-89-SKU', 1990000.00, 1791000.00, 89, 'img/product-5.jpg'),
(90, 90, 2, 8, 'PROD-90-SKU', 590000.00, 531000.00, 90, 'img/product-5.jpg'),
(91, 91, 3, 8, 'PROD-91-SKU', 690000.00, 621000.00, 91, 'img/product-5.jpg'),
(92, 92, 4, 8, 'PROD-92-SKU', 890000.00, 801000.00, 92, 'img/product-5.jpg'),
(93, 93, 5, 8, 'PROD-93-SKU', 590000.00, 531000.00, 93, 'img/product-5.jpg'),
(94, 94, 6, 8, 'PROD-94-SKU', 490000.00, 441000.00, 94, 'img/product-5.jpg'),
(95, 95, 7, 8, 'PROD-95-SKU', 690000.00, 621000.00, 95, 'img/product-5.jpg'),
(96, 96, 8, 8, 'PROD-96-SKU', 490000.00, 441000.00, 96, 'img/product-5.jpg'),
(97, 97, 1, 8, 'PROD-97-SKU', 2890000.00, 2601000.00, 97, 'img/product-5.jpg'),
(98, 98, 2, 8, 'PROD-98-SKU', 2690000.00, 2421000.00, 98, 'img/product-5.jpg'),
(99, 99, 3, 8, 'PROD-99-SKU', 1590000.00, 1431000.00, 99, 'img/product-5.jpg'),
(100, 100, 4, 8, 'PROD-100-SKU', 450000.00, 405000.00, 50, 'img/product-5.jpg'),
(101, 101, 5, 8, 'PROD-101-SKU', 1890000.00, 1701000.00, 51, 'img/product-6.jpg'),
(102, 102, 6, 8, 'PROD-102-SKU', 2790000.00, 2511000.00, 52, 'img/product-6.jpg'),
(103, 103, 7, 8, 'PROD-103-SKU', 4990000.00, 4491000.00, 53, 'img/product-6.jpg'),
(104, 104, 8, 8, 'PROD-104-SKU', 4790000.00, 4311000.00, 54, 'img/product-6.jpg'),
(105, 105, 1, 8, 'PROD-105-SKU', 3290000.00, 2961000.00, 55, 'img/product-6.jpg'),
(106, 106, 2, 8, 'PROD-106-SKU', 2990000.00, 2691000.00, 56, 'img/product-6.jpg'),
(107, 107, 3, 8, 'PROD-107-SKU', 2190000.00, 1971000.00, 57, 'img/product-6.jpg'),
(108, 108, 4, 8, 'PROD-108-SKU', 4290000.00, 3861000.00, 58, 'img/product-6.jpg'),
(109, 109, 5, 8, 'PROD-109-SKU', 5490000.00, 4941000.00, 59, 'img/product-6.jpg'),
(110, 110, 6, 8, 'PROD-110-SKU', 5990000.00, 5391000.00, 60, 'img/product-6.jpg'),
(111, 111, 7, 8, 'PROD-111-SKU', 3490000.00, 3141000.00, 61, 'img/product-6.jpg'),
(112, 112, 8, 8, 'PROD-112-SKU', 890000.00, 801000.00, 62, 'img/product-6.jpg'),
(113, 113, 1, 8, 'PROD-113-SKU', 2890000.00, 2601000.00, 63, 'img/product-6.jpg'),
(114, 114, 2, 8, 'PROD-114-SKU', 3590000.00, 3231000.00, 64, 'img/product-6.jpg'),
(115, 115, 3, 8, 'PROD-115-SKU', 1490000.00, 1341000.00, 65, 'img/product-6.jpg'),
(116, 116, 4, 8, 'PROD-116-SKU', 2990000.00, 2691000.00, 66, 'img/product-6.jpg'),
(117, 117, 5, 8, 'PROD-117-SKU', 2590000.00, 2331000.00, 67, 'img/product-6.jpg'),
(118, 118, 6, 8, 'PROD-118-SKU', 1890000.00, 1701000.00, 68, 'img/product-6.jpg'),
(119, 119, 7, 8, 'PROD-119-SKU', 5890000.00, 5301000.00, 69, 'img/product-6.jpg'),
(120, 120, 8, 8, 'PROD-120-SKU', 1490000.00, 1341000.00, 70, 'img/product-6.jpg');

--
-- Dumping data for table `employees`
--
INSERT INTO `employees` (`id`, `full_name`, `username`, `password_hash`, `role`, `created_at`) VALUES
(1, 'Lê Thành Tài', 'lethanhtai', '$2y$10$Ymi8U3r3nfHvG2p8Q0cXdezy/8IPhmiPMnYAIKfoPMQgNd6cfKHWK', 'STAFF', '2026-07-01 08:00:00');

-- --------------------------------------------------------
-- Table structure for table `orders`
-- --------------------------------------------------------
CREATE TABLE `orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `address` varchar(255) NOT NULL,
  `total_price` decimal(38,2) NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'PENDING',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
-- Table structure for table `order_items`
-- --------------------------------------------------------
CREATE TABLE `order_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `variant_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(12,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `total` decimal(12,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `variant_id` (`variant_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

COMMIT;
