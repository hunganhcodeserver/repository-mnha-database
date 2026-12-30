-- 1378. Replace Employee ID With The Unique Identifier

create database if not exists leetcode_1378;

use leetcode_1378;

-- Tao bang Employees
create table if not exists Employees (
    id int primary key,
    name varchar(20)
);

-- Tao bang EmployeeUNI
create table if not exists EmployeeUNI (
    id int,
    unique_id int,
    primary key (id, unique_id)
);

-- Xoa du lieu cu
truncate table EmployeeUNI;
truncate table Employees;

-- Them du lieu bang Employees
insert into Employees (id, name) values
(1, 'Alice'),
(7, 'Bob'),
(11, 'Meir'),
(90, 'Winston'),
(3, 'Jonathan');

-- Them du lieu bang EmployeeUNI
insert into EmployeeUNI (id, unique_id) values
(3, 1),
(11, 2),
(90, 3);