show databases;
use Python;

show tables;

create table student_nn(
     id int,
     name varchar(20) not null
);

alter table student_nn
add constraint unique_id unique(id);

describe student_nn;

insert into student_nn values (2,null);
insert into student_nn values (3,"ram");

insert into student_nn (id,name) values (4,"ravi");

select * from student_nn;

CREATE TABLE student_city (
id INT PRIMARY KEY,
name VARCHAR(50),
city VARCHAR(50) DEFAULT 'Chennai'
);

select * from student_city;
insert into student_city (id,name) values (2,"ramu");




CREATE DATABASE school_db;
USE school_db;
CREATE TABLE students (
id INT PRIMARY KEY,
name VARCHAR(50) NOT NULL,
age INT,
department VARCHAR(30)
);


INSERT INTO students
(id, name, age, department)
VALUES
(101, 'Ravi', 15, 'Class 10');
INSERT INTO students
(id, name, age, department)
VALUES
(102, 'Arun', 14, 'Class 9'),
(103, 'Kumar', 15, 'Class 10'),
(104, 'Meena', 14, 'Class 9');


SELECT * FROM students;

update students 
set age=18 where id=101;

delete from students where id=104;





