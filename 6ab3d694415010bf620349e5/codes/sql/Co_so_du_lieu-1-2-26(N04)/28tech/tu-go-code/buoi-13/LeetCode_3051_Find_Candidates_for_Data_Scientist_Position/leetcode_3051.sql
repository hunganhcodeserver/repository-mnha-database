create database if not exists leetcode_3051;
use leetcode_3051;

drop table if exists Candidates;

create table Candidates (
    candidate_id int,
    skill varchar(255),
    primary key (candidate_id, skill)
);

insert into Candidates (candidate_id, skill)
values
    (123, 'Python'),
    (234, 'R'),
    (123, 'Tableau'),
    (123, 'PostgreSQL'),
    (234, 'PowerBI'),
    (234, 'SQL Server'),
    (147, 'Python'),
    (147, 'Tableau'),
    (147, 'Java'),
    (147, 'PostgreSQL'),
    (256, 'Tableau'),
    (102, 'DataAnalysis');