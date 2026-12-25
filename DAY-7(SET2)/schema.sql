CREATE DATABASE IF NOT EXISTS day7_bank;
USE day7_bank;

DROP TABLE IF EXISTS repayments;
DROP TABLE IF EXISTS loan_installments;
DROP TABLE IF EXISTS guarantors;
DROP TABLE IF EXISTS loans;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS branches;

CREATE TABLE branches (
  branch_id INT PRIMARY KEY,
  branch_name VARCHAR(100) NOT NULL,
  city VARCHAR(80) NOT NULL
);
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL
);
CREATE TABLE loans (
  loan_id INT PRIMARY KEY,
  customer_id INT NOT NULL,
  branch_id INT NOT NULL,
  principal DECIMAL(12,2) NOT NULL,
  loan_date DATE NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);
CREATE TABLE guarantors (
  loan_id INT NOT NULL,
  guarantor_customer_id INT NOT NULL,
  PRIMARY KEY (loan_id,guarantor_customer_id),
  FOREIGN KEY (loan_id) REFERENCES loans(loan_id),
  FOREIGN KEY (guarantor_customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE loan_installments (
  installment_id INT PRIMARY KEY,
  loan_id INT NOT NULL,
  due_date DATE NOT NULL,
  amount_due DECIMAL(10,2) NOT NULL,
  paid_date DATE NULL,
  FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);
CREATE TABLE repayments (
  repayment_id INT PRIMARY KEY,
  loan_id INT NOT NULL,
  repayment_date DATE NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);
CREATE INDEX idx_loans_branch_customer ON loans(branch_id,customer_id);
CREATE INDEX idx_installments_loan_due ON loan_installments(loan_id,due_date,paid_date);
CREATE INDEX idx_repayments_loan_date ON repayments(loan_id,repayment_date);
