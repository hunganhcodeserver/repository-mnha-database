-- 3050. Pizza Toppings Cost Analysis

create database if not exists leetcode_3050;

use leetcode_3050;

-- Tao bang
create table if not exists Toppings (
    topping_name varchar(100) primary key,
    cost decimal(5,2)
);

-- Xoa du lieu cu
truncate table Toppings;

-- Them du lieu
insert into Toppings (topping_name, cost) values
('Pepperoni', 0.50),
('Sausage', 0.70),
('Chicken', 0.55),
('Extra Cheese', 0.40);