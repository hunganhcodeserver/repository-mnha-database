-- 1484. Group Sold Products By The Date

create database if not exists leetcode_1484;

use leetcode_1484;

-- Xoa bang cu neu ton tai
drop table if exists Activities;

-- Tao bang Activities
create table Activities (
    sell_date date,
    product varchar(100)
);

-- Them du lieu
insert into Activities (sell_date, product) values
('2020-05-30', 'Headphone'),
('2020-06-01', 'Pencil'),
('2020-06-02', 'Mask'),
('2020-05-30', 'Basketball'),
('2020-06-01', 'Bible'),
('2020-06-02', 'Mask'),
('2020-05-30', 'T-Shirt');