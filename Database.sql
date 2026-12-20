CREATE DATABASE HDCSE134_73;

USE HDCSE134_73;


create table Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

SELECT * from Department;



create table Instructor (
    Ins_ID INT PRIMARY KEY,
    F_Name VARCHAR(50),
    L_Name VARCHAR(50),
    Address VARCHAR(150),
    Email VARCHAR(100),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

SELECT * from Instructor;



create table Student (
    Student_ID INT PRIMARY KEY,
    F_Name VARCHAR(50),
    L_Name VARCHAR(50),
    Email VARCHAR(100),
    EntrolmentYear INT, 
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

SELECT * from Student;



CREATE TABLE Course (
    Course_ID VARCHAR(10) PRIMARY KEY,
    Title VARCHAR(100),
    Credits INT,
    Dept_ID INT,
    Ins_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID),
    FOREIGN KEY (Ins_ID) REFERENCES Instructor(Ins_ID)
);

SELECT * from Course;



CREATE TABLE Registration (
    Student_ID INT,
    Course_ID VARCHAR(10),
    Semester VARCHAR(10),
    PRIMARY KEY (Student_ID, Course_ID),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
);

SELECT * from Registration;



INSERT INTO Department (Dept_ID, Dept_Name) VALUES
(1,'Computer Science'),
(2,'Business'),
(3,'Engineering'),
(4,'Information Technology'),
(5,'Data Science'),
(6,'Law'),
(7,'Statistics'),
(8,'Chemistry'),
(9,'Management'),
(10,'Economics'),
(11,'Accounting'),
(12,'Mathematics'),
(13,'Physics'),
(14,'Biology'),
(15,'Sociology');


SELECT * from Department;



INSERT INTO Instructor (Ins_ID, F_Name, L_Name, Address, Email, Dept_ID) VALUES
(101, 'Vimal', 'Sirisena', 'Kalutara', 'vimal@uni.lk', 1), 
(102, 'Shalani', 'Silva', 'Kandy', 'shalani@uni.lk', 2),
(103, 'Saman', 'Fernando', 'Gampaha', 'saman@uni.lk', 3),
(104, 'Ruwan', 'Perera', 'Negombo', 'ruwan@uni.lk', 4),
(105, 'Ishani', 'Wijesinghe', 'Kurunegala', 'ishani@uni.lk', 5),
(106, 'Dilshan', 'Rathnayake', 'Matara', 'dilshan@uni.lk', 6),
(107, 'Chamoda', 'Gunawardena', 'Kegalle', 'chamoda@uni.lk', 7),
(108, 'Tharindu', 'Fonseka', 'Dehiwala', 'tharindu@uni.lk', 8),
(109, 'Malini', 'Jayasinghe', 'Colombo', 'malini@uni.lk', 9),
(110, 'Prasadi', 'De Silva', 'Rathmalana', 'prasadi@uni.lk', 10),
(111, 'Kalpani', 'Ekanayake', 'Dambulla', 'kalpani@uni.lk', 11),
(112, 'Chathura', 'Weerakkodi', 'Anuradhapura', 'chathura@uni.lk', 12),
(113, 'Sandali', 'Vijethunghe', 'Kegalle', 'sandali@uni.lk', 13),
(114, 'Lakmini', 'Abeysuriya', 'Panadura', 'lakmini@uni.lk', 14),
(115, 'Thilini', 'Samarathunghe', 'Colombo', 'thilini@uni.lk', 15);


SELECT * from Instructor;




INSERT INTO Student (Student_ID, F_Name, L_Name, Email, EntrolmentYear, Dept_ID) VALUES
(1001, 'Amandhi', 'Silva', 'amandhi@gmail.com', 2023, 1),
(1002, 'Kavin', 'Fernando', 'kavin@gmail.com', 2022, 2),
(1003, 'Rasindu', 'Bandara', 'rasindu@gmail.com', 2023, 3),
(1004, 'Sithmi', 'Jayawardena', 'sithmi@gmail.com', 2021, 4),
(1005, 'Nethmi', 'Abeywickrama', 'nethmi@gmail.com', 2024, 5),
(1006, 'Pasindu', 'Herath', 'pasindu@gmail.com', 2023, 6),
(1007, 'Dinuka', 'Kaluarachchi', 'dinuka@gmail.com', 2021, 7),
(1008, 'Dahami', 'Perera', 'dahami@gmail.com', 2022, 8),
(1009, 'Chamara', 'Wijesuriya', 'chamara@gmail.com', 2023, 9),
(1010, 'Tharuka', 'Madushan', 'tharuka@gmail.com', 2024, 10),
(1011, 'Ishan', 'Senanayake', 'ishan@gmail.com', 2021, 11),
(1012, 'Kasun', 'Rathnayake', 'kasun@gmail.com', 2023, 12),
(1013, 'Pavithra', 'Ekanayake', 'pavithra@gmail.com', 2022, 13),
(1014, 'Shehani', 'Gunasekara', 'shehani@gmail.com', 2025, 14),
(1015, 'Nimali', 'Samarawickrama', 'nimali@gmail.com', 2025, 15),
(1016, 'Isuru', 'Perera', 'isuru@gmail.com', 2022, 1),
(1017, 'Sanduni', 'Fernando', 'sanduni@gmail.com', 2023, 1),
(1018, 'Malith', 'Gunawardena', 'malith@gmail.com', 2021, 4),
(1019, 'Thilina', 'Jayasinghe', 'thilina@gmail.com', 2022, 5),
(1020, 'Hiruni', 'De Silva', 'hiruni@gmail.com', 2023, 1),
(1021, 'Naveen', 'Rajapaksha', 'naveen@gmail.com', 2024, 2),
(1022, 'Sachini', 'Herath', 'sachini@gmail.com', 2023, 1),
(1023, 'Dulanjali', 'Fernando', 'dulanjali@gmail.com', 2024, 3);


SELECT * from Student;




INSERT INTO Course (Course_ID, Title, Credits, Dept_ID, Ins_ID) VALUES
('CS101', 'Database Systems', 3, 1, 101),
('CS102', 'Programming Fundamentals', 4, 1, 103),
('BM101', 'Business Management', 3, 2, 102),
('EN101', 'Engineering Basics', 4, 3, 103),
('IT101', 'Web Development', 3, 4, 104),
('DS101', 'Data Analytics', 3, 5, 105),
('LW101', 'Business Law', 3, 6, 106),
('ST101', 'Probability and Statistics', 3, 7, 107),
('CH101', 'Organic Chemistry', 4, 8, 108),
('MG101', 'Principles of Management', 3, 9, 109),
('EC101', 'Micro Economics', 3, 10, 110),
('AC101', 'Financial Accounting', 3, 11, 111),
('MA101', 'Calculus and Analytics', 4, 12, 112),
('PH101', 'Mechanics', 4, 13, 113),
('BI101', 'Cell Biology', 3, 14, 114);


SELECT * from Course;




INSERT INTO Registration (Student_ID, Course_ID, Semester) VALUES
-- Semester 1
(1001, 'CS101', 'Y1S1'),
(1002, 'BM101', 'Y1S1'),
(1003, 'EN101', 'Y1S1'),
(1004, 'IT101', 'Y1S1'),
(1005, 'DS101', 'Y1S1'),
(1006, 'LW101', 'Y1S1'),
(1007, 'ST101', 'Y1S1'),
(1008, 'CH101', 'Y1S1'),
(1009, 'MG101', 'Y1S1'),
(1010, 'EC101', 'Y1S1'),
(1011, 'AC101', 'Y1S1'),
(1012, 'MA101', 'Y1S1'),

-- Semester 2
(1013, 'CS101', 'Y1S2'),
(1014, 'IT101', 'Y1S2'),
(1015, 'DS101', 'Y1S2'),
(1016, 'CS102', 'Y1S2'),
(1017, 'BM101', 'Y1S2'),
(1018, 'EN101', 'Y1S2'),
(1019, 'MG101', 'Y1S2'),
(1020, 'MA101', 'Y1S2'),
(1021, 'PH101', 'Y1S2'),
(1022, 'BI101', 'Y1S2'),
(1023, 'CS101', 'Y1S2');


SELECT * from Registration ;


SELECT
   Student.Student_ID,
   Student.F_Name,
   Student.L_Name,
   Student.Email,
   Student.EntrolmentYear
FROM Student
JOIN Department
ON Student.Dept_ID = Department.Dept_ID
WHERE Department.Dept_Name = 'Computer Science';

SELECT * from Student;



SELECT 
    Course.Course_ID,
    Course.Title,
    Instructor.F_Name,
    Instructor.L_Name
FROM Course
JOIN Instructor
ON Course.Ins_ID = Instructor.Ins_ID;

SELECT * from Course;



SELECT 
    Course.Course_ID,
    Course.Title,
    COUNT(Registration.Student_ID) AS Student_Count
FROM Course
JOIN Registration
ON Course.Course_ID = Registration.Course_ID
GROUP BY Course.Course_ID, Course.Title;

SELECT * from Course;




SELECT 
    Student.Student_ID,
    Student.F_Name,
    Student.L_Name
FROM Student
JOIN Registration 
    ON Student.Student_ID = Registration.Student_ID
WHERE Registration.Course_ID IN (
    SELECT Course_ID
    FROM Course
    WHERE Dept_ID = (
        SELECT Dept_ID
        FROM Department
        WHERE Dept_Name = 'Information Technology'
    )
)
GROUP BY 
    Student.Student_ID, 
    Student.F_Name, 
    Student.L_Name
HAVING COUNT(DISTINCT Registration.Course_ID) = (
    SELECT COUNT(*)
    FROM Course
    WHERE Dept_ID = (
        SELECT Dept_ID
        FROM Department
        WHERE Dept_Name = 'Information Technology'
    )
);




--------------------------------------------------------------------------------------------------------
---------------------------------------For Test Cases---------------------------------------------------



INSERT INTO Student 
(Student_ID, F_Name, L_Name, Email, EntrolmentYear, Dept_ID)
VALUES
(1505, 'Thilakshi', 'Bandara', 'thilakshi@gmail.com', 2024, 25);


INSERT INTO Registration
(Student_ID, Course_ID, Semester)
VALUES
(1001, 'CS101', 'Y1S1');


INSERT INTO Student
(Student_ID, F_Name, L_Name, Email, EntrolmentYear, Dept_ID)
VALUES
(2024, 'Kevin', 'Perera', 'kevinperera@gmail.com', 2025, 2);

SELECT * FROM Student WHERE Student_ID = 2024;



UPDATE Student
SET Email = 'kevin07@gmail.com'
WHERE Student_ID = 2024;

SELECT Student_ID, Email
FROM Student
WHERE Student_ID = 2024;



DELETE FROM Student
WHERE Student_ID = 2024;

SELECT * FROM Student WHERE Student_ID = 2024;



EXEC sp_rename 'Instructor', 'Lecturer';

SELECT * FROM Lecturer;

SELECT name FROM sys.tables;



SELECT Student_ID, F_Name, L_Name
FROM Student
WHERE Dept_ID = (
    SELECT Dept_ID 
    FROM Department 
    WHERE Dept_Name = 'Management'
);




ALTER TABLE Student
ADD Age INT;

SELECT * FROM Student;



SELECT Student_ID, F_Name, L_Name
FROM Student
WHERE F_Name LIKE 'S______';

-- Updated SQL language statistics
