CREATE TABLE Views (
    article_id INT NOT NULL,
    author_id INT NOT NULL,
    viewer_id INT NOT NULL,
    view_date DATE NOT NULL
);

INSERT INTO Views (article_id, author_id, viewer_id, view_date)
VALUES
(1, 3, 5, '2019-08-01'),
(1, 3, 6, '2019-08-02'),
(2, 7, 7, '2019-08-01'),
(2, 7, 6, '2019-08-02'),
(4, 7, 1, '2019-07-22'),
(3, 4, 4, '2019-07-21'),
(3, 4, 4, '2019-07-21');

-- Kiểm tra dữ liệu
SELECT * FROM Views;