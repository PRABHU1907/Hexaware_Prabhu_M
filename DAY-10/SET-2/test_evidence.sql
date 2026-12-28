-- DAY 10 - SET 2: TEST EVIDENCE
USE day10_bank;

-- TEST 1: Insert a transaction. Expected: INSERT audit row and last_txn_date update.
INSERT INTO account_transaction
(account_id, amount, transaction_type, transaction_date)
VALUES (101, 500.00, 'CREDIT', '2026-12-28 10:00:00');
SELECT * FROM transaction_audit ORDER BY audit_id;
SELECT * FROM accounts WHERE account_id = 101;

-- TEST 2: Update the transaction. Expected: UPDATE audit row and date maintenance.
UPDATE account_transaction
SET amount = 550.00, transaction_date = '2026-12-28 11:00:00'
WHERE transaction_id = 1;
SELECT * FROM transaction_audit ORDER BY audit_id;
SELECT * FROM accounts WHERE account_id = 101;

-- TEST 3: Delete the transaction. Expected: DELETE audit row; last_txn_date becomes
-- the latest remaining transaction date, or NULL if none remain.
DELETE FROM account_transaction WHERE transaction_id = 1;
SELECT * FROM transaction_audit ORDER BY audit_id;
SELECT * FROM accounts WHERE account_id = 101;

-- TEST 4: Insert five transactions to give each account a sample transaction.
INSERT INTO account_transaction
(account_id, amount, transaction_type, transaction_date)
VALUES
(101, 100.00, 'CREDIT', '2026-12-28 12:00:00'),
(102, 100.00, 'CREDIT', '2026-12-28 12:01:00'),
(103, 100.00, 'CREDIT', '2026-12-28 12:02:00'),
(104, 100.00, 'CREDIT', '2026-12-28 12:03:00'),
(105, 100.00, 'CREDIT', '2026-12-28 12:04:00');

-- TEST 5: Batch update of five accounts; account 103 is CURRENT, so use account 102
-- as the violating savings account in this test. The first and third/fourth/fifth
-- rows are valid; account 102 would become negative.
-- Expected: the entire multi-row UPDATE statement is rolled back for InnoDB.
-- The other four rows are not changed by this statement.
UPDATE accounts
SET balance = CASE account_id
    WHEN 101 THEN balance - 100.00
    WHEN 102 THEN -1.00
    WHEN 103 THEN balance - 100.00
    WHEN 104 THEN balance - 100.00
    WHEN 105 THEN balance - 100.00
END
WHERE account_id IN (101, 102, 103, 104, 105);

-- Inspect balances after the expected error.
SELECT account_id, account_type, balance
FROM accounts
ORDER BY account_id;

-- Optional: demonstrate an explicit transaction. Run the statements one at a time.
-- START TRANSACTION;
-- UPDATE accounts SET balance = balance - 50 WHERE account_id = 101;
-- UPDATE accounts SET balance = -1 WHERE account_id = 102; -- expected error
-- ROLLBACK;

SELECT * FROM transaction_audit ORDER BY audit_id;
