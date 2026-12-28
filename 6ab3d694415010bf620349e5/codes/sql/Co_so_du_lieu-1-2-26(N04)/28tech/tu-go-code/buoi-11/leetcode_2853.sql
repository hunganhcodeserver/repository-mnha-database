-- 2853. Highest Salaries Difference

create database if not exists leetcode_2853;

use leetcode_2853;

-- Tao bang
create table if not exists Salaries (
    emp_name varchar(100),
    department varchar(100),
    salary int,
    primary key (emp_name, department)
);

-- Xoa du lieu cu
truncate table Salaries;

-- Them du lieu theo de bai
insert into Salaries (emp_name, department, salary) values
('Kathy', 'Engineering', 50000),
('Roy', 'Marketing', 30000),
('Charles', 'Engineering', 45000),
('Jack', 'Engineering', 85000),
('Benjamin', 'Marketing', 34000),
('Anthony', 'Marketing', 42000),
('Edward', 'Engineering', 102000),
('Terry', 'Engineering', 44000),
('Evelyn', 'Marketing', 53000),
('Arthur', 'Engineering', 32000);