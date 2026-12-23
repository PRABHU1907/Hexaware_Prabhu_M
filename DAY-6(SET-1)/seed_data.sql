-- Sample data is deliberately small and includes unpaid orders and a customer with no orders.
USE day6_retail_sales;

INSERT INTO customers (customer_name,email,city,created_at) VALUES
('Aarav Kumar','aarav@example.com','Chennai',DATE_SUB(CURDATE(),INTERVAL 400 DAY)),
('Diya Sharma','diya@example.com','Chennai',DATE_SUB(CURDATE(),INTERVAL 350 DAY)),
('Kabir Patel','kabir@example.com','Mumbai',DATE_SUB(CURDATE(),INTERVAL 300 DAY)),
('Meera Iyer','meera@example.com','Bengaluru',DATE_SUB(CURDATE(),INTERVAL 250 DAY)),
('Rohan Das','rohan@example.com','Mumbai',DATE_SUB(CURDATE(),INTERVAL 200 DAY)),
('Sara Khan','sara@example.com','Hyderabad',DATE_SUB(CURDATE(),INTERVAL 150 DAY)),
('Vikram Rao','vikram@example.com','Bengaluru',DATE_SUB(CURDATE(),INTERVAL 100 DAY)),
('Anaya Sen','anaya@example.com','Chennai',DATE_SUB(CURDATE(),INTERVAL 80 DAY)),
('Ishaan Roy','ishaan@example.com','Pune',DATE_SUB(CURDATE(),INTERVAL 60 DAY)),
('Tara Nair','tara@example.com','Kochi',DATE_SUB(CURDATE(),INTERVAL 30 DAY));

INSERT INTO products (product_name,category,unit_price) VALUES
('Wireless Mouse','Electronics',799.00),
('Mechanical Keyboard','Electronics',2499.00),
('USB-C Hub','Electronics',1799.00),
('Notebook Set','Stationery',299.00),
('Gel Pen Pack','Stationery',149.00),
('Desk Lamp','Home',1299.00),
('Water Bottle','Home',499.00),
('Office Chair','Furniture',6999.00),
('Laptop Stand','Furniture',1599.00),
('Webcam','Electronics',2199.00);

INSERT INTO orders (customer_id,order_date,order_status) VALUES
(1,DATE_SUB(CURDATE(),INTERVAL 2 DAY),'COMPLETED'),
(1,DATE_SUB(CURDATE(),INTERVAL 12 DAY),'COMPLETED'),
(1,DATE_SUB(CURDATE(),INTERVAL 35 DAY),'COMPLETED'),
(1,DATE_SUB(CURDATE(),INTERVAL 65 DAY),'COMPLETED'),
(2,DATE_SUB(CURDATE(),INTERVAL 4 DAY),'COMPLETED'),
(2,DATE_SUB(CURDATE(),INTERVAL 40 DAY),'COMPLETED'),
(3,DATE_SUB(CURDATE(),INTERVAL 8 DAY),'COMPLETED'),
(3,DATE_SUB(CURDATE(),INTERVAL 75 DAY),'COMPLETED'),
(4,DATE_SUB(CURDATE(),INTERVAL 18 DAY),'COMPLETED'),
(5,DATE_SUB(CURDATE(),INTERVAL 22 DAY),'COMPLETED'),
(6,DATE_SUB(CURDATE(),INTERVAL 28 DAY),'COMPLETED'),
(7,DATE_SUB(CURDATE(),INTERVAL 45 DAY),'COMPLETED'),
(8,DATE_SUB(CURDATE(),INTERVAL 90 DAY),'COMPLETED'),
(9,DATE_SUB(CURDATE(),INTERVAL 110 DAY),'COMPLETED');

INSERT INTO order_items (order_id,product_id,quantity,unit_price) VALUES
(1,1,2,799),(1,4,3,299),
(2,2,1,2499),(2,5,2,149),
(3,3,1,1799),(3,7,2,499),
(4,8,1,6999),
(5,1,1,799),(5,6,1,1299),
(6,4,5,299),(6,5,3,149),
(7,10,1,2199),(7,3,1,1799),
(8,2,1,2499),
(9,9,2,1599),(9,7,1,499),
(10,8,1,6999),
(11,6,2,1299),(11,5,4,149),
(12,1,3,799),(12,4,2,299),
(13,10,1,2199),
(14,3,2,1799);

INSERT INTO payments (order_id,payment_date,amount,payment_status) VALUES
(1,CURDATE(),2495,'PAID'),
(2,CURDATE(),2797,'PAID'),
(3,CURDATE(),2797,'PAID'),
(4,CURDATE(),6999,'PAID'),
(5,CURDATE(),2098,'PAID'),
(6,CURDATE(),1942,'PAID'),
(7,CURDATE(),3998,'PAID'),
(9,CURDATE(),3697,'PAID'),
(10,CURDATE(),6999,'PAID'),
(11,CURDATE(),3194,'PAID'),
(12,CURDATE(),2995,'PAID'),
(13,CURDATE(),2199,'PAID');
