USE retail_inventory;

INSERT INTO supplier (supplier_name, supplier_phone) VALUES
('Alpha Supplies','9000000001'),('Bright Traders','9000000002'),
('Core Distributors','9000000003'),('Delta Wholesale','9000000004'),
('Evergreen Supply','9000000005'),('FastTrack Imports','9000000006'),
('Global Goods','9000000007'),('Horizon Partners','9000000008'),
('Indigo Merchants','9000000009'),('Jupiter Supply','9000000010');

INSERT INTO category (category_name) VALUES
('Electronics'),('Furniture'),('Stationery'),('Appliances'),('Clothing'),
('Grocery'),('Sports'),('Hardware'),('Books'),('Accessories');

INSERT INTO warehouse (warehouse_name) VALUES
('Chennai Central'),('Bengaluru North'),('Hyderabad Hub'),('Mumbai West'),
('Pune Store'),('Delhi NCR'),('Kochi Depot'),('Coimbatore Unit'),
('Kolkata East'),('Jaipur Centre');

INSERT INTO product (sku, product_name, category_id, supplier_id, discontinued) VALUES
('SKU001','Wireless Mouse',1,1,FALSE),
('SKU002','Office Chair',2,2,FALSE),
('SKU003','Notebook Pack',3,3,FALSE),
('SKU004','Electric Kettle',4,4,FALSE),
('SKU005','Cotton T-Shirt',5,5,FALSE),
('SKU006','Rice 5kg',6,6,FALSE),
('SKU007','Football',7,7,FALSE),
('SKU008','Hammer',8,8,FALSE),
('SKU009','Database Basics Book',9,9,FALSE),
('SKU010','USB-C Cable',10,10,FALSE);

INSERT INTO inventory (sku, warehouse_id, quantity, reorder_level) VALUES
('SKU001',1,45,10),('SKU002',2,18,5),('SKU003',3,120,20),
('SKU004',4,25,8),('SKU005',5,60,15),('SKU006',6,90,20),
('SKU007',7,14,5),('SKU008',8,32,8),('SKU009',9,22,6),
('SKU010',10,75,15);
