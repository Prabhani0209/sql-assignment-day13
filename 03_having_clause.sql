-- Topic: Filtering Grouped Data using HAVING

-- 1. Create Advanced Employees Table
CREATE TABLE Employees_Advanced (
    emp_no INT PRIMARY KEY,
    name VARCHAR(50),
    sal DECIMAL(10,2),
    age INT,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Experience INT
);

-- 2. Insert Sample Data
INSERT INTO Employees_Advanced VALUES (1, 'Liam', 50000, 25, 'Male', 'Finance', 7);
INSERT INTO Employees_Advanced VALUES (2, 'Emma', 60000.50, 30, 'Female', 'IT', 2);
INSERT INTO Employees_Advanced VALUES (3, 'Noah', 75000.75, 35, 'Male', 'Sales', 5);
INSERT INTO Employees_Advanced VALUES (4, 'Olivia', 45000.25, 28, 'Female', 'Marketing', 4);
INSERT INTO Employees_Advanced VALUES (5, 'Sophia', 50000, 27, 'Female', 'IT', 3);

-- 3. Query: Filter by Total Salary per Age Group (> 50,000)
SELECT age, SUM(sal) AS Total_Salary 
FROM Employees_Advanced
GROUP BY age
HAVING SUM(sal) > 50000;

-- 4. Query: Filter by Average Salary (> 60,000)
SELECT age, AVG(sal) AS Average_Salary
FROM Employees_Advanced
GROUP BY age
HAVING AVG(sal) > 60000;

-- 5. Query: Filter Table as Single Group (Total Salary)
SELECT SUM(sal) AS Total_Salary
FROM Employees_Advanced
HAVING SUM(sal) >= 250000;
