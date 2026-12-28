-- DAY 10 - SET 3: TEST EVIDENCE
USE day10_hospital;

-- TEST 1: Insert admissions into the General Ward (capacity 3).
-- Expected: all three admissions succeed; occupied_beds becomes 3.
INSERT INTO admissions (patient_name, ward_id) VALUES
('Patient A', 1),
('Patient B', 1),
('Patient C', 1);
SELECT * FROM wards;
SELECT * FROM admissions;
SELECT * FROM admission_audit ORDER BY audit_id;

-- TEST 2: Try one more admission into the full General Ward.
-- Expected: meaningful SQLSTATE 45000 error; no admission/audit row is added.
-- Run separately because it is intentionally expected to fail.
INSERT INTO admissions (patient_name, ward_id) VALUES ('Patient D', 1);

-- TEST 3: Update an admission from ADMITTED to DISCHARGED.
-- Expected: occupied_beds decreases by one and an UPDATE audit row is added.
UPDATE admissions
SET admission_status = 'DISCHARGED'
WHERE admission_id = 1;
SELECT * FROM wards;
SELECT * FROM admission_audit ORDER BY audit_id;

-- TEST 4: Delete a currently admitted patient.
-- Expected: occupied_beds decreases by one and a DELETE audit row is added.
DELETE FROM admissions WHERE admission_id = 2;
SELECT * FROM wards;
SELECT * FROM admission_audit ORDER BY audit_id;

-- TEST 5: Multi-row INSERT where the third row exceeds capacity.
-- First reset the General Ward to an empty state for a clear demonstration.
DELETE FROM admissions WHERE ward_id = 1;
SELECT * FROM wards;

-- Capacity is 3. Four rows are requested in one INSERT.
-- Expected with InnoDB: the third/fourth row causes the statement to fail
-- once the ward is full; the entire multi-row INSERT statement is rolled back.
-- No rows from this INSERT remain and occupied_beds returns to its prior value.
INSERT INTO admissions (patient_name, ward_id) VALUES
('Batch Patient 1', 1),
('Batch Patient 2', 1),
('Batch Patient 3', 1),
('Batch Patient 4', 1);

SELECT * FROM admissions WHERE ward_id = 1;
SELECT * FROM wards WHERE ward_id = 1;
SELECT * FROM admission_audit ORDER BY audit_id;
