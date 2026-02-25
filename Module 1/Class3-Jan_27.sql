--Activity Part 1 
--Question:Which classes have a maximum capacity of more than 30?

show tables;
describe table classes;

select class_id,class_code,class_name,max_capacity 
from classes
where max_capacity>30
order by max_capacity desc;

--Activity Part 2: Inner Join 
select cs.class_id,
    c.class_code,
    c.class_name,
    cs.student_id,
    s.first_name,
    s.last_name,
    cs.status
from classes_students cs
inner join classes c on c.class_id=cs.class_id
inner join students s on s.student_id=cs.student_id
where status='ENROLLED'
order by class_id;

--Copilot Part 3 
SELECT c.class_id, 
       c.class_name,
       s.student_id,
       s.first_name,
       s.last_name,
       cs.status
FROM Z_DB_INSTRUCTOR1.ACADEMIC.CLASSES_STUDENTS cs
JOIN Z_DB_INSTRUCTOR1.ACADEMIC.CLASSES c ON cs.class_id = c.class_id
JOIN Z_DB_INSTRUCTOR1.ACADEMIC.STUDENTS s ON cs.student_id = s.student_id
WHERE UPPER(cs.status) = 'ENROLLED'
ORDER BY c.class_id;

--Activity Part 4 
describe table students;

select student_id,
    interests,
    clubs,
from students;

select student_id,
    interests,
    interests[0]::string as interests_first,
    interests[1]::string as interests_second,
    interests[2]::string as interests_third,
    clubs,
from students;

--Activity Part 5:Querying variant (JSON) columns 
describe table students;

select student_id,
    student_profile
from students;

select student_id,
    student_profile:major::string as major
from students
order by major;

describe table classes;

select class_id,
    syllabus,
    syllabus:textbook::string as textbook,
    syllabus:readings:: array as readings,
    readings[0]::string as readings 
from classes;

select student_id,
    student_profile,
    f.key as key,
    f.value::string as value
from students,
    lateral flatten(input => student_profile) f;













