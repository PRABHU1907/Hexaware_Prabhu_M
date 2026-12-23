-- SET 3: Hospital Patient Records
CREATE DATABASE IF NOT EXISTS hospital_patient_records
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE hospital_patient_records;

CREATE TABLE department (
    department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    CONSTRAINT uq_department_name UNIQUE (department_name)
) ENGINE=InnoDB;

CREATE TABLE patient (
    patient_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(120) NOT NULL,
    address VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE doctor (
    doctor_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(120) NOT NULL,
    department_id INT UNSIGNED NOT NULL,
    CONSTRAINT fk_doctor_department FOREIGN KEY (department_id)
      REFERENCES department(department_id)
      ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE visit (
    visit_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    patient_id INT UNSIGNED NOT NULL,
    doctor_id INT UNSIGNED NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(255) NOT NULL,
    prescription VARCHAR(500) NOT NULL,
    CONSTRAINT chk_visit_date CHECK (visit_date >= '2000-01-01'),
    CONSTRAINT fk_visit_patient FOREIGN KEY (patient_id)
      REFERENCES patient(patient_id)
      ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_visit_doctor FOREIGN KEY (doctor_id)
      REFERENCES doctor(doctor_id)
      ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE billing (
    billing_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    visit_id BIGINT UNSIGNED NOT NULL,
    bill_amount DECIMAL(12,2) NOT NULL,
    status ENUM('OPEN','PAID','CANCELLED') NOT NULL DEFAULT 'OPEN',
    CONSTRAINT uq_billing_visit UNIQUE (visit_id),
    CONSTRAINT chk_bill_amount CHECK (bill_amount >= 0),
    CONSTRAINT fk_billing_visit FOREIGN KEY (visit_id)
      REFERENCES visit(visit_id)
      ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;


-- MySQL CHECK constraints cannot use non-deterministic CURRENT_DATE.
-- Triggers additionally reject future visit dates.
DELIMITER //
CREATE TRIGGER trg_visit_date_before_insert
BEFORE INSERT ON visit
FOR EACH ROW
BEGIN
    IF NEW.visit_date > CURRENT_DATE() THEN
        SIGNAL SQLSTATE '45000'
          SET MESSAGE_TEXT = 'Visit date cannot be in the future';
    END IF;
END//

CREATE TRIGGER trg_visit_date_before_update
BEFORE UPDATE ON visit
FOR EACH ROW
BEGIN
    IF NEW.visit_date > CURRENT_DATE() THEN
        SIGNAL SQLSTATE '45000'
          SET MESSAGE_TEXT = 'Visit date cannot be in the future';
    END IF;
END//
DELIMITER ;
