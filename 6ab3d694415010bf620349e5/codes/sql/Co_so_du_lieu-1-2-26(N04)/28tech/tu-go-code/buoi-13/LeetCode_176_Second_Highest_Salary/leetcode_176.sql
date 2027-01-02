create database if not exists leetcode_176;
use leetcode_176;

drop table if exists Employee;

create table Employee (
    id int,
    salary int,
    primary key (id)
);

insert into Employee (id, salary)
values
    (1, 100),
    (2, 200),
    (3, 300);