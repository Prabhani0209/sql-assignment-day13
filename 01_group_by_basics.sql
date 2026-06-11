-- Topic: Basic GROUP BY with Aggregate Functions

-- Reset tables if they already exist
DROP TABLE IF EXISTS Employees;

-- 1. Create Employees Table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(50),
    Salary INT
);

-- 2. Insert Sample Data
INSERT INTO Employees VALUES (1, 'John Smith', 'HR', 45000);
INSERT INTO Employees VALUES (2, 'Emma Brown', 'IT', 60000);
INSERT INTO Employees VALUES (3, 'David Lee', 'Sales', 52000);
INSERT INTO Employees VALUES (4, 'James Brown', 'IT', 58000);

-- 3. Query: Total Salary by Department
SELECT Department, SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Department;
