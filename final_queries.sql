
SELECT p.id, p.name, p.price, c.name AS category_name
FROM products p
LEFT JOIN categories c ON p.category_id = c.id;

SELECT p.id, p.name, i.quantity
FROM products p
LEFT JOIN inventory i ON i.product_id = p.id;

SELECT o.id, o.order_number, o.total, o.status
FROM orders o
WHERE o.user_id = 1;

SELECT oi.order_id, oi.product_name, oi.quantity, oi.unit_price
FROM order_items oi
WHERE oi.order_id = 1;

SELECT u.id, u.first_name, u.last_name, COUNT(o.id) AS total_orders
FROM users u
LEFT JOIN orders o ON o.user_id = u.id
GROUP BY u.id, u.first_name, u.last_name;

SELECT id, name, price
FROM products
WHERE price BETWEEN 100 AND 1000;

SELECT id, name, price
FROM products
WHERE name LIKE '%phone%' OR description LIKE '%phone%';

SELECT id, name, price
FROM products
ORDER BY price DESC
LIMIT 5;

SELECT u.id, u.first_name, u.last_name
FROM users u
LEFT JOIN orders o ON o.user_id = u.id
WHERE o.id IS NULL;

SELECT SUM(total) AS total_revenue
FROM orders;

SELECT c.name AS category, COUNT(p.id) AS product_count
FROM categories c
LEFT JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name;

SELECT c.id AS cart_id, p.name, ci.quantity, ci.unit_price
FROM carts c
JOIN cart_items ci ON ci.cart_id = c.id
JOIN products p ON p.id = ci.product_id
WHERE c.user_id = 1;

SELECT p.id, p.name, i.quantity
FROM products p
JOIN inventory i ON i.product_id = p.id
WHERE i.quantity <= 5;

SELECT p.id, p.name, SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p ON p.id = oi.product_id
GROUP BY p.id, p.name
ORDER BY units_sold DESC;

SELECT id, code, discount_type, discount_value
FROM coupons
WHERE expires_at IS NULL OR expires_at > NOW();

-- 16. Orders with total greater than 500
SELECT id, order_number, total
FROM orders
WHERE total > 500;

SELECT p.id, p.name, AVG(r.rating) AS avg_rating
FROM products p
LEFT JOIN reviews r ON r.product_id = p.id
GROUP BY p.id, p.name;

SELECT s.id AS shipment_id, o.order_number, s.carrier, s.tracking_number, s.status
FROM shipments s
JOIN orders o ON o.id = s.order_id;

SELECT u.first_name, u.last_name, o.order_number, oi.product_name, oi.quantity
FROM users u
JOIN orders o ON o.user_id = u.id
JOIN order_items oi ON oi.order_id = o.id
ORDER BY u.id;

SELECT u.id, u.first_name, u.last_name, SUM(o.total) AS total_spent
FROM users u
JOIN orders o ON o.user_id = u.id
GROUP BY u.id, u.first_name, u.last_name
ORDER BY total_spent DESC;
