-- Xóa bảng cũ nếu đã tồn tại
DROP TABLE IF EXISTS Tweets;

-- Tạo bảng
CREATE TABLE Tweets (
    tweet_id INT PRIMARY KEY,
    content VARCHAR(255)
);

-- Thêm dữ liệu
INSERT INTO Tweets (tweet_id, content)
VALUES
(1, 'Let us Code'),
(2, 'More than fifteen chars are here!');

-- Kiểm tra toàn bộ dữ liệu
SELECT * FROM Tweets;

-- Bài tập yêu cầu
SELECT tweet_id
FROM Tweets
WHERE LENGTH(content) > 15;