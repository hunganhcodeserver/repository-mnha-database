-- Phạm NGọc Uyn - B20DCCN717
-- Phần 1

-- Ràng buộc toàn vẹn tham chiếu

-- a) Đạo diễn (producer) của Movie phải là một người có trong bảng MovieExec.
-- Sự thay đổi trong bảng MovieExec vi phạm ràng buộc này sẽ bị từ chối.
ALTER TABLE Movies ADD CONSTRAINT

    FK_ProducerC# FOREIGN KEY (producerC#)

        REFERENCES MovieExec(cert#);

-- b) Tương tự ý a, nhưng khi vi phạm ràng buộc sẽ set trường producerC# về NULL.
ALTER TABLE Movies ADD CONSTRAINT

    FK_ProducerC# FOREIGN KEY(producerC#) REFERENCES MovieExec(cert#)

        ON UPDATE SET NULL;

-- c) Tương tự ý a, nhưng khi vi phạm ràng buộc sẽ kéo theo việc thay đổi tương
-- ứng trong bảng Movie (xóa hoặc cập nhật).
ALTER TABLE Movies ADD CONSTRAINT

    FK_ProducerC# FOREIGN KEY(producerC#) REFERENCES MovieExec(cert#)

        ON DELETE CASCADE

        ON UPDATE CASCADE;

-- d) Một phim (movie) xuất hiện trong StarsIn bắt buộc phải có trong bảng Movie.
-- Nếu vi phạm ràng buộc thì từ chối cho cập nhật bảng StarsIn.
ALTER TABLE StarsIn ADD CONSTRAINT

    FK_TitleYear FOREIGN KEY(movieTitle, movieYear)

        REFERENCES Movies(title, year);

-- e) Một diễn viên (star) xuất hiện trong StarsIn bắt buộc phải có trong bảng
-- MovieStar. Nếu vi phạm ràng buộc thì xóa bản ghi gây ra vi phạm ràng buộc.
ALTER TABLE StarsIn ADD CONSTRAINT

    FK_name FOREIGN KEY(starName) REFERENCES MovieStar(name)

        ON DELETE CASCADE;

-- Ràng buộc bản ghi

-- a) Một diễn viễn không thể tham gia một bộ phim trước khi sinh ra.

-- b) Không có 2 studio nào có trùng địa chỉ.

-- c) Một tên xuất hiện trong MovieStar không thể xuất hiện trong MovieExec.
ALTER TABLE MovieStar ADD CONSTRAINT c1
    CHECK (name NOT IN (SELECT name FROM MovieExec));
ALTER TABLE MovieExec ADD CONSTRAINT c2
    CHECK (name NOT IN (SELECT name FROM MovieStar));

-- d) Một studio name xuất hiện trong Studio bắt buộc phải xuất hiện ít nhất 1 lần
-- trong Movie.

-- Phần 2
-- Xác định khóa

CREATE TABLE Product(
                        maker VARCHAR(10),
                        model INTEGER PRIMARY KEY,
                        type VARCHAR(15)
);

CREATE TABLE PC(
                   model INTEGER PRIMARY KEY REFERENCES Product,
                   speed DECIMAL(4,2),
                   ram INTEGER,
                   hd INTEGER,
                   price INTEGER
);

CREATE TABLE Laptop(
                       model INTEGER PRIMARY KEY REFERENCES Product,
                       speed DECIMAL(4,2),
                       ram INTEGER,
                       hd INTEGER,
                       screen DECIMAL(3,1),
                       price INTEGER
);

CREATE TABLE Printer(
                        model INTEGER PRIMARY KEY REFERENCES Product,
                        color BOOLEAN,
                        type VARCHAR(10),
                        price INTEGER
);

-- a) Tốc độ laptop tối thiểu là 2.0.
CREATE TABLE Laptop(
                       model INTEGER PRIMARY KEY REFERENCES Product,
                       speed DECIMAL(4,2) CHECK ( speed >= 2.00 ),
                       ram INTEGER,
                       hd INTEGER,
                       screen DECIMAL(3,1),
                       price INTEGER
);

-- b) Chỉ có 3 loại máy in là laser, ink-jet, và bubble-jet.

-- c) Chỉ có các loại product là PC, Laptop, và Printer.

-- d) Giá trị model của 1 product bắt buộc phải là model của 1 PC, laptop, hoặc
-- printer nào đó.