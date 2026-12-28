
-- =================================
-- 1. XOA CAC BANG CU NEU CO
-- =================================

DROP TABLE IF EXISTS registrations;
DROP TABLE IF EXISTS subjects;
DROP TABLE IF EXISTS students;

-- =================================
-- 2. TAO BANG STUDENTS
-- =================================

CREATE TABLE students (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(255)
);

-- =================================
-- 3. TAO BANG SUBJECTS
-- =================================

CREATE TABLE subjects (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(255),
    credit INTEGER DEFAULT 3
);

-- =================================
-- 4. TAO BANG REGISTRATIONS
-- =================================

CREATE TABLE registrations (
    reg_id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id INTEGER,
    subject_id INTEGER,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (subject_id) REFERENCES subjects(id)
);


-- ==========================================
-- 1. THEM 30 SINH VIEN
-- ==========================================

INSERT INTO students (name) VALUES
('Nguyen Van An'),
('Tran Thi Binh'),
('Le Van Cuong'),
('Pham Thi Dung'),
('Hoang Van Duc'),
('Vu Thi Giang'),
('Dang Van Hieu'),
('Bui Thi Hoa'),
('Do Van Hung'),
('Ngo Thi Huong'),
('Duong Van Kien'),
('Ly Thi Lan'),
('Mai Van Long'),
('Trinh Thi Mai'),
('Phan Van Nam'),
('Cao Thi Nga'),
('Ta Van Phong'),
('Dinh Thi Quynh'),
('Ho Van Son'),
('Nguyen Thi Trang'),
('Tran Van Tuan'),
('Le Thi Uyen'),
('Pham Van Vinh'),
('Hoang Thi Xuan'),
('Vu Van Yen'),
('Dang Thi Yen'),
('Bui Van Khanh'),
('Do Thi Linh'),
('Ngo Van Minh'),
('Duong Thi Ngoc');

-- ==========================================
-- 2. THEM 15 MON HOC
-- ==========================================

INSERT INTO subjects (name, credit) VALUES
('Co so du lieu', 3),
('Lap trinh Java', 4),
('Cau truc du lieu', 3),
('Lap trinh Python', 3),
('Toan roi rac', 3),
('Tri tue nhan tao', 4),
('Mang may tinh', 3),
('He dieu hanh', 3),
('Lap trinh Web', 4),
('Phan tich thiet ke he thong', 3),
('An toan thong tin', 3),
('Cong nghe phan mem', 3),
('Thiet ke giao dien', 2),
('Kien truc may tinh', 3),
('Nhap mon lap trinh', 4);

-- ==========================================
-- 3. THEM 60 LUOT DANG KY
-- ==========================================

INSERT INTO registrations (student_id, subject_id) VALUES
(1, 1), (1, 2), (1, 3),
(2, 1), (2, 4),
(3, 2), (3, 5), (3, 6),
(4, 3), (4, 7),
(5, 1), (5, 8),
(6, 4), (6, 9),
(7, 2), (7, 10),
(8, 5), (8, 11),
(9, 3), (9, 12),
(10, 6), (10, 13),
(11, 7), (11, 14),
(12, 8), (12, 15),
(13, 1), (13, 9),
(14, 2), (14, 10),
(15, 3), (15, 11),
(16, 4), (16, 12),
(17, 5), (17, 13),
(18, 6), (18, 14),
(19, 7), (19, 15),
(20, 8), (20, 1),
(21, 9), (21, 2),
(22, 10), (22, 3),
(23, 11), (23, 4),
(24, 12), (24, 5),
(25, 13), (25, 6),
(26, 14), (26, 7),
(27, 15), (27, 8),
(28, 1), (28, 9),
(29, 2), (29, 10),
(30, 3), (30, 11);

-- ==========================================
-- 4. KIEM TRA DU LIEU
-- ==========================================

SELECT * FROM students;
SELECT * FROM subjects;
SELECT * FROM registrations;

-- ==========================================
-- 5. KIEM TRA SO LUONG BAN GHI
-- ==========================================

SELECT COUNT(*) AS total_students FROM students;
SELECT COUNT(*) AS total_subjects FROM subjects;
SELECT COUNT(*) AS total_registrations FROM registrations;
