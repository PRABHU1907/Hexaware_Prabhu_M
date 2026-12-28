-- DAY 10 - SET 1: TEST EVIDENCE
USE day10_retail;

-- TEST 1: Single-row valid update. Expected: price becomes 800 and one audit row is added.
UPDATE product_price SET price = 800.00 WHERE product_id = 1;
SELECT * FROM product_price WHERE product_id = 1;
SELECT * FROM price_audit ORDER BY audit_id;

-- TEST 2: Invalid update. Expected: error message:
-- "Price cannot be lower than product cost". The row remains unchanged.
-- Run this statement separately because it is intentionally expected to fail.
UPDATE product_price SET price = 100.00 WHERE product_id = 1;

-- TEST 3: Multi-row valid update. Expected: two rows updated and two audit rows added.
UPDATE product_price
SET price = price + 50.00
WHERE product_id IN (2, 3);
SELECT * FROM product_price;
SELECT * FROM price_audit ORDER BY audit_id;

-- TEST 4: Multi-row update containing an invalid price.
-- Expected with InnoDB: the UPDATE statement fails and all rows affected by
-- that statement are rolled back; no partial price changes or audit rows remain.
-- Run separately, then inspect product_price and price_audit.
UPDATE product_price
SET price = CASE
    WHEN product_id = 1 THEN 600.00
    WHEN product_id = 2 THEN 100.00
    ELSE price + 10.00
END
WHERE product_id IN (1, 2, 3);

-- List triggers in this schema using information_schema.
SELECT TRIGGER_NAME, EVENT_MANIPULATION, EVENT_OBJECT_TABLE,
       ACTION_TIMING, ACTION_STATEMENT
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'day10_retail';
