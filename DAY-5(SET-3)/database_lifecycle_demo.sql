-- CAUTION: This script demonstrates DROP DATABASE.
-- It creates and drops ONLY a separate practice database named hospital_lifecycle_demo.
-- Do not replace that name with your main hospital_patient_records database.

CREATE DATABASE IF NOT EXISTS hospital_lifecycle_demo;
USE hospital_lifecycle_demo;
CREATE TABLE lifecycle_test (
    id INT AUTO_INCREMENT PRIMARY KEY,
    note VARCHAR(50) NOT NULL
) ENGINE=InnoDB;
INSERT INTO lifecycle_test(note) VALUES ('before rename');
SELECT * FROM lifecycle_test;

-- Rename a table and verify its new name.
RENAME TABLE lifecycle_test TO patient_visit_demo;
SHOW TABLES;

-- Rename it back.
RENAME TABLE patient_visit_demo TO lifecycle_test;

-- DROP and recreate the demonstration database.
-- DROP DATABASE removes the database's tables and stored data/files managed by MySQL.
-- Recreating the database creates an empty schema; the old table/data do not return.
DROP DATABASE hospital_lifecycle_demo;
SHOW DATABASES LIKE 'hospital_lifecycle_demo';

CREATE DATABASE hospital_lifecycle_demo;
USE hospital_lifecycle_demo;
SHOW TABLES; -- empty database
