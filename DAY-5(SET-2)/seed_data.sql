USE bank_branch_accounts;

INSERT INTO customer (customer_name,address) VALUES
('Arun Kumar','12 Lake Road, Chennai'),('Bala Devi','8 Park Street, Chennai'),
('Charan Raj','22 Market Road, Bengaluru'),('Divya S','5 Temple Road, Coimbatore'),
('Eshan P','17 Beach Road, Chennai'),('Farah Khan','9 Garden Street, Hyderabad'),
('Gokul M','31 Ring Road, Bengaluru'),('Harini R','4 Hill View, Kochi'),
('Irfan A','18 Main Road, Mumbai'),('Janani K','6 School Street, Madurai');

INSERT INTO branch (branch_name,branch_address) VALUES
('Chennai Main','Anna Salai, Chennai'),('T Nagar','T Nagar, Chennai'),
('Bengaluru Central','MG Road, Bengaluru'),('Coimbatore North','Gandhipuram, Coimbatore'),
('Hyderabad City','Abids, Hyderabad'),('Kochi Harbour','Marine Drive, Kochi'),
('Mumbai Fort','Fort, Mumbai'),('Madurai East','Anna Nagar, Madurai'),
('Pune Central','Shivaji Nagar, Pune'),('Delhi South','Saket, New Delhi');

INSERT INTO relationship_manager (manager_name,manager_phone) VALUES
('Meena Joseph','9880000001'),('Ravi Shankar','9880000002'),
('Nisha Rao','9880000003'),('Karthik V','9880000004'),
('Sana Ali','9880000005'),('Prakash N','9880000006'),
('Leela Das','9880000007'),('Mohan B','9880000008'),
('Asha Menon','9880000009'),('Vikram S','9880000010');

INSERT INTO account
(account_number,customer_id,branch_id,manager_id,account_type,balance,opened_date) VALUES
('AC100001',1,1,1,'SAVINGS',25000.00,'2026-07-05'),
('AC100002',2,2,2,'CURRENT',78000.50,'2026-07-12'),
('AC100003',3,3,3,'SALARY',42000.00,'2026-08-02'),
('AC100004',4,4,4,'SAVINGS',15000.75,'2026-08-15'),
('AC100005',5,1,5,'FIXED_DEPOSIT',100000.00,'2026-09-01'),
('AC100006',6,5,6,'SAVINGS',32000.00,'2026-09-20'),
('AC100007',7,3,7,'CURRENT',95000.00,'2026-10-04'),
('AC100008',8,6,8,'SALARY',28000.00,'2026-10-18'),
('AC100009',9,7,9,'SAVINGS',61000.25,'2026-11-08'),
('AC100010',10,8,10,'CURRENT',125000.00,'2026-12-01');
