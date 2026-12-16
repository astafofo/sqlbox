-- Run schema.sql first. Each query is independent.

-- Join orders to customers and list their line items.
SELECT o.order_id, c.name AS customer, p.name AS product,
       oi.quantity, p.price, oi.quantity * p.price AS line_total
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN products AS p ON p.product_id = oi.product_id
ORDER BY o.order_id, p.name;

-- Aggregate revenue by customer, counting only non-pending orders.
SELECT c.name, ROUND(SUM(oi.quantity * p.price), 2) AS total
FROM customers AS c
JOIN orders AS o ON o.customer_id = c.customer_id
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN products AS p ON p.product_id = oi.product_id
WHERE o.status != 'pending'
GROUP BY c.customer_id, c.name
ORDER BY total DESC;

-- Find products priced above the overall average.
SELECT name, price FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- Transaction example: insert a draft order, then roll back the example.
BEGIN TRANSACTION;
INSERT INTO orders (order_id, customer_id, ordered_at, status)
VALUES (104, 3, '2025-02-12', 'pending');
INSERT INTO order_items (order_id, product_id, quantity) VALUES (104, 1, 1);
ROLLBACK;
