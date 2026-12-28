-- DAY 10 - SET 2: BANK ACCOUNT BALANCE GUARD
-- Run this file first. It creates the database, tables, sample data and triggers.

CREATE DATABASE IF NOT EXISTS day10_bank;
USE day10_bank;

DROP TRIGGER IF EXISTS trg_accounts_before_update;
DROP TRIGGER IF EXISTS trg_txn_after_insert;
DROP TRIGGER IF EXISTS trg_txn_after_update;
DROP TRIGGER IF EXISTS trg_txn_after_delete;
DROP TABLE IF EXISTS transaction_audit;
DROP TABLE IF EXISTS account_transaction;
DROP TABLE IF EXISTS accounts;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    account_type ENUM('SAVINGS', 'CURRENT') NOT NULL,
    balance DECIMAL(12,2) NOT NULL,
    last_txn_date DATETIME NULL
) ENGINE=InnoDB;

CREATE TABLE account_transaction (
    transaction_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    transaction_type ENUM('CREDIT', 'DEBIT') NOT NULL,
    transaction_date DATETIME NOT NULL,
    CONSTRAINT fk_transaction_account
        FOREIGN KEY (account_id) REFERENCES accounts(account_id)
) ENGINE=InnoDB;

CREATE TABLE transaction_audit (
    audit_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    transaction_id BIGINT NOT NULL,
    action_type ENUM('INSERT', 'UPDATE', 'DELETE') NOT NULL,
    old_account_id INT NULL,
    new_account_id INT NULL,
    old_amount DECIMAL(12,2) NULL,
    new_amount DECIMAL(12,2) NULL,
    changed_by VARCHAR(288) NOT NULL,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO accounts (account_id, customer_name, account_type, balance) VALUES
(101, 'Arun', 'SAVINGS', 5000.00),
(102, 'Bala', 'SAVINGS', 3000.00),
(103, 'Charan', 'CURRENT', 2000.00),
(104, 'Divya', 'SAVINGS', 4500.00),
(105, 'Ezhil', 'SAVINGS', 6000.00);

DELIMITER $$

CREATE TRIGGER trg_accounts_before_update
BEFORE UPDATE ON accounts
FOR EACH ROW
BEGIN
    IF NEW.account_type = 'SAVINGS' AND NEW.balance < 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Savings account balance cannot be negative';
    END IF;
END$$

CREATE TRIGGER trg_txn_after_insert
AFTER INSERT ON account_transaction
FOR EACH ROW
BEGIN
    INSERT INTO transaction_audit
        (transaction_id, action_type, new_account_id, new_amount, changed_by)
    VALUES
        (NEW.transaction_id, 'INSERT', NEW.account_id, NEW.amount, CURRENT_USER());

    UPDATE accounts
    SET last_txn_date = (
        SELECT MAX(transaction_date)
        FROM account_transaction
        WHERE account_id = NEW.account_id
    )
    WHERE account_id = NEW.account_id;
END$$

CREATE TRIGGER trg_txn_after_update
AFTER UPDATE ON account_transaction
FOR EACH ROW
BEGIN
    INSERT INTO transaction_audit
        (transaction_id, action_type, old_account_id, new_account_id,
         old_amount, new_amount, changed_by)
    VALUES
        (NEW.transaction_id, 'UPDATE', OLD.account_id, NEW.account_id,
         OLD.amount, NEW.amount, CURRENT_USER());

    UPDATE accounts
    SET last_txn_date = (
        SELECT MAX(transaction_date)
        FROM account_transaction
        WHERE account_id = OLD.account_id
    )
    WHERE account_id = OLD.account_id;

    IF NEW.account_id <> OLD.account_id THEN
        UPDATE accounts
        SET last_txn_date = (
            SELECT MAX(transaction_date)
            FROM account_transaction
            WHERE account_id = NEW.account_id
        )
        WHERE account_id = NEW.account_id;
    END IF;
END$$

CREATE TRIGGER trg_txn_after_delete
AFTER DELETE ON account_transaction
FOR EACH ROW
BEGIN
    INSERT INTO transaction_audit
        (transaction_id, action_type, old_account_id, old_amount, changed_by)
    VALUES
        (OLD.transaction_id, 'DELETE', OLD.account_id, OLD.amount, CURRENT_USER());

    UPDATE accounts
    SET last_txn_date = (
        SELECT MAX(transaction_date)
        FROM account_transaction
        WHERE account_id = OLD.account_id
    )
    WHERE account_id = OLD.account_id;
END$$

DELIMITER ;

-- Verify setup.
SELECT * FROM accounts;
SHOW TRIGGERS;
