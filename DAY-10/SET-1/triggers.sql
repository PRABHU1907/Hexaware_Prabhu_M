-- DAY 10 - SET 1: RETAIL PRICE CHANGE AUDIT
-- Run this file first. It creates the database, tables, sample data and triggers.

CREATE DATABASE IF NOT EXISTS day10_retail;
USE day10_retail;

DROP TRIGGER IF EXISTS trg_product_price_before_update;
DROP TRIGGER IF EXISTS trg_product_price_after_update;
DROP TABLE IF EXISTS price_audit;
DROP TABLE IF EXISTS product_price;

CREATE TABLE product_price (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    cost DECIMAL(10,2) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    CHECK (cost >= 0),
    CHECK (price >= 0)
) ENGINE=InnoDB;

CREATE TABLE price_audit (
    audit_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    old_price DECIMAL(10,2) NOT NULL,
    new_price DECIMAL(10,2) NOT NULL,
    changed_by VARCHAR(288) NOT NULL,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO product_price VALUES
(1, 'Keyboard', 500.00, 750.00),
(2, 'Mouse', 200.00, 350.00),
(3, 'Monitor', 5000.00, 6500.00);

DELIMITER $$

CREATE TRIGGER trg_product_price_before_update
BEFORE UPDATE ON product_price
FOR EACH ROW
BEGIN
    IF NEW.price < NEW.cost THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Price cannot be lower than product cost';
    END IF;
END$$

CREATE TRIGGER trg_product_price_after_update
AFTER UPDATE ON product_price
FOR EACH ROW
BEGIN
    IF NOT (OLD.price <=> NEW.price) THEN
        INSERT INTO price_audit
            (product_id, old_price, new_price, changed_by, changed_at)
        VALUES
            (OLD.product_id, OLD.price, NEW.price, CURRENT_USER(), CURRENT_TIMESTAMP);
    END IF;
END$$

DELIMITER ;

-- Verify the sample data and trigger definitions.
SELECT * FROM product_price;
SHOW TRIGGERS;
