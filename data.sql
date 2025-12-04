
-- Users
INSERT INTO users (first_name, last_name, email, password_hash, phone) VALUES
('Aman', 'Shah', 'aman.shah@example.com', 'hash1', '9876543210'),
('Priya', 'Verma', 'priya.verma@example.com', 'hash2', '9876501234'),
('Rahul', 'Patel', 'rahul.patel@example.com', 'hash3', '9876512345'),
('Sneha', 'Kumar', 'sneha.kumar@example.com', 'hash4', '9876523456'),
('Rita', 'Singh', 'rita.singh@example.com', 'hash5', '9876534567');

-- Addresses
INSERT INTO addresses (user_id, label, line1, city, state, postal_code, country, is_shipping, is_billing) VALUES
(1, 'Home', '12 MG Road', 'Pune', 'Maharashtra', '411001', 'India', TRUE, TRUE),
(2, 'Home', '45 Park Avenue', 'Mumbai', 'Maharashtra', '400001', 'India', TRUE, TRUE),
(3, 'Office', '7 Sector 17', 'Ahmedabad', 'Gujarat', '380015', 'India', TRUE, FALSE),
(4, 'Home', '23 Lotus Street', 'Bengaluru', 'Karnataka', '560001', 'India', TRUE, TRUE);

-- Categories
INSERT INTO categories (name, slug, parent_id) VALUES
('Electronics', 'electronics', NULL),
('Smartphones', 'smartphones', 1),
('Laptops', 'laptops', 1),
('Home & Kitchen', 'home-kitchen', NULL),
('Fashion', 'fashion', NULL),
('Men Clothing', 'men-clothing', 5);

-- Products
INSERT INTO products (sku, name, description, category_id, price) VALUES
('SKU-IPH12', 'iPhone 12', 'Apple iPhone 12 - 64GB', 2, 699.00),
('SKU-GALS21', 'Samsung Galaxy S21', 'Samsung Galaxy S21 - 128GB', 2, 599.00),
('SKU-DELLX15', 'Dell XPS 15', 'Dell XPS 15 - 16GB RAM', 3, 1399.00),
('SKU-CFMKR1', 'Non-stick Fry Pan', '22cm non-stick fry pan', 4, 29.99),
('SKU-TSHIRT-BLK', 'Plain Black T-Shirt', '100% cotton black t-shirt', 6, 9.99);

-- Product Images
INSERT INTO product_images (product_id, url, alt_text, display_order) VALUES
(1, 'https://example.com/images/iphone12-1.jpg', 'iPhone 12 front', 0),
(1, 'https://example.com/images/iphone12-2.jpg', 'iPhone 12 back', 1),
(2, 'https://example.com/images/galaxy-s21.jpg', 'Galaxy S21', 0),
(3, 'https://example.com/images/dell-xps15.jpg', 'Dell XPS 15', 0),
(5, 'https://example.com/images/tshirt-black.jpg', 'Black T-Shirt', 0);

-- Product Variants
INSERT INTO product_variants (product_id, sku, variant_name, additional_price) VALUES
(1, 'SKU-IPH12-BLK-64', 'Black / 64GB', 0),
(1, 'SKU-IPH12-WHT-128', 'White / 128GB', 50),
(2, 'SKU-GS21-BLK-128', 'Black / 128GB', 0),
(5, 'SKU-TS-BLK-S', 'Black / S', 0),
(5, 'SKU-TS-BLK-M', 'Black / M', 0),
(5, 'SKU-TS-BLK-L', 'Black / L', 0);

-- Inventory
INSERT INTO inventory (product_id, variant_id, quantity, reserved) VALUES
(1, 1, 15, 0),
(1, 2, 8, 0),
(2, 3, 12, 1),
(3, NULL, 5, 0),
(5, 4, 25, 2),
(5, 5, 20, 0),
(5, 6, 10, 0);

-- Carts and Cart Items
INSERT INTO carts (user_id, is_active) VALUES
(1, TRUE),
(2, TRUE);

INSERT INTO cart_items (cart_id, product_id, variant_id, quantity, unit_price) VALUES
(1, 1, 1, 1, 699.00),
(1, 5, 4, 2, 9.99),
(2, 2, 3, 1, 599.00);

-- Coupons
INSERT INTO coupons (code, description, discount_type, discount_value, max_uses) VALUES
('WELCOME10', '10% off for new customers', 'percentage', 10, 1000),
('FLAT50', 'Flat 50 off', 'fixed', 50, 100);

-- Orders and Order Items
INSERT INTO orders (user_id, order_number, status, shipping_address_id, billing_address_id, subtotal, shipping_cost, tax, discount, total) VALUES
(1, 'ORD-1001', 'paid', 1, 1, 718.98, 5.00, 18.00, 0, 741.98),
(3, 'ORD-1002', 'processing', 3, 3, 599.00, 5.00, 12.00, 0, 616.00);

INSERT INTO order_items (order_id, product_id, variant_id, product_name, sku, quantity, unit_price, total_price) VALUES
(1, 1, 1, 'iPhone 12 (Black / 64GB)', 'SKU-IPH12-BLK-64', 1, 699.00, 699.00),
(1, 5, 4, 'Plain Black T-Shirt (S)', 'SKU-TS-BLK-S', 2, 9.99, 19.98),
(2, 2, 3, 'Samsung Galaxy S21', 'SKU-GS21-BLK-128', 1, 599.00, 599.00);

-- Payments
INSERT INTO payments (order_id, payment_method, amount, currency, paid_at, status, transaction_id) VALUES
(1, 'card', 741.98, 'USD', NOW(), 'completed', 'txn_abc_1001'),
(2, 'cod', 616.00, 'USD', NULL, 'pending', NULL);

-- Shipments
INSERT INTO shipments (order_id, carrier, tracking_number, shipped_at, status) VALUES
(1, 'DHL', 'DHL123456', NOW(), 'shipped');

-- Reviews
INSERT INTO reviews (product_id, user_id, rating, title, body) VALUES
(1, 1, 5, 'Excellent phone', 'Loving the performance and camera.'),
(5, 2, 4, 'Good tee', 'Comfortable and fits well.');

-- Order Status History
INSERT INTO order_status_history (order_id, from_status, to_status, note) VALUES
(1, 'pending', 'paid', 'Payment confirmed'),
(1, 'paid', 'processing', 'Started processing order'),
(1, 'processing', 'shipped', 'Dispatched from warehouse');

