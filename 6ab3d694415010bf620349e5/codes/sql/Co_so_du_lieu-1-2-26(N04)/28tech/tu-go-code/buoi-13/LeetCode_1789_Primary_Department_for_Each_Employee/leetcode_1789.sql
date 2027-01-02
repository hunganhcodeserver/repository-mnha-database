create database if not exists leetcode_1789;
use leetcode_1789;

drop table if exists Employee;

create table Employee (
    employee_id int,
    department_id int,
    primary_flag varchar(1),
    primary key (employee_id, department_id)
);

insert into Employee (employee_id, department_id, primary_flag)
values
    (1, 1, 'N'),
    (2, 1, 'Y'),
    (2, 2, 'N'),
    (3, 3, 'N'),
    (4, 2, 'N'),
    (4, 3, 'Y'),
    (4, 4, 'N');