-- Scénario 2 : jointure AVEC index sur orders.customer_id (test optimisé)
-- Attendu : EXPLAIN -> orders : type = ref, key = idx_customer_id
--           ANALYZE -> r_rows = 20 (commandes du client), r_total_time_ms << scénario 1

USE bench;

CREATE INDEX IF NOT EXISTS idx_customer_id ON orders (customer_id);
ANALYZE TABLE orders;

SHOW INDEX FROM orders;

EXPLAIN
SELECT c.id, c.first_name, c.last_name, o.id AS order_id, o.order_date, o.total_amount
FROM customers c
JOIN orders o ON o.customer_id = c.id
WHERE c.id = 42;

ANALYZE FORMAT=JSON
SELECT c.id, c.first_name, c.last_name, o.id AS order_id, o.order_date, o.total_amount
FROM customers c
JOIN orders o ON o.customer_id = c.id
WHERE c.id = 42;
