-- Données : 100 000 clients et 2 000 000 de commandes (20 commandes par client).
-- Génération déterministe avec le moteur SEQUENCE de MariaDB (seq_1_to_N),
-- pour que chaque exécution produise exactement les mêmes données.

USE bench;

INSERT INTO customers (id, first_name, last_name, email, created_at)
SELECT seq,
       CONCAT('Prenom', seq),
       CONCAT('Nom', seq),
       CONCAT('client', seq, '@example.com'),
       '2023-01-01' + INTERVAL (seq % 365) DAY
FROM seq_1_to_100000;

INSERT INTO orders (id, customer_id, order_date, total_amount, status)
SELECT seq,
       1 + (seq % 100000),
       '2024-01-01' + INTERVAL (seq % 730) DAY + INTERVAL (seq % 86400) SECOND,
       5 + (seq % 50000) / 100,
       ELT(1 + (seq % 4), 'pending', 'paid', 'shipped', 'delivered')
FROM seq_1_to_2000000;

ANALYZE TABLE customers, orders;
