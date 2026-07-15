/*
Databases Applied 2
practice_sql_commands

student id: 33524769
student name: Gurgobind Singh Waldev Singh
last modified date: 11/3/2025

*/


select * from student;

select * 
from student 
where studaddress like '%Moorabbin';

select studfname, studlname 
from student 
where studaddress like '%Moorabbin';

DROP TABLE student CASCADE CONSTRAINTS PURGE;

