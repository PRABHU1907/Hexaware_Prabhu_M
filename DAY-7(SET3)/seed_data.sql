USE day7_retail;
INSERT INTO stores VALUES
(1,'Chennai City','South'),(2,'Coimbatore Mall','South'),
(3,'Bengaluru Central','South'),(4,'Mumbai West','West');
INSERT INTO products VALUES
(1,'Laptop Bag'),(2,'Wireless Mouse'),(3,'Keyboard'),(4,'Monitor');
INSERT INTO customers VALUES
(1,'Ira'),(2,'Jai'),(3,'Kavin'),(4,'Leela'),(5,'Manoj');
INSERT INTO employees VALUES
(1,'Ravi',NULL,1),(2,'Sita',1,1),(3,'Vijay',1,2),
(4,'Asha',NULL,3),(5,'Naveen',4,4);
INSERT INTO sales VALUES
(1,1,1,1,20,'2026-10-01'),(2,1,2,2,50,'2026-10-02'),
(3,2,1,3,10,'2026-10-03'),(4,2,3,4,30,'2026-10-04'),
(5,3,2,1,40,'2026-10-05'),(6,3,4,5,10,'2026-10-06'),
(7,4,3,2,25,'2026-10-07'),(8,4,4,3,20,'2026-10-08');
INSERT INTO returns VALUES
(1,1,'2026-10-10',4,'Damaged'),(2,2,'2026-10-11',2,'Changed mind'),
(3,3,'2026-10-12',2,'Damaged'),(4,4,'2026-10-13',5,'Wrong item'),
(5,5,'2026-10-14',1,'Defective'),(6,7,'2026-10-15',3,'Damaged');
INSERT INTO refunds VALUES
(1,1,'2026-10-12',4000.00),(2,3,'2026-10-14',1800.00),
(3,4,'2026-10-15',2500.00),(4,6,'2026-10-17',1500.00);
