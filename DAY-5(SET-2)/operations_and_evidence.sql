USE bank_branch_accounts;

SHOW TABLES;
SELECT 'customer' AS table_name, COUNT(*) AS row_count FROM customer
UNION ALL SELECT 'branch', COUNT(*) FROM branch
UNION ALL SELECT 'relationship_manager', COUNT(*) FROM relationship_manager
UNION ALL SELECT 'account', COUNT(*) FROM account;

-- Candidate key checks
SHOW INDEX FROM account;
-- account_id is the primary key; account_number is a unique alternate candidate key.
-- The composite UNIQUE key enforces the stated business assumption.

-- INSERT, UPDATE and DELETE examples
INSERT INTO customer (customer_name,address)
VALUES ('Kavya R','10 River Road, Chennai');
UPDATE customer SET address = '11 River Road, Chennai'
WHERE customer_id = 11;
SELECT * FROM customer WHERE customer_id = 11;
DELETE FROM customer WHERE customer_id = 11;
SELECT * FROM customer WHERE customer_id = 11;

-- Previous completed calendar quarter relative to 23-Dec-2026: Q3 2026.
-- Replace the dates if your instructor defines "last quarter" differently.
SELECT a.account_number, c.customer_name, a.account_type, a.balance, a.opened_date
FROM account a
JOIN customer c ON c.customer_id = a.customer_id
WHERE a.opened_date BETWEEN '2026-07-01' AND '2026-09-30'
  AND a.balance > 20000.00
  AND a.account_type IN ('SAVINGS','CURRENT','SALARY')
  AND (c.customer_name LIKE 'A%' OR c.customer_name LIKE 'F%')
ORDER BY a.opened_date;

-- Demonstrate AND, OR, IN, BETWEEN and LIKE individually
SELECT * FROM account WHERE balance > 20000 AND account_type = 'SAVINGS';
SELECT * FROM account WHERE account_type = 'CURRENT' OR account_type = 'SALARY';
SELECT * FROM account WHERE account_type IN ('SAVINGS','CURRENT');
SELECT * FROM account WHERE opened_date BETWEEN '2026-07-01' AND '2026-09-30';
SELECT * FROM customer WHERE customer_name LIKE 'A%';

-- ALTER TABLE: add KYC status
ALTER TABLE account
  ADD COLUMN kyc_status ENUM('PENDING','VERIFIED','REJECTED')
  NOT NULL DEFAULT 'PENDING';
UPDATE account SET kyc_status = 'VERIFIED' WHERE account_id IN (1,2,3);
DESCRIBE account;
SELECT account_number, kyc_status FROM account;

-- Rename a table and show the effect; rename it back for the original schema.
RENAME TABLE relationship_manager TO bank_relationship_manager;
SHOW TABLES;
RENAME TABLE bank_relationship_manager TO relationship_manager;

-- Drop a constraint: MySQL uses DROP CHECK for CHECK constraints.
ALTER TABLE account DROP CHECK chk_account_balance;
SHOW CREATE TABLE account;
-- Restore the constraint so the final schema retains the balance rule.
ALTER TABLE account
  ADD CONSTRAINT chk_account_balance CHECK (balance >= 0);
SHOW CREATE TABLE account;
