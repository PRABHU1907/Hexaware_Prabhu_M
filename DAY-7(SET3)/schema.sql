CREATE DATABASE IF NOT EXISTS day7_retail;
USE day7_retail;

DROP TABLE IF EXISTS refunds;
DROP TABLE IF EXISTS returns;
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS stores;

CREATE TABLE stores (
  store_id INT PRIMARY KEY,
  store_name VARCHAR(100) NOT NULL,
  region VARCHAR(50) NOT NULL
);
CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL
);
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL
);
CREATE TABLE employees (
  employee_id INT PRIMARY KEY,
  employee_name VARCHAR(100) NOT NULL,
  manager_id INT NULL,
  store_id INT,
  FOREIGN KEY (manager_id) REFERENCES employees(employee_id),
  FOREIGN KEY (store_id) REFERENCES stores(store_id)
);
CREATE TABLE sales (
  sale_id INT PRIMARY KEY,
  store_id INT NOT NULL,
  product_id INT NOT NULL,
  customer_id INT NOT NULL,
  quantity INT NOT NULL,
  sale_date DATE NOT NULL,
  FOREIGN KEY (store_id) REFERENCES stores(store_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE returns (
  return_id INT PRIMARY KEY,
  sale_id INT NOT NULL,
  return_date DATE NOT NULL,
  quantity INT NOT NULL,
  reason VARCHAR(255),
  FOREIGN KEY (sale_id) REFERENCES sales(sale_id)
);
CREATE TABLE refunds (
  refund_id INT PRIMARY KEY,
  return_id INT NOT NULL,
  refund_date DATE NOT NULL,
  refund_amount DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (return_id) REFERENCES returns(return_id)
);
CREATE INDEX idx_sales_product ON sales(product_id);
CREATE INDEX idx_sales_store ON sales(store_id);
CREATE INDEX idx_returns_sale ON returns(sale_id);
CREATE INDEX idx_refunds_return ON refunds(return_id);
