-- create database if not exists post_actions_db;
-- use post_actions_db;

-- create table post_actions (
--     post_id varchar(10) not null,
--     customerId varchar(10) not null,
--     action enum('like', 'dislike') not null
-- );

-- insert into post_actions (post_id, customerId, action) values
-- ('N001', 'KH001', 'like'),
-- ('N002', 'KH001', 'like'),
-- ('N003', 'KH001', 'dislike'),
-- ('N004', 'KH002', 'like'),
-- ('N005', 'KH002', 'dislike'),
-- ('N006', 'KH003', 'dislike'),
-- ('N007', 'KH003', 'dislike');

-- select * from post_actions;


select customerId, 
    count(IF(action = 'like', 1, NULL)) as like_count,
    count(IF(action = 'like', NULL, 1)) as dislike_count
from post_actions
group by customerId


