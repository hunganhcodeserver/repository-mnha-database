create database if not exists leetcode_1068;
use leetcode_1068;

drop table if exists Sales;
drop table if exists Product;

create table Product (
    product_id int,
    product_name varchar(255),
    primary key (product_id)
);

create table Sales (
    sale_id int,
    product_id int,
    year int,
    quantity int,
    price int,
    primary key (sale_id, year),
    foreign key (product_id) references Product(product_id)
);

insert into Product (product_id, product_name)
values
    (100, 'Nokia'),
    (200, 'Apple'),
    (300, 'Samsung');

insert into Sales (sale_id, product_id, year, quantity, price)
values
    (1, 100, 2008, 10, 5000),
    (2, 100, 2009, 12, 5000),
    (7, 200, 2011, 15, 9000);