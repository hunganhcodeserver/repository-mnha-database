-- 574. Winning Candidate

create database if not exists leetcode_574;

use leetcode_574;

-- Xoa bang cu neu ton tai
drop table if exists Vote;
drop table if exists Candidate;

-- Tao bang Candidate
create table Candidate (
    id int primary key,
    name varchar(255)
);

-- Tao bang Vote
create table Vote (
    id int primary key auto_increment,
    candidateId int,
    foreign key (candidateId) references Candidate(id)
);

-- Them du lieu bang Candidate
insert into Candidate (id, name) values
(1, 'A'),
(2, 'B'),
(3, 'C'),
(4, 'D'),
(5, 'E');

-- Them du lieu bang Vote
insert into Vote (id, candidateId) values
(1, 2),
(2, 4),
(3, 3),
(4, 2),
(5, 5);