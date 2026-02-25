-- In class SQL
show tables;

describe table students;
describe table classes;
describe table classes_students;


--Part 2 Select
select student_id,first_name,last_name,gpa,enrollment_date
from students;

select class_id, class_name
from classes;

--Aliases 
select student_id as id,
    first_name as fname,
    enrollment_date
    last_name as lname
from students
order by 3;

select student_id as id,
    first_name as fname,
    enrollment_date,
    last_name as lname
from students s;

select student_id as id,
    s.first_name as fname,
    enrollment_date,
    last_name as lname
from students s;

select s.student_id as id,
    first_name as fname,
    enrollment_date,
    last_name as lname
from z_db_instructor1.academic.students s;

--Part 3 Where
select * 
from students
where gpa >3.5 and city='Fort Collins';

--Part 4 Order by
select *
from students
order by personal_projects nulls last;

--Part 5 limit and sample 
select * 
from students
limit 5;

select * 
from students sample(50);




