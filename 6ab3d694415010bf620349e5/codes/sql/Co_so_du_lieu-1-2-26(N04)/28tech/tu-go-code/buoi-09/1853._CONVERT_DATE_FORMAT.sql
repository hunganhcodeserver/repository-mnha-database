-- 1. Xóa bảng cũ nếu đã tồn tại
DROP TABLE IF EXISTS Days;

-- 2. Tạo bảng Days
CREATE TABLE Days (
    day DATE
);

-- 3. Thêm dữ liệu
INSERT INTO Days (day)
VALUES
('2022-04-12'),
('2021-08-09'),
('2020-06-26');

-- 4. Kiểm tra dữ liệu
SELECT *
FROM Days;


select DATE_FORMAT(day, '%W, %M %e, %Y') as day_1
from Days;
select DATE_FORMAT(day, '%W, %m %e, %Y') as day_2
from Days;
select DATE_FORMAT(day, '%w, %m %e, %Y') as day_3
from Days;
