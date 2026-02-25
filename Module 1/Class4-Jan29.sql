-- Jan 29 Activity 
--Part 1:SQL Challenge 
--Which classes do not have a specified textbook?

select class_id,
class_code,
class_name,
syllabus,
syllabus:textbook::string as textbook
from classes
where textbook is null;

select class_id,
class_code,
class_name,
from classes
where syllabus:textbook::string is null;

--Activity Part 2: Summarize 
select class_id,
    class_code,
    class_name,
    learning_outcomes
from classes
where learning_outcomes is not null;

select ai_summarize_agg(learning_outcomes)
from classes
where learning_outcomes is not null;

select
ai_summarize_agg(description)
from classes
where description is not null;

--Part 3: AI_Filter
select 
class_id,
class_code,
class_name,
learning_outcomes
from classes
where ai_filter(
    prompt('This learning outcome is related to math: {0}',learning_outcomes)
);

select 
class_id,
class_code,
class_name,
learning_outcomes,
 ai_filter(
    prompt('This learning outcome is related to art: {0}',learning_outcomes)
)
from classes 
where learning_outcomes is not null;

--Activity Part 4:AI_CLASSIFY 
select class_id,
class_code,
class_name,
learning_outcomes,
ai_classify(
    learning_outcomes,
    ['math','physics','computer science']
) as category
from classes 
where learning_outcomes is not null;

select class_id,
class_code,
class_name,
learning_outcomes,
ai_classify(
    learning_outcomes,
    ['math','physics','computer science'],
    {'output_mode':'multi'}
) as category
from classes 
where learning_outcomes is not null;

--Activity Part 5:AI_SIMILARITY
select ai_similarity('orange','apple');

select ai_similarity('orange','orange');

select class_id,
class_code,
class_name,
learning_outcomes,
ai_similarity(
'Students will write readable, tested programs; explain algorithmic trade-offs; and communicate results effectively to non-technical peers.',
learning_outcomes
) as similarity_score
from classes 
where learning_outcomes is not null
order by similarity_score desc;


















