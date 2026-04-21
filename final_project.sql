-- CREATE DATABASE
CREATE DATABASE UniversityDB;
USE UniversityDB;

-- 1. DEPARTMENTS TABLE
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics'),
(4, 'Commerce'),
(5, 'Biology'),
(6, 'English'),
(7, 'History'),
(8, 'Economics'),
(9, 'Statistics'),
(10, 'IT');

-- 2. STUDENTS TABLE
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

INSERT INTO Students VALUES
(1,'John','Doe','john@email.com','2000-01-15','2022-08-01'),
(2,'Jane','Smith','jane@email.com','1999-05-25','2021-08-01'),
(3,'Raj','Patel','raj@email.com','2001-03-10','2023-07-01'),
(4,'Amit','Shah','amit@email.com','2000-07-21','2020-06-15'),
(5,'Neha','Mehta','neha@email.com','2002-02-14','2022-01-10'),
(6,'Kiran','Desai','kiran@email.com','2001-09-09','2023-03-12'),
(7,'Pooja','Rana','pooja@email.com','1998-11-11','2019-07-20'),
(8,'Arjun','Kapoor','arjun@email.com','2000-12-05','2021-09-01'),
(9,'Simran','Kaur','simran@email.com','2002-06-30','2023-02-02'),
(10,'Vikas','Yadav','vikas@email.com','1999-04-18','2020-08-15');

-- 3. COURSES TABLE
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Courses VALUES
(101,'Introduction to SQL',1,3),
(102,'Data Structures',1,4),
(103,'Calculus',2,4),
(104,'Linear Algebra',2,3),
(105,'Physics Basics',3,3),
(106,'Accounting',4,4),
(107,'Biology 101',5,3),
(108,'English Literature',6,3),
(109,'Microeconomics',8,3),
(110,'Statistics I',9,4);

-- 4. INSTRUCTORS TABLE
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Instructors VALUES
(1,'Alice','Johnson','alice@univ.com',1,60000),
(2,'Bob','Lee','bob@univ.com',2,55000),
(3,'David','Miller','david@univ.com',1,75000),
(4,'Sara','Khan','sara@univ.com',3,50000),
(5,'Tom','Brown','tom@univ.com',4,45000),
(6,'Nina','Singh','nina@univ.com',5,48000),
(7,'Rahul','Verma','rahul@univ.com',6,47000),
(8,'Priya','Das','priya@univ.com',8,52000),
(9,'Sunil','Joshi','sunil@univ.com',9,51000),
(10,'Meena','Iyer','meena@univ.com',1,80000);

-- 5. ENROLLMENTS TABLE
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Enrollments VALUES
(1,1,101,'2022-08-01'),
(2,2,102,'2021-08-01'),
(3,3,101,'2023-07-01'),
(4,4,102,'2020-06-15'),
(5,5,103,'2022-01-10'),
(6,6,101,'2023-03-12'),
(7,7,104,'2019-07-20'),
(8,8,102,'2021-09-01'),
(9,9,101,'2023-02-02'),
(10,10,105,'2020-08-15');

-- QUERIES
-- 1. CRUD (Example)
SELECT * FROM Students;
UPDATE Students SET Email='updated@email.com' WHERE StudentID=1;
DELETE FROM Students WHERE StudentID=10;

-- 2. Students enrolled after 2022
SELECT * FROM Students
WHERE EnrollmentDate > '2022-01-01';

-- 3. Courses in Mathematics (limit 5)
SELECT * FROM Courses
WHERE DepartmentID = 2
LIMIT 5;

-- 4. Students count per course (>5)
SELECT CourseID, COUNT(StudentID) AS TotalStudents
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;

-- 5. Students in BOTH SQL & Data Structures
SELECT StudentID
FROM Enrollments
WHERE CourseID IN (101,102)
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID)=2;

-- 6. Students in EITHER course
SELECT DISTINCT StudentID
FROM Enrollments
WHERE CourseID IN (101,102);

-- 7. Average credits
SELECT AVG(Credits) AS AvgCredits FROM Courses;

-- 8. Max salary in CS department
SELECT MAX(Salary)
FROM Instructors
WHERE DepartmentID=1;

-- 9. Students per department
SELECT d.DepartmentName, COUNT(e.StudentID)
FROM Departments d
JOIN Courses c ON d.DepartmentID=c.DepartmentID
JOIN Enrollments e ON c.CourseID=e.CourseID
GROUP BY d.DepartmentName;

-- 10. INNER JOIN
SELECT s.FirstName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID=e.StudentID
INNER JOIN Courses c ON e.CourseID=c.CourseID;

-- 11. LEFT JOIN
SELECT s.FirstName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID=e.StudentID
LEFT JOIN Courses c ON e.CourseID=c.CourseID;

-- 12. Subquery (>10 students)
SELECT * FROM Students
WHERE StudentID IN (
    SELECT StudentID FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);

-- 13. Extract year
SELECT StudentID, YEAR(EnrollmentDate) AS Year
FROM Students;

-- 14. Concatenate instructor name
SELECT CONCAT(FirstName,' ',LastName) AS FullName
FROM Instructors;

-- 15. Running total
SELECT CourseID,
COUNT(StudentID) OVER (ORDER BY CourseID) AS RunningTotal
FROM Enrollments;

-- 16. Senior / Junior
SELECT StudentID,
CASE 
    WHEN TIMESTAMPDIFF(YEAR, EnrollmentDate, CURDATE()) > 4 
    THEN 'Senior'
    ELSE 'Junior'
END AS Status
FROM Students;