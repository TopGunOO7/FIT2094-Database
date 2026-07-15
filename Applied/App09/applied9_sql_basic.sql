/*
Database Teaching Team
applied9_sql_basic.sql

student id: 33524769 
student name: Gurgobind Singh Waldev Singh
last modified date: 6/5/2025

*/

/* Part A - Retrieving data from a single table */

-- A1

SELECT *
  FROM uni.unit;


-- A2

SELECT *
  FROM uni.student
 WHERE upper(stuaddress) LIKE upper('%Caulfield%')
 ORDER BY stuid;

-- A3

desc uni.student;

SELECT stuid,
       stufname AS firstname,
       stulname AS lastname,
       studob,
       stuaddress,
       stuphone,
       stuemail
  FROM uni.student
 WHERE upper(stufname) LIKE upper('M%')
 ORDER BY stuid;


-- A4
SELECT stuid,
       stulname,
       stufname,
       stuaddress
  FROM uni.student
 WHERE upper(stulname) LIKE 'S%'
   AND lower(stulname) LIKE '%i%'
 ORDER BY stuid;

-- A5
desc uni.unit;

SELECT *
  FROM uni.unit
 WHERE upper(unitcode) LIKE 'FIT%'
   AND upper(unitcode) LIKE '___1%'
 ORDER BY unitcode;

-- A6
SELECT unitcode,
       ofsemester
  FROM uni.offering
 WHERE to_char(
    ofyear,
    'yyyy'
) = '2021'
 ORDER BY unitcode,
          ofsemester;

-- A7

SELECT ofyear,
       unitcode
  FROM uni.offering
 WHERE ofsemester = '2'
   AND ( to_char(
    ofyear,
    'yyyy'
) = '2019'
    OR to_char(
    ofyear,
    'yyyy'
) = '2020' )
 ORDER BY ofyear,
          unitcode;

-- A8

SELECT stuid,
       unitcode,
       enrolmark
  FROM uni.enrolment
 WHERE ofsemester = '2'
   AND to_char(
    ofyear,
    'yyyy'
) = '2021'
   AND enrolmark < '50'
 ORDER BY stuid,
          unitcode;

-- A9

SELECT stuid
  FROM uni.enrolment
 WHERE upper(unitcode) = 'FIT3176'
   AND ofsemester = '1'
   AND to_char(
    ofyear,
    'yyyy'
) = '2020'
 ORDER BY stuid;


/* Part B - Retrieving data from multiple tables */

-- B1

SELECT unitcode,
       ofsemester,
       stafffname,
       stafflname
  FROM uni.offering o
  JOIN uni.staff s
ON s.staffid = o.staffid
 WHERE to_char(
    ofyear,
    'yyyy'
) = '2021'
 ORDER BY ofsemester,
          unitcode;

-- B2

SELECT o.unitcode,
       unitname,
       ofyear,
       ofsemester
  FROM uni.offering o
  JOIN uni.unit u
ON o.unitcode = u.unitcode
 ORDER BY unitcode,
          ofyear,
          ofsemester;

-- B3

SELECT e.stuid,
       stufname
       || ' '
       || stulname AS studentname,
       u.unitname
  FROM uni.student s
  JOIN uni.enrolment e
ON s.stuid = e.stuid
  JOIN uni.unit u
ON e.unitcode = u.unitcode
 WHERE e.ofsemester = 1
   AND to_char(
    e.ofyear,
    'yyyy'
) = 2021
 ORDER BY u.unitname,
          s.stuid;

-- B4

SELECT e.stuid,
       stufname
       || ' '
       || stulname AS fullname
  FROM uni.student s
  JOIN uni.enrolment e
ON e.stuid = s.stuid
 WHERE ( enrolmark BETWEEN 80 AND 100 )
   AND ( upper(unitcode) = 'FIT9132' )
   AND ( ofsemester = 2 )
   AND ( to_char(
    ofyear,
    'yyyy'
) = 2019 )
 ORDER BY fullname,
          stuid;

-- B5

SELECT unitcode,
       ofsemester,
       cltype,
       clday,
       cltime,
       clduration
  FROM uni.schedclass c
  JOIN uni.staff st
ON st.staffid = c.staffid
 WHERE upper(stafffname) = upper('Windham')
   AND upper(stafflname) = upper('Ellard')
   AND to_char(
    ofyear,
    'yyyy'
) = 2021
 ORDER BY unitcode,
          ofsemester;

-- B6

SELECT e.unitcode,
       unitname,
       ofsemester,
       to_char(ofyear) AS year,
       nvl(
           to_char(
               enrolmark,
               '999'
           ),
           'N/A'
       ) AS mark,
       nvl(
           enrolgrade,
           'N/A'
       ) AS grade
  FROM uni.student s
  JOIN uni.enrolment e
ON s.stuid = e.stuid
  JOIN uni.unit u
ON e.unitcode = u.unitcode
 WHERE upper(stufname) = upper('Brier')
   AND upper(stulname) = upper('Kilgour')
 ORDER BY year,
          ofsemester,
          unitcode;

-- B7

SELECT u.unitcode,
       u.unitname,
       p.prerequnitcode,
       pu.unitname
  FROM uni.unit u
  JOIN uni.prereq p
ON p.unitcode = u.unitcode
  JOIN uni.unit pu
ON p.prerequnitcode = pu.unitcode
 ORDER BY u.unitcode,
          p.prerequnitcode;

-- B8

SELECT p.prerequnitcode,
       pu.unitname
  FROM uni.prereq p
  JOIN uni.unit u
ON p.unitcode = u.unitcode
  JOIN uni.unit pu
ON p.prerequnitcode = pu.unitcode
 WHERE upper(u.unitname) = upper('Introduction to data science')
 ORDER BY p.prerequnitcode;

-- B9

SELECT e.stuid,
       stufname,
       stulname
  FROM uni.student s
  JOIN uni.enrolment e
ON s.stuid = e.stuid
 WHERE ( upper(unitcode) = upper('FIT2094') )
   AND ( ofsemester = 2 )
   AND ( to_char(
    ofyear,
    'yyyy'
) = 2021 )
   AND ( enrolgrade = 'HD' )
 ORDER BY stuid;

-- B10

SELECT stufname
       || ' '
       || stulname AS fullname, 
       unitcode
FROM uni.student s JOIN uni.enrolment e ON s.stuid = e.STUID
WHERE (enrolmark IS NULL) AND (ofsemester = 1 ) AND (to_char(ofyear, 'yyyy') = 2021)
ORDER BY fullname;


