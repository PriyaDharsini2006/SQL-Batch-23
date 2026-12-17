use school_23;

show tables;

select * from students;

select count(*) as student_count from students;

select name,marks from students order by marks desc limit 1;

select section,round(avg(marks),2) from students group by section;

select section,avg(marks) from students group by section having avg(marks)>80;

SELECT CONCAT(name, ' - Section ',
section)
AS student_details
FROM students;


select current_date();

select current_time();

select now();

SELECT name, marks,
CASE
WHEN marks >= 90 THEN 'Excellent'
WHEN marks >= 75 THEN 'Good'
ELSE 'Needs Improvement'
END AS performance
FROM students;