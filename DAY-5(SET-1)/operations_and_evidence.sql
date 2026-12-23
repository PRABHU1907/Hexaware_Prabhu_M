USE retail_inventory;

-- Verify tables and sample row counts
SHOW TABLES;
SELECT 'supplier' AS table_name, COUNT(*) AS row_count FROM supplier
UNION ALL SELECT 'category', COUNT(*) FROM category
UNION ALL SELECT 'warehouse', COUNT(*) FROM warehouse
UNION ALL SELECT 'product', COUNT(*) FROM product
UNION ALL SELECT 'inventory', COUNT(*) FROM inventory;

-- Demonstrate supplier phone correction: SELECT before, UPDATE, SELECT after
SELECT supplier_id, supplier_name, supplier_phone
FROM supplier WHERE supplier_id = 1;
UPDATE supplier SET supplier_phone = '9111111111' WHERE supplier_id = 1;
SELECT supplier_id, supplier_name, supplier_phone
FROM supplier WHERE supplier_id = 1;

-- Demonstrate discontinued SKU removal: SELECT before, DELETE, SELECT after
SELECT * FROM product WHERE sku = 'SKU010';
-- Mark as discontinued, then remove its inventory row first because FK is RESTRICT.
UPDATE product SET discontinued = TRUE WHERE sku = 'SKU010';
DELETE FROM inventory WHERE sku = 'SKU010';
DELETE FROM product WHERE sku = 'SKU010';
SELECT * FROM product WHERE sku = 'SKU010';

-- Four deliberately failing statements: run ONE AT A TIME to capture each error.
-- 1) Duplicate primary key (SKU001 already exists):
-- INSERT INTO product (sku, product_name, category_id, supplier_id)
 -- VALUES ('SKU001','Duplicate Mouse',1,1);

-- 2) Missing parent supplier_id (9999 does not exist):
-- INSERT INTO product (sku, product_name, category_id, supplier_id)
-- VALUES ('SKU999','Unknown Supplier Product',1,9999);

-- 3) Negative quantity violates CHECK:
-- INSERT INTO inventory (sku, warehouse_id, quantity, reorder_level)
-- VALUES ('SKU001',2,-4,5);

-- 4) NULL in mandatory product_name violates NOT NULL:
-- INSERT INTO product (sku, product_name, category_id, supplier_id)
-- VALUES ('SKU_NULL',NULL,1,1);

-- Explore MySQL system databases (read-only exploration)
SHOW DATABASES;
SHOW TABLES FROM information_schema;
SHOW TABLES FROM mysql;
SHOW TABLES FROM performance_schema;
SHOW TABLES FROM sys;

-- List this schema's tables, engine and approximate row count.
SELECT TABLE_NAME, ENGINE, TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_inventory'
  AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

-- Useful structure checks
DESCRIBE product;
DESCRIBE inventory;

SHOW DATABASES;
USE retail_inventory;

SELECT TABLE_NAME, TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_inventory';