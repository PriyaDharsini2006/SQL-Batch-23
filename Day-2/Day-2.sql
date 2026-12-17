create database Python;
create database mern;

use Python;

show databases;

-- create-create the database
-- show-lists the database
-- use-select a database


create table students (
    roll_no int not null,
    name varchar(50),
    age int
);


create table drop_table (
    roll_no int,
    name varchar(50),
    age int
);

show tables;

describe students;

alter table students 
add city varchar(20);

alter table students
modify name varchar(80);

alter table students 
rename column city to town;

alter table students
drop column town;

DROP table drop_table;



