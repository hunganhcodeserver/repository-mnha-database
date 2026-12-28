CREATE TABLE Courses (
    student VARCHAR(50) NOT NULL,
    class VARCHAR(100) NOT NULL,
    PRIMARY KEY (student, class)
);

INSERT INTO Courses (student, class)
VALUES
('A', 'Math'),
('B', 'English'),
('C', 'Math'),
('D', 'Biology'),
('E', 'Math'),
('F', 'Computer'),
('G', 'Math'),
('H', 'Math'),
('I', 'Math');

-- Kiểm tra dữ liệu
SELECT * FROM Courses;