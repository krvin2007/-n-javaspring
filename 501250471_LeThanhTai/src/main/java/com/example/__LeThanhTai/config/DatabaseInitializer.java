package com.example.__LeThanhTai.config;

import org.springframework.boot.CommandLineRunner;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Component
@RequiredArgsConstructor
@Slf4j
public class DatabaseInitializer implements CommandLineRunner {

    private final JdbcTemplate jdbcTemplate;

    @Override
    public void run(String... args) throws Exception {
        log.info("Starting database update for sub-category search integration...");

        // Step 0: Create tables IF NOT EXISTS
        try {
            jdbcTemplate.execute("CREATE TABLE IF NOT EXISTS `orders` (\n" +
                                 "  `id` int(11) NOT NULL AUTO_INCREMENT,\n" +
                                 "  `customer_id` int(11) NOT NULL,\n" +
                                 "  `full_name` varchar(255) NOT NULL,\n" +
                                 "  `phone` varchar(50) NOT NULL,\n" +
                                 "  `address` varchar(255) NOT NULL,\n" +
                                 "  `total_price` decimal(38,2) NOT NULL,\n" +
                                 "  `status` varchar(50) NOT NULL DEFAULT 'PENDING',\n" +
                                 "  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),\n" +
                                 "  PRIMARY KEY (`id`),\n" +
                                 "  KEY `customer_id` (`customer_id`),\n" +
                                 "  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`)\n" +
                                 ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;");
            log.info("Table 'orders' checked/created.");
        } catch (Exception e) {
            log.error("Failed to check/create 'orders' table: ", e);
        }

        try {
            jdbcTemplate.execute("CREATE TABLE IF NOT EXISTS `order_items` (\n" +
                                 "  `id` int(11) NOT NULL AUTO_INCREMENT,\n" +
                                 "  `order_id` int(11) NOT NULL,\n" +
                                 "  `variant_id` int(11) NOT NULL,\n" +
                                 "  `name` varchar(255) NOT NULL,\n" +
                                 "  `price` decimal(12,2) NOT NULL,\n" +
                                 "  `quantity` int(11) NOT NULL,\n" +
                                 "  `total` decimal(12,2) NOT NULL,\n" +
                                 "  `image` varchar(255) DEFAULT NULL,\n" +
                                 "  PRIMARY KEY (`id`),\n" +
                                 "  KEY `order_id` (`order_id`),\n" +
                                 "  KEY `variant_id` (`variant_id`),\n" +
                                 "  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),\n" +
                                 "  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`variant_id`) REFERENCES `product_variants` (`id`)\n" +
                                 ") ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;");
            log.info("Table 'order_items' checked/created.");
        } catch (Exception e) {
            log.error("Failed to check/create 'order_items' table: ", e);
        }

        // Step 1: Update Gaming Gear - Keyboards (Bàn phím)
        try {
            jdbcTemplate.update("UPDATE products SET name = 'Bàn phím cơ Corsair K100 RGB' WHERE id = 103");
            jdbcTemplate.update("UPDATE products SET name = 'Bàn phím cơ SteelSeries Apex Pro' WHERE id = 104");
            jdbcTemplate.update("UPDATE products SET name = 'Bàn phím cơ Keychron Q1 Pro' WHERE id = 108");
            jdbcTemplate.update("UPDATE products SET name = 'Bàn phím cơ Razer BlackWidow V4 Pro' WHERE id = 109");
            jdbcTemplate.update("UPDATE products SET name = 'Bàn phím cơ Corsair K70 RGB TKL' WHERE id = 113");
            jdbcTemplate.update("UPDATE products SET name = 'Bàn phím cơ SteelSeries Apex 7' WHERE id = 114");
            jdbcTemplate.update("UPDATE products SET name = 'Bàn phím cơ Asus ROG Strix Scope' WHERE id = 116");
            jdbcTemplate.update("UPDATE products SET name = 'Bàn phím cơ Glorious GMMK 2' WHERE id = 117");
            jdbcTemplate.update("UPDATE products SET name = 'Bàn phím cơ Keychron V1' WHERE id = 118");
            jdbcTemplate.update("UPDATE products SET name = 'Bàn phím cơ Razer Huntsman V3 Pro' WHERE id = 119");
            
            jdbcTemplate.update("UPDATE product_images SET image_url = 'img/product-keyboard.png' WHERE product_id IN (103, 104, 108, 109, 113, 114, 116, 117, 118, 119)");
            jdbcTemplate.update("UPDATE product_variants SET image = 'img/product-keyboard.png' WHERE product_id IN (103, 104, 108, 109, 113, 114, 116, 117, 118, 119)");
            log.info("Gaming keyboards updated.");
        } catch (Exception e) {
            log.error("Failed step 1: ", e);
        }

        // Step 2: Update Gaming Gear - Gamepads (Tay cầm)
        try {
            jdbcTemplate.update("UPDATE products SET name = 'Tay cầm chơi game DualSense PS5' WHERE id = 105");
            jdbcTemplate.update("UPDATE products SET name = 'Tay cầm chơi game Logitech F310' WHERE id = 110");
            jdbcTemplate.update("UPDATE products SET name = 'Tay cầm chơi game Xbox Wireless Controller' WHERE id = 115");
            jdbcTemplate.update("UPDATE products SET name = 'Tay cầm chơi game Razer Wolverine V2' WHERE id = 120");
            
            jdbcTemplate.update("UPDATE product_images SET image_url = 'img/product-gamepad.png' WHERE product_id IN (105, 110, 115, 120)");
            jdbcTemplate.update("UPDATE product_variants SET image = 'img/product-gamepad.png' WHERE product_id IN (105, 110, 115, 120)");
            log.info("Gaming gamepads updated.");
        } catch (Exception e) {
            log.error("Failed step 2: ", e);
        }

        // Step 3: Update Gaming Gear - Mousepads (Lót chuột)
        try {
            jdbcTemplate.update("UPDATE products SET name = 'Lót chuột gaming Glorious Stitch' WHERE id = 107");
            jdbcTemplate.update("UPDATE products SET name = 'Lót chuột gaming Logitech G240' WHERE id = 112");
            
            jdbcTemplate.update("UPDATE product_images SET image_url = 'img/product-mousepad.png' WHERE product_id IN (107, 112)");
            jdbcTemplate.update("UPDATE product_variants SET image = 'img/product-mousepad.png' WHERE product_id IN (107, 112)");
            log.info("Gaming mousepads updated.");
        } catch (Exception e) {
            log.error("Failed step 3: ", e);
        }

        // Step 3b: Update Gaming Gear - Mouse (Chuột gaming)
        try {
            jdbcTemplate.update("UPDATE products SET name = 'Chuột gaming Razer DeathAdder V3' WHERE id = 101");
            jdbcTemplate.update("UPDATE products SET name = 'Chuột gaming Logitech G502 X Plus' WHERE id = 102");
            jdbcTemplate.update("UPDATE products SET name = 'Chuột gaming SteelSeries Prime' WHERE id = 106");
            jdbcTemplate.update("UPDATE products SET name = 'Chuột gaming Asus ROG Gladius III' WHERE id = 111");
            
            jdbcTemplate.update("UPDATE product_images SET image_url = 'img/product-mouse.png' WHERE product_id IN (101, 102, 106, 111)");
            jdbcTemplate.update("UPDATE product_variants SET image = 'img/product-mouse.png' WHERE product_id IN (101, 102, 106, 111)");
            log.info("Gaming mice updated.");
        } catch (Exception e) {
            log.error("Failed step 3b: ", e);
        }

        // Step 4: Update Tai nghe
        try {
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe chụp tai Bluetooth Sony WH-1000XM5' WHERE id = 61");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe chụp tai Bluetooth Bose QuietComfort Ultra' WHERE id = 63");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe chụp tai Bluetooth Sennheiser Accentum' WHERE id = 64");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe chụp tai Bluetooth JBL Tour One M2' WHERE id = 65");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe chụp tai Bluetooth Marshall Major V' WHERE id = 66");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe chụp tai Bluetooth Edifier W820NB' WHERE id = 67");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe chụp tai Bluetooth Shure Aonic 50' WHERE id = 69");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe chụp tai Bluetooth Beats Studio Pro' WHERE id = 79");

            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe nhét tai Bluetooth AirPods Pro 2' WHERE id = 62");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe nhét tai Bluetooth Soundpeats Engine4' WHERE id = 68");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe nhét tai Bluetooth Sony WF-1000XM5' WHERE id = 71");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe nhét tai Bluetooth AirPods 3' WHERE id = 72");

            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe nhét tai có dây Sony MDR-EX15AP' WHERE id = 73");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe chụp tai có dây Sennheiser HD 206' WHERE id = 75");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe Gaming có dây Razer BlackShark V2 X' WHERE id = 76");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe Gaming Bluetooth Logitech G435' WHERE id = 77");

            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe thể thao Bluetooth Jabra Elite 10' WHERE id = 70");
            jdbcTemplate.update("UPDATE products SET name = 'Tai nghe thể thao Bluetooth Jabra Elite 8 Active' WHERE id = 80");

            jdbcTemplate.update("UPDATE product_images SET image_url = 'img/product-earbuds.png' WHERE product_id IN (62, 68, 71, 72)");
            jdbcTemplate.update("UPDATE product_variants SET image = 'img/product-earbuds.png' WHERE product_id IN (62, 68, 71, 72)");

            jdbcTemplate.update("UPDATE product_images SET image_url = 'img/product-headphones-wired.png' WHERE product_id IN (73, 75, 76)");
            jdbcTemplate.update("UPDATE product_variants SET image = 'img/product-headphones-wired.png' WHERE product_id IN (73, 75, 76)");
            log.info("Audio products updated.");
        } catch (Exception e) {
            log.error("Failed step 4: ", e);
        }

        // Step 5: Update Phone - Phổ thông
        try {
            jdbcTemplate.update("UPDATE products SET name = 'Điện thoại phổ thông Nokia 105 4G' WHERE id = 18");
            jdbcTemplate.update("UPDATE products SET name = 'Điện thoại phổ thông Nokia 110 4G' WHERE id = 20");
            
            jdbcTemplate.update("UPDATE product_images SET image_url = 'img/product-phone-basic.png' WHERE product_id IN (18, 20)");
            jdbcTemplate.update("UPDATE product_variants SET image = 'img/product-phone-basic.png', price = 750000.00, sale_price = 750000.00 WHERE product_id IN (18, 20)");
            log.info("Basic phones updated.");
        } catch (Exception e) {
            log.error("Failed step 5: ", e);
        }

        // Step 6: Insert Mock Customers
        String pwHash = "$2y$10$Ymi8U3r3nfHvG2p8Q0cXdezy/8IPhmiPMnYAIKfoPMQgNd6cfKHWK"; // BCrypt for test passwords
        try {
            Integer hungerCount = jdbcTemplate.queryForObject("SELECT COUNT(*) FROM customers WHERE email = 'hung@gmail.com'", Integer.class);
            if (hungerCount == 0) {
                jdbcTemplate.update("INSERT INTO customers (full_name, phone, email, password_hash, address) VALUES ('Nguyễn Văn Hùng', '0912345678', 'hung@gmail.com', ?, 'Quận 1, TP.HCM')", pwHash);
                jdbcTemplate.update("INSERT INTO customers (full_name, phone, email, password_hash, address) VALUES ('Trần Thị Mai', '0987654321', 'mai@gmail.com', ?, 'Quận 3, TP.HCM')", pwHash);
                jdbcTemplate.update("INSERT INTO customers (full_name, phone, email, password_hash, address) VALUES ('Lê Hoàng Nam', '0901234567', 'nam@gmail.com', ?, 'Bình Thạnh, TP.HCM')", pwHash);
                jdbcTemplate.update("INSERT INTO customers (full_name, phone, email, password_hash, address) VALUES ('Phạm Minh Tuấn', '0934567890', 'tuan@gmail.com', ?, 'Tân Bình, TP.HCM')", pwHash);
                jdbcTemplate.update("INSERT INTO customers (full_name, phone, email, password_hash, address) VALUES ('Đỗ Thanh Hải', '0978901234', 'hai@gmail.com', ?, 'Tân Phú, TP.HCM')", pwHash);
                log.info("Mock customers inserted successfully.");
            } else {
                log.info("Mock customers already exist.");
            }
        } catch (Exception e) {
            log.error("Failed step 6 (Insert Mock Customers): ", e);
        }

        // Step 7: Insert Mock Orders
        try {
            Integer mockOrderCount = jdbcTemplate.queryForObject("SELECT COUNT(*) FROM orders o JOIN customers c ON o.customer_id = c.id WHERE c.email = 'hung@gmail.com'", Integer.class);
            if (mockOrderCount == 0) {
                java.util.List<Integer> ids = jdbcTemplate.queryForList("SELECT id FROM customers WHERE email IN ('hung@gmail.com', 'mai@gmail.com', 'nam@gmail.com', 'tuan@gmail.com', 'hai@gmail.com') ORDER BY FIELD(email, 'hung@gmail.com', 'mai@gmail.com', 'nam@gmail.com', 'tuan@gmail.com', 'hai@gmail.com')", Integer.class);
                if (ids.size() >= 5) {
                    jdbcTemplate.update("INSERT INTO orders (customer_id, full_name, phone, address, total_price, status) VALUES (?, 'Nguyễn Văn Hùng', '0912345678', 'Quận 1, TP.HCM', 120500000.00, 'APPROVED')", ids.get(0));
                    jdbcTemplate.update("INSERT INTO orders (customer_id, full_name, phone, address, total_price, status) VALUES (?, 'Trần Thị Mai', '0987654321', 'Quận 3, TP.HCM', 85300000.00, 'APPROVED')", ids.get(1));
                    jdbcTemplate.update("INSERT INTO orders (customer_id, full_name, phone, address, total_price, status) VALUES (?, 'Lê Hoàng Nam', '0901234567', 'Bình Thạnh, TP.HCM', 62000000.00, 'APPROVED')", ids.get(2));
                    jdbcTemplate.update("INSERT INTO orders (customer_id, full_name, phone, address, total_price, status) VALUES (?, 'Phạm Minh Tuấn', '0934567890', 'Tân Bình, TP.HCM', 41200000.00, 'APPROVED')", ids.get(3));
                    jdbcTemplate.update("INSERT INTO orders (customer_id, full_name, phone, address, total_price, status) VALUES (?, 'Đỗ Thanh Hải', '0978901234', 'Tân Phú, TP.HCM', 15600000.00, 'APPROVED')", ids.get(4));
                    log.info("Mock orders inserted successfully.");
                }
            } else {
                log.info("Mock orders already exist.");
            }
        } catch (Exception e) {
            log.error("Failed step 7 (Insert Mock Orders): ", e);
        }

        // Step 8: Insert Mock Order Items
        try {
            Integer mockOrderItemCount = jdbcTemplate.queryForObject("SELECT COUNT(*) FROM order_items oi JOIN orders o ON oi.order_id = o.id JOIN customers c ON o.customer_id = c.id WHERE c.email = 'hung@gmail.com'", Integer.class);
            if (mockOrderItemCount == 0) {
                java.util.List<Integer> orderIds = jdbcTemplate.queryForList("SELECT o.id FROM orders o JOIN customers c ON o.customer_id = c.id WHERE c.email IN ('hung@gmail.com', 'mai@gmail.com', 'nam@gmail.com', 'tuan@gmail.com', 'hai@gmail.com') ORDER BY o.id", Integer.class);
                if (orderIds.size() >= 5) {
                    jdbcTemplate.update("INSERT INTO order_items (order_id, variant_id, name, price, quantity, total, image) VALUES (?, 21, 'MacBook Pro M3', 39990000.00, 2, 79980000.00, 'img/product-2.jpg')", orderIds.get(0));
                    jdbcTemplate.update("INSERT INTO order_items (order_id, variant_id, name, price, quantity, total, image) VALUES (?, 1, 'iPhone 15 Pro Max', 32990000.00, 1, 32990000.00, 'img/product-1.jpg')", orderIds.get(0));
                    jdbcTemplate.update("INSERT INTO order_items (order_id, variant_id, name, price, quantity, total, image) VALUES (?, 61, 'Tai nghe chụp tai Bluetooth Sony WH-1000XM5', 7530000.00, 1, 7530000.00, 'img/product-4.jpg')", orderIds.get(0));

                    jdbcTemplate.update("INSERT INTO order_items (order_id, variant_id, name, price, quantity, total, image) VALUES (?, 2, 'Samsung Galaxy S24 Ultra', 29990000.00, 2, 59980000.00, 'img/product-1.jpg')", orderIds.get(1));
                    jdbcTemplate.update("INSERT INTO order_items (order_id, variant_id, name, price, quantity, total, image) VALUES (?, 41, 'iPad Pro M4', 25320000.00, 1, 25320000.00, 'img/product-3.jpg')", orderIds.get(1));

                    jdbcTemplate.update("INSERT INTO order_items (order_id, variant_id, name, price, quantity, total, image) VALUES (?, 24, 'Laptop Asus ROG Zephyrus G14', 36990000.00, 1, 36990000.00, 'img/product-2.jpg')", orderIds.get(2));
                    jdbcTemplate.update("INSERT INTO order_items (order_id, variant_id, name, price, quantity, total, image) VALUES (?, 3, 'Xiaomi 14 Ultra', 25010000.00, 1, 25010000.00, 'img/product-1.jpg')", orderIds.get(2));

                    jdbcTemplate.update("INSERT INTO order_items (order_id, variant_id, name, price, quantity, total, image) VALUES (?, 5, 'Google Pixel 8 Pro', 19990000.00, 2, 39980000.00, 'img/product-1.jpg')", orderIds.get(3));
                    jdbcTemplate.update("INSERT INTO order_items (order_id, variant_id, name, price, quantity, total, image) VALUES (?, 91, 'Anker Nano Power Bank', 1220000.00, 1, 1220000.00, 'img/product-5.jpg')", orderIds.get(3));

                    jdbcTemplate.update("INSERT INTO order_items (order_id, variant_id, name, price, quantity, total, image) VALUES (?, 61, 'Tai nghe chụp tai Bluetooth Sony WH-1000XM5', 6990000.00, 2, 13980000.00, 'img/product-4.jpg')", orderIds.get(4));
                    jdbcTemplate.update("INSERT INTO order_items (order_id, variant_id, name, price, quantity, total, image) VALUES (?, 112, 'Lót chuột gaming Logitech G240', 810000.00, 2, 1620000.00, 'img/product-mousepad.png')", orderIds.get(4));
                    log.info("Mock order items inserted successfully.");
                }
            } else {
                log.info("Mock order items already exist.");
            }
        } catch (Exception e) {
            log.error("Failed step 8 (Insert Mock Order Items): ", e);
        }

        log.info("Database updates completed.");
    }
}
