
-- =============================================
-- 1. XOA DATABASE CU NEU DA TON TAI
-- =============================================
DROP DATABASE IF EXISTS csdl_28tech;

-- =============================================
-- 2. TAO DATABASE
-- =============================================
CREATE DATABASE csdl_28tech;

USE csdl_28tech;

-- =============================================
-- 3. TAO BANG STUDENTS
-- =============================================
CREATE TABLE students (
    id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gpa DOUBLE,
    date_of_birth DATE,
    gender TINYINT
);

-- =============================================
-- 4. TAO BANG SUBJECTS
-- =============================================
CREATE TABLE subjects (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    credits TINYINT
);

-- =============================================
-- 5. TAO BANG REGISTRATIONS
-- =============================================
CREATE TABLE registrations (
    student_id INT,
    subject_id INT,
    term CHAR(10),
    access_time DATETIME,

    PRIMARY KEY (student_id, subject_id, term),

    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (subject_id) REFERENCES subjects(id)
);

-- =============================================
-- 6. THEM DU LIEU STUDENTS
-- =============================================
INSERT INTO students (id, first_name, last_name, gpa, date_of_birth, gender)
VALUES
(1, 'An', 'Nguyen', 3.5, '2004-01-15', 1),
(2, 'Binh', 'Tran', 3.2, '2004-05-20', 0),
(3, 'Cuong', 'Le', 3.8, '2003-11-10', 1),
(4, 'Dung', 'Pham', 2.9, '2004-08-25', 0),
(5, 'Hoa', 'Hoang', 3.6, '2003-03-12', 0),
(6, 'Minh', 'Vu', 3.1, '2004-12-05', 1),
(7, 'Nam', 'Do', 2.7, '2003-07-19', 1),
(8, 'Linh', 'Bui', 3.9, '2004-09-30', 0),
(9, 'Tuan', 'Ngo', 3.0, '2003-06-14', 1),
(10, 'Trang', 'Dang', 3.4, '2004-02-28', 0);

-- =============================================
-- 7. THEM DU LIEU SUBJECTS
-- =============================================
INSERT INTO subjects (id, name, credits)
VALUES
(101, 'Database Systems', 3),
(102, 'Data Structures', 4),
(103, 'Programming Fundamentals', 3),
(104, 'Computer Networks', 3),
(105, 'Operating Systems', 4),
(106, 'Software Engineering', 3),
(107, 'Discrete Mathematics', 3),
(108, 'Web Development', 2);

-- =============================================
-- 8. THEM DU LIEU REGISTRATIONS
-- =============================================
INSERT INTO registrations (student_id, subject_id, term, access_time)
VALUES
(1, 101, '2026A', '2026-01-05 08:00:00'),
(1, 102, '2026A', '2026-01-05 09:00:00'),
(1, 103, '2026A', '2026-01-06 10:00:00'),

(2, 101, '2026A', '2026-01-05 08:30:00'),
(2, 104, '2026A', '2026-01-06 09:00:00'),

(3, 102, '2026A', '2026-01-05 10:00:00'),
(3, 105, '2026A', '2026-01-07 08:00:00'),
(3, 106, '2026A', '2026-01-07 09:00:00'),

(4, 103, '2026A', '2026-01-06 08:00:00'),
(4, 107, '2026A', '2026-01-06 09:00:00'),

(5, 101, '2026A', '2026-01-05 11:00:00'),
(5, 108, '2026A', '2026-01-08 08:00:00'),

(6, 104, '2026A', '2026-01-06 10:00:00'),
(6, 105, '2026A', '2026-01-07 10:00:00'),

(7, 103, '2026A', '2026-01-06 11:00:00'),
(7, 107, '2026A', '2026-01-08 09:00:00'),

(8, 101, '2026A', '2026-01-05 13:00:00'),
(8, 102, '2026A', '2026-01-05 14:00:00'),
(8, 108, '2026A', '2026-01-08 10:00:00'),

(9, 105, '2026A', '2026-01-07 11:00:00'),
(9, 106, '2026A', '2026-01-07 12:00:00'),

(10, 104, '2026A', '2026-01-06 13:00:00'),
(10, 108, '2026A', '2026-01-08 11:00:00');

-- =============================================
-- 9. KIEM TRA DU LIEU
-- =============================================
SELECT * FROM students;

SELECT * FROM subjects;

SELECT * FROM registrations;
