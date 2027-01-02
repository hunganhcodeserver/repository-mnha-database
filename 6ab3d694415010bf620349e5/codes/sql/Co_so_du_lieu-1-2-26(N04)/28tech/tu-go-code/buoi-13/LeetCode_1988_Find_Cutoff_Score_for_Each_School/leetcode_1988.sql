create database if not exists leetcode_1988;
use leetcode_1988;

drop table if exists Schools;
drop table if exists Exam;

create table Schools (
    school_id int,
    capacity int,
    primary key (school_id)
);

create table Exam (
    score int,
    student_count int,
    primary key (score)
);

insert into Schools (school_id, capacity)
values
    (11, 151),
    (5, 48),
    (9, 9),
    (10, 99);

insert into Exam (score, student_count)
values
    (975, 10),
    (966, 60),
    (844, 76),
    (749, 76),
    (744, 100);