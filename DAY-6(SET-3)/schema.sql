-- Day 6 Set 3: Telecom Usage and Billing
CREATE DATABASE IF NOT EXISTS day6_telecom;
USE day6_telecom;

DROP TABLE IF EXISTS usage_records;
DROP TABLE IF EXISTS call_records;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS subscribers;
DROP TABLE IF EXISTS plans;

CREATE TABLE plans (
  plan_id INT AUTO_INCREMENT PRIMARY KEY,
  plan_name VARCHAR(80) NOT NULL,
  monthly_fee DECIMAL(10,2) NOT NULL CHECK (monthly_fee >= 0),
  data_limit_gb DECIMAL(8,2) NOT NULL CHECK (data_limit_gb >= 0)
) ENGINE=InnoDB;

CREATE TABLE subscribers (
  subscriber_id INT AUTO_INCREMENT PRIMARY KEY,
  subscriber_name VARCHAR(100) NOT NULL,
  mobile_number VARCHAR(15) NOT NULL UNIQUE,
  circle VARCHAR(60) NOT NULL,
  plan_id INT NOT NULL,
  activation_date DATE NOT NULL,
  FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
) ENGINE=InnoDB;

CREATE TABLE call_records (
  call_id INT AUTO_INCREMENT PRIMARY KEY,
  subscriber_id INT NOT NULL,
  call_date DATE NOT NULL,
  duration_minutes DECIMAL(8,2) NOT NULL CHECK (duration_minutes >= 0),
  FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
) ENGINE=InnoDB;

CREATE TABLE usage_records (
  usage_id INT AUTO_INCREMENT PRIMARY KEY,
  subscriber_id INT NOT NULL,
  usage_month DATE NOT NULL,
  data_used_gb DECIMAL(8,2) NULL CHECK (data_used_gb >= 0),
  FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
) ENGINE=InnoDB;

CREATE TABLE invoices (
  invoice_id INT AUTO_INCREMENT PRIMARY KEY,
  subscriber_id INT NOT NULL,
  invoice_number VARCHAR(30) NOT NULL UNIQUE,
  invoice_date DATE NOT NULL,
  due_date DATE NOT NULL,
  amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
  invoice_status VARCHAR(20) NOT NULL,
  FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
) ENGINE=InnoDB;
