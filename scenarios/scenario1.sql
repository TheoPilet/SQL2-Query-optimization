-- Scénario 1 : jointure SANS index sur orders.customer_id (test de contrôle)
-- Attendu : EXPLAIN -> orders : type = ALL, key = NULL
--           ANALYZE -> r_rows proche de 2 000 000, r_total_time_ms = référence

USE bench;

-- Garantit l'état de départ, même si le scénario 2 a déjà été joué
ALTER TABLE orders DROP INDEX IF EXISTS idx_customer_id;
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
