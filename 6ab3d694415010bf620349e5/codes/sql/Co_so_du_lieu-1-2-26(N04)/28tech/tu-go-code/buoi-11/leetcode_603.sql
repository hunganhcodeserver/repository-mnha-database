-- 603. Consecutive Available Seats

create database if not exists leetcode_603;

use leetcode_603;

create table if not exists Cinema (
    seat_id int primary key auto_increment,
    free bool
);

truncate table Cinema;

insert into Cinema (seat_id, free) values
(1, 1),
(2, 0),
(3, 1),
(4, 1),
(5, 1);