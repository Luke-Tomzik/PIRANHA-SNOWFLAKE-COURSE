
--First structured data query: This query has attempts to answer the question of "What are the names and gpa's of the male students?" This is answered by selecting the first name, last name, and GPA from the students table where the gender is male, and then sorting by the GPA in descending order.
select first_name,
    last_name, 
    gpa
from students,
where GENDER='Male'
order by gpa desc;

--Second structured data query: I asked the question "What are the classes offered in the hybrid format and what are the names/emails of the professors? How do their capacities compare?"
select class_name,
    instructor_name,
    instructor_email,
    max_capacity
from classes,
where modality='Hybrid'
order by max_capacity;


--First semi structured data query. The question that I am asking here is "What are the names and home cities of students that are in two clubs? What are the clubs?""
select student_id,
    first_name,
    last_name,
    city,
    clubs[0]::string as club_1,
    clubs[1]::string as club_2,
from students
where club_2 is not null
order by city;


--Second semi structured data query. This answers the question "What are the first and last names of the sophomore students, what are their majors, and which one of them is the oldest?".
select first_name,
last_name,
birth_date,
student_profile:major::string as major,
student_profile:year::string as year,
from students,
where year='Sophomore'
order by birth_date;

--Unstructed data query. The question for this query is "What are the names and graduation targets for students that do not have personal statements related to science?"
select first_name,
last_name,
personal_statement,
graduation_target,
ai_filter(
prompt('This personal statement is not related to science : {0}',personal_statement)
) as nonscience
from students
where nonscience=true
order by graduation_target;




    

