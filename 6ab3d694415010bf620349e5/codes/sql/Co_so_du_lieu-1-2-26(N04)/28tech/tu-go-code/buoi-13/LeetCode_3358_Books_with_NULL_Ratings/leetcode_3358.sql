create database if not exists leetcode_3358;
use leetcode_3358;

drop table if exists books;

create table books (
    book_id int,
    title varchar(255),
    author varchar(100),
    published_year int,
    rating decimal(3,1),
    primary key (book_id)
);

insert into books (book_id, title, author, published_year, rating)
values
    (1, 'The Great Gatsby', 'F. Scott', 1925, 4.5),
    (2, 'To Kill a Mockingbird', 'Harper Lee', 1960, null),
    (3, 'Pride and Prejudice', 'Jane Austen', 1813, 4.8),
    (4, 'The Catcher in the Rye', 'J.D. Salinger', 1951, null),
    (5, 'Animal Farm', 'George Orwell', 1945, 4.2),
    (6, 'Lord of the Flies', 'William Golding', 1954, null);