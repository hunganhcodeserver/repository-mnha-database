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
    
};