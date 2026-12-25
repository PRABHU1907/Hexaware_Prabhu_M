USE day7_logistics;

INSERT INTO hubs VALUES
(1,'Chennai Central','Chennai'),(2,'Bengaluru Hub','Bengaluru'),
(3,'Hyderabad Hub','Hyderabad'),(4,'Kochi Hub','Kochi');

INSERT INTO carriers VALUES
(1,'FastTrack'),(2,'BlueDart'),(3,'SafeShip');

INSERT INTO customers VALUES
(1,'Aarav Traders','Chennai'),(2,'Bright Stores','Bengaluru'),
(3,'Crest Retail','Hyderabad'),(4,'Delta Supplies','Kochi'),
(5,'Evergreen Mart','Chennai');

INSERT INTO employees VALUES
(1,'Meena',NULL,1),(2,'Arun',1,1),(3,'Divya',1,2),
(4,'Karthik',2,3),(5,'Nisha',2,4);

INSERT INTO shipments VALUES
(101,1,1,1,2,2,'2026-10-01','2026-10-03','2026-10-07',850.00),
(102,1,2,1,3,2,'2026-10-02','2026-10-05','2026-10-05',1200.00),
(103,2,1,2,1,3,'2026-10-03','2026-10-05','2026-10-06',650.00),
(104,2,2,2,3,3,'2026-10-04','2026-10-06','2026-10-10',900.00),
(105,3,3,3,1,4,'2026-10-05','2026-10-08','2026-10-08',700.00),
(106,3,1,3,2,4,'2026-10-06','2026-10-08','2026-10-12',1100.00),
(107,4,2,4,1,5,'2026-10-07','2026-10-10','2026-10-11',500.00),
(108,4,3,4,2,5,'2026-10-08','2026-10-10','2026-10-10',750.00),
(109,5,1,1,4,2,'2026-10-09','2026-10-12',NULL,980.00),
(110,5,2,1,2,2,'2026-10-10','2026-10-12','2026-10-12',600.00),
(111,1,3,1,1,2,'2026-10-11','2026-10-13','2026-10-13',450.00);

INSERT INTO delivery_events VALUES
(1,101,'2026-10-03','In Transit','Departed origin'),
(2,101,'2026-10-07','Delivered','Delivered late'),
(3,104,'2026-10-06','Delayed','Weather disruption'),
(4,104,'2026-10-10','Delivered','Delivered late'),
(5,106,'2026-10-09','Delayed','Sorting delay'),
(6,106,'2026-10-12','Delivered','Delivered late'),
(7,109,'2026-10-11','In Transit','At sorting facility');
