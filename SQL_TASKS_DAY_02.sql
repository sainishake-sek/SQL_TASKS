CREATE DATABASE Day2_Practice;
USE Day2_Practice;

CREATE TABLE Students (
    RollNo INT,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(30),
    Marks INT
);

INSERT INTO Students VALUES
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);

SELECT * FROM Students;
SELECT DISTINCT Department
FROM Students;
SELECT * 
FROM Students
ORDER BY Age ASC;
SELECT Name,Marks 
FROM Students
ORDER BY Marks DESC;
SELECT * FROM Students LIMIT 3;
SELECT Name FROM Students
WHERE Age>18;
SELECT COUNT(Department) FROM Students;
SELECT Department, COUNT(*) AS TotalStudents
FROM Students
GROUP BY Department
HAVING COUNT(*) > 1;
SELECT COUNT(Name) FROM Students;
SELECT SUM(Marks) FROM Students;
SELECT AVG(Marks) FROM Students;
SELECT MAX(Marks) FROM Students;
SELECT MIN(Marks) FROM Students;
SELECT MAX(Marks) AS Max_marks,
       MIN(Marks) AS Min_marks
 FROM Students;    