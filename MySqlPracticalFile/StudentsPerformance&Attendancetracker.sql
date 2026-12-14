DROP DATABASE IF EXISTS SPAT;
CREATE DATABASE SPAT;
USE SPAT;

-- 1. Departments (Master table)
CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL
);

-- 2. Students
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    gender VARCHAR(10),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    address VARCHAR(100),
    admission_date DATE,
    department_id INT,
    CONSTRAINT fk_students_department
        FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- 3. Faculty
CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    department_id INT,
    CONSTRAINT fk_faculty_department
        FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- 4. Courses
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    faculty_id INT,
    CONSTRAINT fk_courses_faculty
        FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id)
);

-- 5. Enrollments
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES Students(student_id),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 6. Attendance
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    attendance_date DATE,
    status VARCHAR(10),
    CONSTRAINT fk_attendance_student
        FOREIGN KEY (student_id) REFERENCES Students(student_id),
    CONSTRAINT fk_attendance_course
        FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 7. Grades
CREATE TABLE Grades (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    marks_obtained INT,
    grade VARCHAR(100),
    CONSTRAINT fk_grades_student
        FOREIGN KEY (student_id) REFERENCES Students(student_id),
    CONSTRAINT fk_grades_course
        FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
USE SPAT;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE Grades;
TRUNCATE TABLE Attendance;
TRUNCATE TABLE Enrollment;
TRUNCATE TABLE Courses;
TRUNCATE TABLE Faculty;
TRUNCATE TABLE Students;
TRUNCATE TABLE Departments;
SET FOREIGN_KEY_CHECKS = 1;

ALTER TABLE Students MODIFY gender VARCHAR(1), MODIFY phone_number VARCHAR(15);
ALTER TABLE Faculty MODIFY phone_number VARCHAR(15);

INSERT INTO Departments (department_id, department_name) VALUES
(1, 'Computer Science'), (2, 'Data Science & AI'), (3, 'Mathematics'), (4, 'Electronics'),
(5, 'Management'), (6, 'Physics'), (7, 'Information Technology'), (8, 'Commerce'),
(9, 'Statistics'), (10, 'Mechanical');

INSERT INTO Faculty (faculty_id, name, email, phone_number, department_id)
SELECT 100 + n, CONCAT('Faculty ', n), CONCAT('faculty', n, '@college.edu'), CONCAT('98', LPAD(10000000 + n, 8, '0')), ((n - 1) % 10) + 1
FROM nums WHERE n <= 60;

INSERT INTO Courses (course_id, course_name, faculty_id)
SELECT 200 + n, CONCAT('Course ', n), 100 + (((n - 1) % 60) + 1)
FROM nums WHERE n <= 60;

INSERT INTO Students (student_id, name, dob, gender, email, phone_number, address, admission_date, department_id)
SELECT
    n, CONCAT('Student ', n), DATE_ADD('2001-01-01', INTERVAL (n % 1800) DAY),
    CASE n % 2 WHEN 0 THEN 'M' ELSE 'F' END,
    CONCAT('student', n, '@student.edu'), CONCAT('91', LPAD(20000000 + n, 8, '0')),
    CONCAT('City ', ((n - 1) % 25) + 1), DATE_ADD('2025-06-01', INTERVAL (n % 365) DAY),
    ((n - 1) % 10) + 1
FROM nums WHERE n <= 5000;

INSERT INTO Enrollment (enrollment_id, student_id, course_id, enrollment_date)
SELECT n, ((n - 1) % 5000) + 1, 200 + (((n - 1) % 60) + 1), DATE_ADD('2026-01-01', INTERVAL (n % 180) DAY)
FROM nums WHERE n <= 6500;

INSERT INTO Attendance (attendence_id, student_id, course_id, attendence_date, status)
SELECT
    n, ((n - 1) % 5000) + 1, 200 + (((n - 1) % 60) + 1),
    DATE_ADD('2026-02-01', INTERVAL (n % 150) DAY),
    CASE n % 5 WHEN 0 THEN 'Absent' WHEN 1 THEN 'Late' ELSE 'Present' END
FROM nums WHERE n <= 10000;

INSERT INTO Grades (grade_id, student_id, course_id, marks_obtained, grade)
SELECT
    n, ((n - 1) % 5000) + 1, 200 + (((n - 1) % 60) + 1),
    35 + ((n * 7) % 66),
    CASE
        WHEN (35 + ((n * 7) % 66)) >= 90 THEN 'A+'
        WHEN (35 + ((n * 7) % 66)) >= 80 THEN 'A'
        WHEN (35 + ((n * 7) % 66)) >= 70 THEN 'B'
        WHEN (35 + ((n * 7) % 66)) >= 55 THEN 'C'
        WHEN (35 + ((n * 7) % 66)) >= 40 THEN 'D'
        ELSE 'F'
    END
FROM nums WHERE n <= 7500;
