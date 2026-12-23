-- Day 6 Set 2: Insurance Policy Reporting
CREATE DATABASE IF NOT EXISTS day6_insurance;
USE day6_insurance;

DROP TABLE IF EXISTS claims;
DROP TABLE IF EXISTS policies;
DROP TABLE IF EXISTS agents;
DROP TABLE IF EXISTS insurance_products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  date_of_birth DATE NOT NULL,
  city VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE insurance_products (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL UNIQUE,
  product_type VARCHAR(40) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE agents (
  agent_id INT AUTO_INCREMENT PRIMARY KEY,
  agent_name VARCHAR(100) NOT NULL,
  branch_city VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE policies (
  policy_id INT AUTO_INCREMENT PRIMARY KEY,
  policy_number VARCHAR(30) NOT NULL UNIQUE,
  customer_id INT NOT NULL,
  product_id INT NOT NULL,
  agent_id INT NOT NULL,
  start_date DATE NOT NULL,
  expiry_date DATE NOT NULL,
  annual_premium DECIMAL(12,2) NOT NULL CHECK (annual_premium >= 0),
  policy_status VARCHAR(20) NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (product_id) REFERENCES insurance_products(product_id),
  FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
) ENGINE=InnoDB;

CREATE TABLE claims (
  claim_id INT AUTO_INCREMENT PRIMARY KEY,
  policy_id INT NOT NULL,
  claim_date DATE NOT NULL,
  claim_amount DECIMAL(12,2) NOT NULL CHECK (claim_amount >= 0),
  claim_status VARCHAR(20) NOT NULL,
  FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
) ENGINE=InnoDB;
