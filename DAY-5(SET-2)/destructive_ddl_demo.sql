-- CAUTION: Test-only database. Do not change this to a real bank database.
CREATE DATABASE IF NOT EXISTS bank_ddl_test;
USE bank_ddl_test;

DROP TABLE IF EXISTS ddl_test;
CREATE TABLE ddl_test (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    note VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

-- DELETE: rows removed; AUTO_INCREMENT generally remains at its next value.
INSERT INTO ddl_test(note) VALUES ('first'),('second');
SELECT * FROM ddl_test;
START TRANSACTION;
DELETE FROM ddl_test;
SELECT * FROM ddl_test;
ROLLBACK;
-- The DELETE is rolled back because it is transactional DML.
SELECT * FROM ddl_test;

DELETE FROM ddl_test;
INSERT INTO ddl_test(note) VALUES ('after delete');
SELECT * FROM ddl_test; -- id is normally 3, not reset to 1.

-- TRUNCATE: removes all rows, resets AUTO_INCREMENT, implicit commit.
TRUNCATE TABLE ddl_test;
INSERT INTO ddl_test(note) VALUES ('after truncate');
SELECT * FROM ddl_test; -- id restarts at 1.

-- DROP: removes table definition and data; cannot be rolled back.
DROP TABLE ddl_test;
SHOW TABLES;
-- Recreate to show that a new table starts its AUTO_INCREMENT sequence again.
CREATE TABLE ddl_test (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    note VARCHAR(50) NOT NULL
) ENGINE=InnoDB;
INSERT INTO ddl_test(note) VALUES ('after recreate');
SELECT * FROM ddl_test; -- id starts at 1.
