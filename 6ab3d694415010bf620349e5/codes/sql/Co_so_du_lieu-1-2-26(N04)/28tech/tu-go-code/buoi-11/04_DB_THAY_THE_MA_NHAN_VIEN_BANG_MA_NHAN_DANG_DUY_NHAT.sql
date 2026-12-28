create table if not exists Employees (
    id int,
    name varchar(20)
);

create table if not exists EmployeeUNI (
    id int,
    unique_id int
);

truncate table Employees;
truncate table EmployeeUNI;

insert into Employees (id, name) values
(1, 'Alice'),
(7, 'Bob'),
(11, 'Meir'),
(90, 'Winston'),
(3, 'Jonathan');

insert into EmployeeUNI (id, unique_id) values
(3, 1),
(11, 2),
(90, 3);

-- Cau truy van
select U.unique_id, E.name
from Employees as E
left join EmployeeUNI as U
on E.id = U.id;