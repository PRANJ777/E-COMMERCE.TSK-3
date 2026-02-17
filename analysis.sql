-- A1: SELECT + ORDER BY
SELECT * FROM customers
ORDER BY name;

-- A2: SELECT + WHERE
SELECT * FROM customers
WHERE country = 'India';

-- A3: GROUP BY + SUM
SELECT c.name,
SUM(p.price * COALESCE(o.quantity,0)) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.name
ORDER BY total_spent DESC;

-- B) JOINS (INNER, LEFT, RIGHT)

-- INNER JOIN
SELECT c.name, p.product_name, o.quantity
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products p ON o.product_id = p.product_id;

-- LEFT JOIN
SELECT c.name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- RIGHT JOIN
SELECT p.product_name, o.order_id
FROM orders o
RIGHT JOIN products p ON o.product_id = p.product_id;

-- C) Subquery

-- High-value customers:

SELECT name
FROM customers
WHERE customer_id IN (
    SELECT o.customer_id
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    GROUP BY o.customer_id
    HAVING SUM(p.price * COALESCE(o.quantity,0)) > 500
);

-- D) Aggregate Functions (SUM + AVG)
-- SUM
SELECT SUM(p.price * COALESCE(o.quantity,0)) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id;

-- AVG (Average Revenue Per User)
SELECT
SUM(p.price * COALESCE(o.quantity,0)) /
COUNT(DISTINCT o.customer_id) AS arpu
FROM orders o
JOIN products p ON o.product_id = p.product_id;

-- E) Create View
CREATE VIEW revenue_summary AS
SELECT c.name,
SUM(p.price * COALESCE(o.quantity,0)) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.name;

SELECT * FROM revenue_summary;

-- F) Optimize Query Using Index
CREATE INDEX idx_customer ON orders(customer_id);

SELECT indexname FROM pg_indexes WHERE tablename = 'orders';