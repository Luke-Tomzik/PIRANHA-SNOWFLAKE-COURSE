--Activity Part 1
--Question:Which students have expressed an interest in or have experience with research?

--Using ai filter to select which students have research as a focus of their personal statment 
select * from students
where ai_filter(
prompt('Does this statement express interest in conducting research or mention research experience?: {0}', personal_statement)
);