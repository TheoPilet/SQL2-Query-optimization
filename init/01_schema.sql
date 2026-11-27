-- Schéma de départ (état du scénario 1) :
-- clé primaire sur id, mais AUCUN index sur orders.customer_id.
--
-- Volontairement pas de FOREIGN KEY sur orders.customer_id :
-- InnoDB créerait automatiquement un index sur cette colonne,
-- ce qui fausserait le scénario 1.

USE bench;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
    first_name  VARCHAR(50)  NOT NULL,
    last_name   VARCHAR(50)  NOT NULL,
    email       VARCHAR(100) NOT NULL,
    created_at  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uq_email (email)
) ENGINE=InnoDB;

CREATE TABLE orders (
    id            INT UNSIGNED  NOT NULL AUTO_INCREMENT,
    customer_id   INT UNSIGNED  NOT NULL,
    order_date    DATETIME      NOT NULL,
    total_amount  DECIMAL(10,2) NOT NULL,
    status        VARCHAR(20)   NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB;
