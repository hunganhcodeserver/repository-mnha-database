create table students{
    id int primary key auto_increment,
    name varchar(255)
};

create table subjects{
    id int primary key auto_increment,
    name varchar(255),
    credit int default 3
};

create table registrations{
    reg_id int primary key auto_increment,
    student_id int,
    subject_id int,
    foreign key (student_id) references students (id),
    foreign key (subject_id) references subjects (id)
};

insert int registrations
values (null, 1, 1), (null, 1, 2), (null, 1, 3), (null, 2, 4);

select * from registrations;