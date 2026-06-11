-- Topic: INNER, LEFT, RIGHT, FULL, and NATURAL JOINS

-- 1. Create Base Tables
CREATE TABLE Student_Info (
    ROLL_NO INT PRIMARY KEY,
    Name VARCHAR(50),
    Address VARCHAR(50),
    Age INT
);

CREATE TABLE StudentCourse (
    COURSE_ID INT,
    ROLL_NO INT
);

-- 2. Insert Data
INSERT INTO Student_Info VALUES (1, 'Liam', 'London', 18);
INSERT INTO Student_Info VALUES (2, 'Sofia', 'Berlin', 19);
INSERT INTO Student_Info VALUES (3, 'Mateo', 'Madrid', 20);

INSERT INTO StudentCourse VALUES (1, 1);
INSERT INTO StudentCourse VALUES (2, 2);
INSERT INTO StudentCourse VALUES (3, 3);
INSERT INTO StudentCourse VALUES (6, 7); -- No matching roll_no in Student_Info

-- 3. INNER JOIN
SELECT StudentCourse.COURSE_ID, Student_Info.Name, Student_Info.Age
FROM Student_Info
INNER JOIN StudentCourse ON Student_Info.ROLL_NO = StudentCourse.ROLL_NO;

-- 4. LEFT JOIN
SELECT Student_Info.Name, StudentCourse.COURSE_ID
FROM Student_Info
LEFT JOIN StudentCourse ON StudentCourse.ROLL_NO = Student_Info.ROLL_NO;

-- 5. RIGHT JOIN
SELECT Student_Info.Name, StudentCourse.COURSE_ID
FROM Student_Info
RIGHT JOIN StudentCourse ON StudentCourse.ROLL_NO = Student_Info.ROLL_NO;

-- 6. FULL JOIN
SELECT Student_Info.Name, StudentCourse.COURSE_ID
FROM Student_Info
FULL JOIN StudentCourse ON StudentCourse.ROLL_NO = Student_Info.ROLL_NO;
