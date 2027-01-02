-- 2377. Sort the Olympic Table

create database if not exists leetcode_2377;

use leetcode_2377;

-- Xoa bang cu neu ton tai
drop table if exists Olympic;

-- Tao bang Olympic
create table Olympic (
    country varchar(50) primary key,
    gold_medals int,
    silver_medals int,
    bronze_medals int
);

-- Them du lieu
insert into Olympic (country, gold_medals, silver_medals, bronze_medals) values
('China', 10, 10, 20),
('South Sudan', 0, 0, 1),
('USA', 10, 10, 20),
('Israel', 2, 2, 3),
('Egypt', 2, 2, 2);