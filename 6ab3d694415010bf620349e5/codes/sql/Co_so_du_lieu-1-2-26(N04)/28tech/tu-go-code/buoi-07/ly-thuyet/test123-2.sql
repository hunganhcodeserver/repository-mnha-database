CREATE TABLE Persons(
    Name varchar(255),
    Age int,
    City varchar(255) NOT NULL DEFAULT 'Sandnes'
);

alter table Persons
add column address VARCHAR(255) DEFAULT 'Hanoi';

insert into Persons (Name)
values('Nam'), ('Quang');

select * from Persons;