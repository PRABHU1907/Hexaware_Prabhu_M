CREATE DATABASE IF NOT EXISTS day7_logistics;
USE day7_logistics;

DROP TABLE IF EXISTS delivery_events;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS carriers;
DROP TABLE IF EXISTS hubs;

CREATE TABLE hubs (
  hub_id INT PRIMARY KEY,
  hub_name VARCHAR(80) NOT NULL,
  city VARCHAR(80) NOT NULL
);

CREATE TABLE carriers (
  carrier_id INT PRIMARY KEY,
  carrier_name VARCHAR(100) NOT NULL
);

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL,
  city VARCHAR(80)
);

CREATE TABLE employees (
  employee_id INT PRIMARY KEY,
  employee_name VARCHAR(100) NOT NULL,
  supervisor_id INT NULL,
  hub_id INT,
  FOREIGN KEY (supervisor_id) REFERENCES employees(employee_id),
  FOREIGN KEY (hub_id) REFERENCES hubs(hub_id)
);

CREATE TABLE shipments (
  shipment_id INT PRIMARY KEY,
  customer_id INT NOT NULL,
  carrier_id INT NOT NULL,
  origin_hub_id INT NOT NULL,
  destination_hub_id INT NOT NULL,
  employee_id INT,
  shipped_at DATE NOT NULL,
  promised_date DATE NOT NULL,
  delivered_at DATE NULL,
  shipping_cost DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (carrier_id) REFERENCES carriers(carrier_id),
  FOREIGN KEY (origin_hub_id) REFERENCES hubs(hub_id),
  FOREIGN KEY (destination_hub_id) REFERENCES hubs(hub_id),
  FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE delivery_events (
  event_id INT PRIMARY KEY,
  shipment_id INT NOT NULL,
  event_date DATE NOT NULL,
  event_status VARCHAR(50) NOT NULL,
  notes VARCHAR(255),
  FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id)
);

CREATE INDEX idx_shipments_origin_date ON shipments(origin_hub_id, shipped_at);
CREATE INDEX idx_shipments_customer ON shipments(customer_id);
CREATE INDEX idx_shipments_carrier ON shipments(carrier_id);
CREATE INDEX idx_events_shipment_date ON delivery_events(shipment_id, event_date);
