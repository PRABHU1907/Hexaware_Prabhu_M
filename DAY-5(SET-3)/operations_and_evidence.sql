USE hospital_patient_records;

SHOW TABLES;
SELECT 'department' AS table_name, COUNT(*) AS row_count FROM department
UNION ALL SELECT 'patient', COUNT(*) FROM patient
UNION ALL SELECT 'doctor', COUNT(*) FROM doctor
UNION ALL SELECT 'visit', COUNT(*) FROM visit
UNION ALL SELECT 'billing', COUNT(*) FROM billing;

-- Insert, update and delete examples
INSERT INTO patient (patient_name,address)
VALUES ('Temporary Patient','1 Sample Street, Chennai');
UPDATE patient SET address = '2 Sample Street, Chennai'
WHERE patient_name = 'Temporary Patient';
SELECT * FROM patient WHERE patient_name = 'Temporary Patient';
DELETE FROM patient WHERE patient_name = 'Temporary Patient';
SELECT * FROM patient WHERE patient_name = 'Temporary Patient';

-- Retrieve patients visited during a selected month (example: December 2026).
SELECT p.patient_id, p.patient_name, v.visit_date, v.diagnosis
FROM patient p
JOIN visit v ON v.patient_id = p.patient_id
WHERE v.visit_date >= '2026-12-01'
  AND v.visit_date < '2027-01-01'
ORDER BY v.visit_date;

-- Retrieve doctors by department.
SELECT d.doctor_name, dep.department_name
FROM doctor d
JOIN department dep ON dep.department_id = d.department_id
ORDER BY dep.department_name, d.doctor_name;

-- Show default billing status on a new billing row; remove it afterwards.
-- Use visit_id 1 only if its billing row has first been deleted.
-- Safer demonstration using an existing visit without a billing record:
-- (The provided seed data bills every visit, so skip this insert unless you create a new visit.)

-- Check constraints and table definitions.
SHOW CREATE TABLE visit;
SHOW CREATE TABLE billing;
DESCRIBE billing;

-- Add a temporary column and remove it to demonstrate ALTER TABLE.
ALTER TABLE patient ADD COLUMN contact_note VARCHAR(100) NULL;
DESCRIBE patient;
ALTER TABLE patient DROP COLUMN contact_note;
