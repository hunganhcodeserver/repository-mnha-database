CREATE TABLE Persons(
    Name varchar(255),
    Age int,
    City varchar(255) NOT NULL DEFAULT 'Sandnes'
);

insert into Persons (Name)
values('Nam'), ('Quang');

select * from Persons;