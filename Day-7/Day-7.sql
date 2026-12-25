CREATE DATABASE advancedsql;

USE advancedsql;

CREATE TABLE departments (
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50)
);

INSERT INTO departments VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'IT');

CREATE TABLE students (
student_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50) NOT NULL,
age INT,
marks INT,
dept_id INT,
FOREIGN KEY (dept_id)
REFERENCES departments(dept_id)
);


INSERT INTO students
(name, age, marks, dept_id)
VALUES
('Arun', 20, 85, 1),
('Priya', 21, 90, 1),
('Rahul', 19, 75, 2),
('Divya', 22, 95, 1),
('Karthik', 20, 65, 3),
('Sneha', 23, 88, 2),
('Vijay', 21, 70, 3),
('Meena', 19, 92, 1),
('Ajay', 24, 60, 2),
('Nisha', 22, 80, 3);

select *  from departments;

select * from students;

select * from students where marks >(select avg(marks) from students);

SELECT *
FROM students
WHERE dept_id  IN (
SELECT dept_id
FROM departments
WHERE dept_name IN ('CSE', 'ECE')
);



SELECT s.name, s.marks, s.dept_id
FROM students s
WHERE s.marks > (
SELECT AVG(s2.marks)
FROM students s2
WHERE s2.dept_id = s.dept_id
);

INSERT INTO departments
VALUES (4, 'MECH');

select 1 from students;


select dept_name from departments d where not exists (
   select 1 from students s where s.dept_id=d.dept_id
);


SELECT name, marks
FROM students
WHERE marks > all (
SELECT marks
FROM students
WHERE dept_id = 2
);


create view cse_students as
select * from students where dept_id=1;

select * from cse_students;


CREATE INDEX idx_student_name
ON students(name);

SELECT *
FROM students
WHERE name = 'Meena';




