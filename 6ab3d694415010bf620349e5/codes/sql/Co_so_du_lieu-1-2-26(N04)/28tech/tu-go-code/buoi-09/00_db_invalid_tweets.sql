-- 1. Tạo bảng Tweets
CREATE TABLE Tweets (
    tweet_id INT PRIMARY KEY,
    content VARCHAR(255)
);

-- 2. Thêm dữ liệu
INSERT INTO Tweets (tweet_id, content)
VALUES
(1, 'Let us Code'),
(2, 'More than fifteen chars are here!');

-- 3. Kiểm tra dữ liệu
SELECT *
FROM Tweets;