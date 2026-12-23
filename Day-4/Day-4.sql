show databases;

create database school_23;
use school_23;

CREATE TABLE students (
roll_no INT PRIMARY KEY,
name VARCHAR(50),
age INT,
class VARCHAR(10),
section CHAR(1),
marks INT,
city VARCHAR(50),
email VARCHAR(100)
);



INSERT INTO students
(roll_no, name, age, class, section, marks, city, email)
VALUES
(1, 'Arun', 17, '12', 'A', 85, 'Chennai', 'arun@gmail.com'),
(2, 'Priya', 18, '12', 'B', 92, 'Madurai', 'priya@gmail.com'),
(3, 'Kavya', 17, '12', 'A', 76, 'Chennai', 'kavya@gmail.com'),
(4, 'Rahul', 18, '12', 'C', 65, 'Salem', 'rahul@gmail.com'),
(5, 'Divya', 17, '12', 'B', 95, 'Chennai', 'divya@gmail.com'),
(6, 'Karthik', 18, '12', 'A', 88, 'Trichy', 'karthik@gmail.com'),
(7, 'Sneha', 17, '12', 'C', 55, 'Madurai', 'sneha@gmail.com'),
(8, 'Vijay', 18, '12', 'B', 70, 'Chennai', NULL),
(9, 'Meena', 17, '12', 'A', 82, 'Salem', NULL),
(10, 'Sanjay', 18, '12', 'C', 60, 'Chennai', 'sanjay@gmail.com');

select * from students;

select * from students where section='A';

select * from students where name like 's%';

select * from students where email like '%gmail%';


select * from students where email is null;
select * from students where email is not null;


select distinct section from students;

select * from students order by marks desc limit 2 offset 5;
