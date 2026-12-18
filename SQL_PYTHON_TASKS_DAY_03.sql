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
 CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);
SELECT DATABASE();
CREATE TABLE StudentDetails (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);
INSERT INTO Departments (DeptID, DeptName)
VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'IT');
INSERT INTO StudentDetails (RollNo, Name, DeptID)
VALUES
(101, 'Arun', 1),
(102, 'Priya', 2),
(103, 'Kavin', 3);
INSERT INTO StudentDetails
VALUES (101, 'Ravi', 2);
INSERT INTO StudentDetails
VALUES (104, 'Divya', 5);
SELECT Name FROM Students 
WHERE Name LIKE "%R";
SELECT Name FROM Students 
WHERE Name LIKE "_%a";
SELECT Department FROM Students
WHERE Department IN ('CSE','IT');
SELECT Name FROM Students 
WHERE Age=18 AND Department='CSE';
SELECT Name FROM Students 
WHERE Department='ECE' OR Department='IT';
SELECT Name FROM Students 
WHERE NOT Marks = 92;
SELECT Name FROM Students 
WHERE Name LIKE "%a";
SELECT Name FROM Students 
WHERE Marks BETWEEN 75 AND 90;
SELECT Name FROM Students 
WHERE Department IN('CSE','ECE','IT');
SELECT Name,
CASE 
WHEN Marks>=40 THEN 'pass'
ELSE 'FAIL'
END AS Name
FROM Students;
SELECT Name FROM Students
WHERE Name LIKE "&av&"; 
