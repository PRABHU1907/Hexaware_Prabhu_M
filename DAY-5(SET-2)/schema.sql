-- SET 2: Bank Branch Accounts
CREATE DATABASE IF NOT EXISTS bank_branch_accounts
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE bank_branch_accounts;

CREATE TABLE customer (
    customer_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(120) NOT NULL,
    address VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE branch (
    branch_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    branch_address VARCHAR(255) NOT NULL,
    CONSTRAINT uq_branch_name UNIQUE (branch_name)
) ENGINE=InnoDB;

CREATE TABLE relationship_manager (
    manager_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    manager_name VARCHAR(120) NOT NULL,
    manager_phone VARCHAR(20) NOT NULL,
    CONSTRAINT uq_manager_phone UNIQUE (manager_phone)
) ENGINE=InnoDB;

CREATE TABLE account (
    account_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    account_number VARCHAR(20) NOT NULL,
    customer_id BIGINT UNSIGNED NOT NULL,
    branch_id BIGINT UNSIGNED NOT NULL,
    manager_id BIGINT UNSIGNED NOT NULL,
    account_type ENUM('SAVINGS','CURRENT','SALARY','FIXED_DEPOSIT') NOT NULL,
    balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,
    opened_date DATE NOT NULL,
    CONSTRAINT uq_account_number UNIQUE (account_number),
    CONSTRAINT uq_customer_branch_type_date
      UNIQUE (customer_id, branch_id, account_type, opened_date),
    CONSTRAINT chk_account_balance CHECK (balance >= 0),
    CONSTRAINT fk_account_customer FOREIGN KEY (customer_id)
      REFERENCES customer(customer_id)
      ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_account_branch FOREIGN KEY (branch_id)
      REFERENCES branch(branch_id)
      ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_account_manager FOREIGN KEY (manager_id)
      REFERENCES relationship_manager(manager_id)
      ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;
