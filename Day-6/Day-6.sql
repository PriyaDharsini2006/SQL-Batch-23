create database Joins23;

use Joins23;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    mentor_id INT
);

CREATE TABLE student_payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    amount INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);


INSERT INTO students (student_id, student_name, mentor_id)
VALUES
    (1, 'Sam', NULL),
    (2, 'Ria', 1),
    (3, 'Kabir', 2);

INSERT INTO student_payments (payment_id, student_id, course_id, amount)
VALUES
    (101, 1, 10, 30000),
    (102, 1, 20, 30000),
    (103, 4, 10, 25000);

INSERT INTO courses (course_id, course_name)
VALUES
    (10, 'Math'),
    (20, 'Science');
    
    
select  s.student_id,s.student_name,p.payment_id,p.amount from students as s inner join student_payments as p on s.student_id=p.student_id;

select  s.student_id,s.student_name,p.payment_id,p.amount from students as s left join student_payments as p on s.student_id=p.student_id;

select  s.student_id,s.student_name,p.payment_id,p.amount from students as s right join student_payments as p on s.student_id=p.student_id;


select  s.student_id,s.student_name,p.payment_id,p.amount from students as s left join student_payments as p on s.student_id=p.student_id
union
select  s.student_id,s.student_name,p.payment_id,p.amount from students as s right join student_payments as p on s.student_id=p.student_id;



SELECT
    s.student_name,
    p.payment_id,
    p.amount
FROM students s
CROSS JOIN student_payments p;

SELECT
    s.student_name AS student,
    m.student_name AS mentor
FROM students s
LEFT JOIN students m
    ON s.mentor_id = m.student_id;
    
SELECT
    s.student_name,
    p.payment_id,
    p.amount,
    c.course_name
FROM students s
INNER JOIN student_payments p
    ON s.student_id = p.student_id
INNER JOIN courses c
    ON p.course_id = c.course_id;
    