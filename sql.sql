CREATE TABLE IF NOT EXISTS Students(
    student_id TEXT PRIMARY KEY,
    student_name TEXT,
    class TEXT,
    city TEXT
);

INSERT INTO Students(student_id, student_name, class, city)
VALUES
("S101", "Aarav Sharma", "10A", "Delhi"),
("S102", "Meera Kapoor", "9B", "Mumbai"),
("S103", "Rohan Verma", "10A", "Chennai"),
("S104", "Ananya Singh", "8C", "Kolkata"),
("S105", "Kabir Mehta", "9B", "Delhi");

CREATE TABLE IF NOT EXISTS Teachers(
    teacher_id TEXT PRIMARY KEY,
    teacher_name TEXT,
    subject TEXT,
    city TEXT
);

INSERT INTO Teachers(teacher_id, teacher_name, subject, city)
VALUES
("T201", "Raj Malhotra", "Mathematics", "Delhi"),
("T202", "Pooja Nair", "Science", "Mumbai"),
("T203", "Vikram Rao", "English", "Chennai"),
("T204", "Sneha Das", "History", "Kolkata");

CREATE TABLE IF NOT EXISTS Exams(
    exam_id TEXT PRIMARY KEY,
    student_id TEXT,
    teacher_id TEXT,
    subject TEXT,
    marks TEXT,
    exam_date TEXT
);

INSERT INTO Exams(exam_id, student_id, teacher_id, subject, marks, exam_date)
VALUES
("E301", "S101", "T201", "Mathematics", "88", "2026-04-10"),
("E302", "S102", "T202", "Science", "91", "2026-04-11"),
("E303", "S103", "T203", "English", "76", "2026-04-12"),
("E304", "S104", "T204", "History", "84", "2026-04-13"),
("E305", "S105", "T201", "Mathematics", "95", "2026-04-14");

-- Queries

-- Matching students and teachers by city
SELECT Students.student_name, Teachers.teacher_name, Teachers.city
FROM Students
JOIN Teachers ON Students.city = Teachers.city;

-- Linking exams with students
SELECT Exams.exam_id, Students.student_name, Exams.subject, Exams.marks
FROM Exams
JOIN Students ON Exams.student_id = Students.student_id;

-- Fetching exams with teacher names
SELECT Exams.exam_id, Teachers.teacher_name, Exams.subject
FROM Exams
JOIN Teachers ON Exams.teacher_id = Teachers.teacher_id;

-- Students scoring above 80
SELECT Students.student_name, Exams.subject, Exams.marks
FROM Exams
JOIN Students ON Exams.student_id = Students.student_id
WHERE Exams.marks > 80;

-- Students and teachers from different cities
SELECT Students.student_name, Teachers.teacher_name
FROM Exams
JOIN Students ON Exams.student_id = Students.student_id
JOIN Teachers ON Exams.teacher_id = Teachers.teacher_id
WHERE Students.city <> Teachers.city;

-- Exams conducted on a specific date
SELECT *
FROM Exams
WHERE exam_date = '2026-04-10';

-- Average marks of all students
SELECT AVG(marks) AS "Average Marks"
FROM Exams;

-- Highest marks scored
SELECT MAX(marks) AS "Highest Marks"
FROM Exams;