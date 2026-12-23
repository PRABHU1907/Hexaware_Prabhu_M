USE hospital_patient_records;

INSERT INTO department (department_name) VALUES
('Cardiology'),('Neurology'),('Orthopaedics'),('Paediatrics'),('Dermatology'),
('ENT'),('General Medicine'),('Ophthalmology'),('Oncology'),('Gynaecology');

INSERT INTO patient (patient_name,address) VALUES
('Aarav Kumar','12 Lake Road, Chennai'),('Bhavana R','8 Park Street, Chennai'),
('Chandru S','22 Market Road, Bengaluru'),('Deepa M','5 Temple Road, Coimbatore'),
('Elango P','17 Beach Road, Chennai'),('Fathima A','9 Garden Street, Hyderabad'),
('Girish N','31 Ring Road, Bengaluru'),('Hema V','4 Hill View, Kochi'),
('Imran K','18 Main Road, Mumbai'),('Jaya L','6 School Street, Madurai');

INSERT INTO doctor (doctor_name,department_id) VALUES
('Dr. Anand',1),('Dr. Bhuvana',2),('Dr. Charles',3),('Dr. Divya',4),
('Dr. Ezhil',5),('Dr. Farooq',6),('Dr. Geetha',7),('Dr. Hari',8),
('Dr. Indu',9),('Dr. Joseph',10);

INSERT INTO visit
(patient_id,doctor_id,visit_date,diagnosis,prescription) VALUES
(1,1,'2026-12-01','Mild hypertension','Lifestyle advice and prescribed medicine'),
(2,2,'2026-12-03','Migraine','Rest and prescribed medicine'),
(3,3,'2026-11-10','Knee pain','Physiotherapy and prescribed medicine'),
(4,4,'2026-11-12','Seasonal fever','Fluids and prescribed medicine'),
(5,5,'2026-10-05','Skin allergy','Topical cream'),
(6,6,'2026-10-08','Ear infection','Prescribed ear drops'),
(7,7,'2026-09-15','Viral fever','Rest and fluids'),
(8,8,'2026-09-20','Eye strain','Eye drops and screen-break advice'),
(9,9,'2026-08-11','Follow-up consultation','Continue treatment plan'),
(10,10,'2026-08-18','Routine consultation','Follow-up as advised');

INSERT INTO billing (visit_id,bill_amount,status) VALUES
(1,850.00,'PAID'),(2,1200.00,'OPEN'),(3,1500.00,'PAID'),
(4,650.00,'OPEN'),(5,900.00,'PAID'),(6,1100.00,'OPEN'),
(7,500.00,'PAID'),(8,750.00,'OPEN'),(9,1800.00,'PAID'),
(10,950.00,'OPEN');
