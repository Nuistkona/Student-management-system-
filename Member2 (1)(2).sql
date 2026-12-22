-- STUDENT MANAGEMENT SYSTEM - Member 2
-- Run after Member 1's script on a fresh copy of the database.
-- Existing Member 1 tables and their sample IDs must be present.
-- This script creates only Member 2's four tables; no DROP or ALTER.
-- Do not rerun INSERTs on the already populated database.
USE student_management_system;

CREATE TABLE classrooms (
    classroom_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(20) NOT NULL,
    building VARCHAR(100) NOT NULL,
    capacity INT NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    semester VARCHAR(20) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE results (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    assessment_name VARCHAR(100) NOT NULL,
    marks DECIMAL(5,2) NOT NULL,
    max_marks DECIMAL(5,2) NOT NULL,
    result_date DATE NOT NULL,
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);

CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    attendance_status VARCHAR(20) NOT NULL,
    remarks VARCHAR(255),
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);

INSERT INTO classrooms
(classroom_id, room_number, building, capacity)
VALUES
(1, 'A101', 'Building A', 40),
(2, 'A102', 'Building A', 50),
(3, 'B201', 'Building B', 45),
(4, 'C301', 'Building C', 60),
(5, 'D101', 'Building D', 35);

INSERT INTO enrollments
(enrollment_id, student_id, course_id, semester)
VALUES
(1, 1, 1, 'Fall 2025'),
(2, 1, 2, 'Fall 2025'),
(3, 2, 1, 'Fall 2025'),
(4, 3, 3, 'Fall 2025'),
(5, 4, 4, 'Fall 2025'),
(6, 5, 5, 'Fall 2025');

INSERT INTO results
(result_id, enrollment_id, assessment_name, marks, max_marks, result_date)
VALUES
(1, 1, 'Midterm', 85, 100, '2025-10-20'),
(2, 2, 'Midterm', 78, 100, '2025-10-20'),
(3, 3, 'Midterm', 90, 100, '2025-10-20'),
(4, 4, 'Midterm', 82, 100, '2025-10-21'),
(5, 5, 'Midterm', 88, 100, '2025-10-21'),
(6, 6, 'Midterm', 75, 100, '2025-10-22');

INSERT INTO attendance
(attendance_id, enrollment_id, attendance_date, attendance_status, remarks)
VALUES
(1, 1, '2025-10-15', 'Present', 'On time'),
(2, 2, '2025-10-15', 'Present', 'On time'),
(3, 3, '2025-10-15', 'Absent', 'No reason'),
(4, 4, '2025-10-15', 'Present', 'On time'),
(5, 5, '2025-10-15', 'Late', '10 minutes late'),
(6, 6, '2025-10-15', 'Present', 'On time');

-- Verification
SHOW TABLES;
SELECT * FROM classrooms;
SELECT * FROM enrollments;
SELECT * FROM results;
SELECT * FROM attendance;

-- Student-course registration
SELECT s.student_name, c.course_name, e.semester
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Assessment results
SELECT s.student_name, c.course_name, r.assessment_name, r.marks, r.max_marks
FROM results r
JOIN enrollments e ON r.enrollment_id = e.enrollment_id
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Attendance
SELECT s.student_name, c.course_name, a.attendance_date, a.attendance_status
FROM attendance a
JOIN enrollments e ON a.enrollment_id = e.enrollment_id
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;
