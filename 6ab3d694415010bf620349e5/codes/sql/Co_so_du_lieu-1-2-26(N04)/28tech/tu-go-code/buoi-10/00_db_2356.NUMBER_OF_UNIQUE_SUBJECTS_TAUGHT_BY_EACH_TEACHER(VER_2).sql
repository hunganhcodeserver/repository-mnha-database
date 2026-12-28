CREATE TABLE Teacher (
    teacher_id INT NOT NULL,
    subject_id INT NOT NULL,
    dept_id INT NOT NULL,
    PRIMARY KEY (teacher_id, subject_id, dept_id)
);

INSERT INTO Teacher (teacher_id, subject_id, dept_id)
VALUES
(1, 2, 3),
(1, 2, 4),
(1, 3, 3),
(2, 1, 1),
(2, 2, 1),
(2, 3, 1),
(2, 4, 1);

-- Kiểm tra dữ liệu
SELECT * FROM Teacher;