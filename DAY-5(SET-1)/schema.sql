-- SET 1: Retail Inventory Management
CREATE DATABASE IF NOT EXISTS retail_inventory
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE retail_inventory;

CREATE TABLE supplier (
    supplier_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    supplier_phone VARCHAR(20) NOT NULL,
    CONSTRAINT uq_supplier_phone UNIQUE (supplier_phone)
) ENGINE=InnoDB;

CREATE TABLE category (
    category_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(80) NOT NULL,
    CONSTRAINT uq_category_name UNIQUE (category_name)
) ENGINE=InnoDB;

CREATE TABLE warehouse (
    warehouse_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    warehouse_name VARCHAR(100) NOT NULL,
    CONSTRAINT uq_warehouse_name UNIQUE (warehouse_name)
) ENGINE=InnoDB;

CREATE TABLE product (
    sku VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(120) NOT NULL,
    category_id INT UNSIGNED NOT NULL,
    supplier_id INT UNSIGNED NOT NULL,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id)
      REFERENCES category(category_id)
      ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_product_supplier FOREIGN KEY (supplier_id)
      REFERENCES supplier(supplier_id)
      ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE inventory (
    sku VARCHAR(20) NOT NULL,
    warehouse_id INT UNSIGNED NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 5,
    PRIMARY KEY (sku, warehouse_id),
    CONSTRAINT chk_inventory_quantity CHECK (quantity >= 0),
    CONSTRAINT chk_inventory_reorder CHECK (reorder_level >= 0),
    CONSTRAINT fk_inventory_product FOREIGN KEY (sku)
      REFERENCES product(sku)
      ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_inventory_warehouse FOREIGN KEY (warehouse_id)
      REFERENCES warehouse(warehouse_id)
      ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;
