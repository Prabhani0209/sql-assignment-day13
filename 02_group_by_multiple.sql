-- Topic: Single & Multiple Column Grouping

-- 1. Create Student Table
CREATE TABLE Student (
    name VARCHAR(50),
    year INT,
    subject VARCHAR(50)
);

-- 2. Insert Sample Data
INSERT INTO Student VALUES ('Avery', 1, 'Mathematics');
INSERT INTO Student VALUES ('Elijah', 2, 'English');
INSERT INTO Student VALUES ('Harper', 3, 'Science');
INSERT INTO Student VALUES ('James', 1, 'Mathematics');
INSERT INTO Student VALUES ('Charlotte', 2, 'English');
INSERT INTO Student VALUES ('Benjamin', 3, 'Science');

-- 3. Query: Group By Single Column (Subject Count)
SELECT subject, COUNT(*) AS Student_Count
FROM Student
GROUP BY subject;

-- 4. Query: Group By Multiple Columns (Subject and Year)
SELECT subject, year, COUNT(*) AS Group_Count
FROM Student
GROUP BY subject, year;
