-- DAY 10 - SET 3: HOSPITAL BED CAPACITY CONTROL
-- Run this file first. It creates the database, tables, sample data and triggers.

CREATE DATABASE IF NOT EXISTS day10_hospital;
USE day10_hospital;

DROP TRIGGER IF EXISTS trg_admission_before_insert;
DROP TRIGGER IF EXISTS trg_admission_after_insert;
DROP TRIGGER IF EXISTS trg_admission_after_update;
DROP TRIGGER IF EXISTS trg_admission_after_delete;
DROP TABLE IF EXISTS admission_audit;
DROP TABLE IF EXISTS admissions;
DROP TABLE IF EXISTS wards;

CREATE TABLE wards (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(100) NOT NULL,
    capacity INT NOT NULL,
    occupied_beds INT NOT NULL DEFAULT 0,
    CHECK (capacity >= 0),
    CHECK (occupied_beds >= 0),
    CHECK (occupied_beds <= capacity)
) ENGINE=InnoDB;

CREATE TABLE admissions (
    admission_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    ward_id INT NOT NULL,
    admission_status ENUM('ADMITTED', 'DISCHARGED') NOT NULL DEFAULT 'ADMITTED',
    admitted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_admission_ward
        FOREIGN KEY (ward_id) REFERENCES wards(ward_id)
) ENGINE=InnoDB;

CREATE TABLE admission_audit (
    audit_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    admission_id BIGINT NOT NULL,
    action_type ENUM('INSERT', 'UPDATE', 'DELETE') NOT NULL,
    old_ward_id INT NULL,
    new_ward_id INT NULL,
    old_status VARCHAR(20) NULL,
    new_status VARCHAR(20) NULL,
    changed_by VARCHAR(288) NOT NULL,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO wards (ward_id, ward_name, capacity, occupied_beds) VALUES
(1, 'General Ward', 3, 0),
(2, 'ICU', 2, 0);

DELIMITER $$

CREATE TRIGGER trg_admission_before_insert
BEFORE INSERT ON admissions
FOR EACH ROW
BEGIN
    DECLARE v_capacity INT;
    DECLARE v_occupied INT;

    IF NEW.admission_status = 'ADMITTED' THEN
        SELECT capacity, occupied_beds
        INTO v_capacity, v_occupied
        FROM wards
        WHERE ward_id = NEW.ward_id;

        IF v_occupied >= v_capacity THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Admission rejected: the selected ward is full';
        END IF;
    END IF;
END$$

CREATE TRIGGER trg_admission_after_insert
AFTER INSERT ON admissions
FOR EACH ROW
BEGIN
    IF NEW.admission_status = 'ADMITTED' THEN
        UPDATE wards
        SET occupied_beds = occupied_beds + 1
        WHERE ward_id = NEW.ward_id;
    END IF;

    INSERT INTO admission_audit
        (admission_id, action_type, new_ward_id, new_status, changed_by)
    VALUES
        (NEW.admission_id, 'INSERT', NEW.ward_id, NEW.admission_status, CURRENT_USER());
END$$

CREATE TRIGGER trg_admission_after_update
AFTER UPDATE ON admissions
FOR EACH ROW
BEGIN
    IF OLD.admission_status = 'ADMITTED' AND
       (NEW.admission_status <> 'ADMITTED' OR NEW.ward_id <> OLD.ward_id) THEN
        UPDATE wards
        SET occupied_beds = occupied_beds - 1
        WHERE ward_id = OLD.ward_id;
    END IF;

    IF NEW.admission_status = 'ADMITTED' AND
       (OLD.admission_status <> 'ADMITTED' OR NEW.ward_id <> OLD.ward_id) THEN
        UPDATE wards
        SET occupied_beds = occupied_beds + 1
        WHERE ward_id = NEW.ward_id;
    END IF;

    INSERT INTO admission_audit
        (admission_id, action_type, old_ward_id, new_ward_id,
         old_status, new_status, changed_by)
    VALUES
        (NEW.admission_id, 'UPDATE', OLD.ward_id, NEW.ward_id,
         OLD.admission_status, NEW.admission_status, CURRENT_USER());
END$$

CREATE TRIGGER trg_admission_after_delete
AFTER DELETE ON admissions
FOR EACH ROW
BEGIN
    IF OLD.admission_status = 'ADMITTED' THEN
        UPDATE wards
        SET occupied_beds = occupied_beds - 1
        WHERE ward_id = OLD.ward_id;
    END IF;

    INSERT INTO admission_audit
        (admission_id, action_type, old_ward_id, old_status, changed_by)
    VALUES
        (OLD.admission_id, 'DELETE', OLD.ward_id, OLD.admission_status, CURRENT_USER());
END$$

DELIMITER ;

-- Verify setup.
SELECT * FROM wards;
SHOW TRIGGERS;
