CREATE DATABASE WorkHubDB;

USE WorkHubDB;

SHOW DATABASES;

USE WorkHubDB;

CREATE TABLE Plant (
    PlantID INT AUTO_INCREMENT PRIMARY KEY,
    PlantName VARCHAR(100),
    City VARCHAR(50)
);
DESCRIBE Plant;

CREATE TABLE Department (
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    DepartmentName VARCHAR(100),
    PlantID INT,
    FOREIGN KEY (PlantID) REFERENCES Plant(PlantID)
);
DESCRIBE Department;

CREATE TABLE Employee (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    DepartmentID INT,
    ManagerID INT,
    HireDate DATE,
    Salary DECIMAL(12,2) CHECK (Salary >= 0),
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID),
    FOREIGN KEY (ManagerID) REFERENCES Employee(EmployeeID)
);
DESCRIBE Employee;

CREATE TABLE LeaveRequest (
    LeaveID INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID INT,
    LeaveType VARCHAR(30),
    StartDate DATE,
    EndDate DATE,
    Status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);
DESCRIBE LeaveRequest;

CREATE TABLE Timesheet (
    TimesheetID INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID INT,
    WorkDate DATE,
    HoursWorked DECIMAL(4,2) CHECK (HoursWorked >= 0),
    OvertimeHours DECIMAL(4,2) DEFAULT 0,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);
DESCRIBE Timesheet;

CREATE TABLE PerformanceReview (
    ReviewID INT AUTO_INCREMENT PRIMARY KEY,
    EmployeeID INT,
    ReviewerID INT,
    ReviewDate DATE,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Comments VARCHAR(500),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (ReviewerID) REFERENCES Employee(EmployeeID)
);
DESCRIBE PerformanceReview;
SHOW tables;

INSERT INTO Plant (PlantName, City) VALUES
('Main Manufacturing Plant', 'Chennai'),
('Automobile Plant', 'Coimbatore'),
('Steel Production Plant', 'Salem'),
('Assembly Plant', 'Bangalore'),
('Electronics Plant', 'Hyderabad'),
('Textile Plant', 'Tiruppur'),
('Chemical Plant', 'Mumbai'),
('Engineering Plant', 'Pune'),
('Packaging Plant', 'Delhi'),
('Research Plant', 'Kochi');

SELECT * FROM PLANT;

INSERT INTO Department (DepartmentName, PlantID) VALUES
('Human Resources', 1),
('Finance', 2),
('Production', 3),
('Quality Control', 4),
('Information Technology', 5),
('Maintenance', 6),
('Logistics', 7),
('Engineering', 8),
('Administration', 9),
('Research and Development', 10);
SELECT * FROM DEPARTMENT;

INSERT INTO Employee
(EmployeeID, FirstName, LastName, Email, DepartmentID, ManagerID, HireDate, Salary)
VALUES
(1, 'Arun', 'Kumar', 'arun@workhub.com', 1, NULL, '2020-01-15', 75000.00);

INSERT INTO Employee
(EmployeeID, FirstName, LastName, Email, DepartmentID, ManagerID, HireDate, Salary)
VALUES
(2, 'Ravi', 'Sharma', 'ravi@workhub.com', 2, 1, '2021-03-10', 45000.00),
(3, 'Priya', 'Devi', 'priya@workhub.com', 3, 1, '2022-05-20', 50000.00),
(4, 'Karthik', 'Rajan', 'karthik@workhub.com', 4, 1, '2021-07-12', 48000.00),
(5, 'Sneha', 'Patel', 'sneha@workhub.com', 5, 1, '2023-02-18', 42000.00),
(6, 'Vijay', 'Kumar', 'vijay@workhub.com', 6, 1, '2022-09-25', 46000.00),
(7, 'Meena', 'Ravi', 'meena@workhub.com', 7, 1, '2023-04-11', 40000.00),
(8, 'Suresh', 'Babu', 'suresh@workhub.com', 8, 1, '2021-11-05', 55000.00),
(9, 'Divya', 'Mohan', 'divya@workhub.com', 9, 1, '2022-06-14', 43000.00),
(10, 'Ajay', 'Kumar', 'ajay@workhub.com', 10, 1, '2023-08-19', 41000.00);

select * FROM Employee;

INSERT INTO LeaveRequest
(EmployeeID, LeaveType, StartDate, EndDate, Status)
VALUES
(1, 'Casual', '2026-01-05', '2026-01-06', 'Approved'),
(2, 'Sick', '2026-01-10', '2026-01-11', 'Pending'),
(3, 'Annual', '2026-01-15', '2026-01-17', 'Approved'),
(4, 'Casual', '2026-02-01', '2026-02-02', 'Rejected'),
(5, 'Sick', '2026-02-05', '2026-02-06', 'Approved'),
(6, 'Annual', '2026-02-10', '2026-02-12', 'Pending'),
(7, 'Casual', '2026-03-01', '2026-03-02', 'Approved'),
(8, 'Sick', '2026-03-05', '2026-03-06', 'Pending'),
(9, 'Annual', '2026-03-10', '2026-03-12', 'Approved'),
(10, 'Casual', '2026-03-15', '2026-03-16', 'Pending');
SELECT * FROM LeaveRequest;

USE WorkHubDB;

INSERT INTO Timesheet
(EmployeeID, WorkDate, HoursWorked, OvertimeHours)
WITH RECURSIVE nums AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM nums WHERE n < 200
)
SELECT
    MOD(n - 1, 10) + 1,
    DATE_ADD('2026-01-01', INTERVAL FLOOR((n - 1) / 10) DAY),
    8.00,
    CASE WHEN MOD(n, 5) = 0 THEN 2.00 ELSE 0.00 END
FROM nums;

SELECT COUNT(*) AS TotalTimesheetRecords
FROM Timesheet;

USE WorkHubDB;

INSERT INTO PerformanceReview
(EmployeeID, ReviewerID, ReviewDate, Rating, Comments)
VALUES
(1, 2, '2026-01-15', 5, 'Excellent leadership and performance'),
(2, 1, '2026-01-16', 4, 'Good performance and teamwork'),
(3, 1, '2026-01-17', 5, 'Outstanding work quality'),
(4, 1, '2026-01-18', 4, 'Consistent performance'),
(5, 1, '2026-01-19', 3, 'Meets expected performance'),
(6, 1, '2026-01-20', 4, 'Good technical skills'),
(7, 1, '2026-01-21', 5, 'Excellent contribution'),
(8, 1, '2026-01-22', 4, 'Very good performance'),
(9, 1, '2026-01-23', 3, 'Needs some improvement'),
(10, 1, '2026-01-24', 4, 'Good overall performance');

SELECT * FROM PerformanceReview;

USE WorkHubDB;

SELECT 'Plant' AS TableName, COUNT(*) AS TotalRecords FROM Plant
UNION ALL
SELECT 'Department', COUNT(*) FROM Department
UNION ALL
SELECT 'Employee', COUNT(*) FROM Employee
UNION ALL
SELECT 'LeaveRequest', COUNT(*) FROM LeaveRequest
UNION ALL
SELECT 'Timesheet', COUNT(*) FROM Timesheet
UNION ALL
SELECT 'PerformanceReview', COUNT(*) FROM PerformanceReview;