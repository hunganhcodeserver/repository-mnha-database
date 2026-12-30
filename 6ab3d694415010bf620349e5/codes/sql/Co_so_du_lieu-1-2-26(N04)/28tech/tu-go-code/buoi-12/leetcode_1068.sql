-- 1068. Product Sales Analysis I

create database if not exists leetcode_1068;

use leetcode_1068;

-- Xoa bang cu neu ton tai
drop table if exists Sales;
drop table if exists Product;

-- Tao bang Product
create table Product (
    product_id int primary key,
    product_name varchar(100)
);

-- Tao bang Sales
create table Sales (
    sale_id int,
    product_id int,
    `year` int,
    quantity int,
    price int,
    primary key (sale_id, `year`),
    foreign key (product_id) references Product(product_id)
);

-- Them du lieu bang Product
insert into Product (product_id, product_name) values
(100, 'Nokia'),
(200, 'Apple'),
(300, 'Samsung');

-- Them du lieu bang Sales
insert into Sales (sale_id, product_id, `year`, quantity, price) values
(1, 100, 2008, 10, 5000),
(2, 100, 2009, 12, 5000),
(7, 200, 2011, 15, 9000);