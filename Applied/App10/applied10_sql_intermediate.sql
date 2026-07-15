/*
Database Teaching Team
applied10_sql_intermediate.sql

student id: 33524769
student name: Gurgobind Singh Waldev Singh
last modified date: 13/5/25

*/

-- SELECT 
-- FROM
-- WHERE -- Filter Rows
-- GROUP BY
-- HAVING (condition on GROUP BY) -- Filter Group 
-- ORDER BY 

--1

SELECT
    MAX(ENROLMARK)
FROM
    UNI.ENROLMENT
WHERE
        UPPER(UNITCODE) = 'FIT9136'
    AND OFSEMESTER = 2
    AND TO_CHAR(OFYEAR, 'yyyy') = 2019;

--2

SELECT
    TO_CHAR(
        AVG(ENROLMARK),
        '990.00'
    ) AS AVERAGE_MARK
FROM
    UNI.ENROLMENT
WHERE
        UPPER(UNITCODE) = 'FIT2094'
    AND OFSEMESTER = 2
    AND TO_CHAR(OFYEAR, 'yyyy') = 2020;

--3

SELECT
    TO_CHAR(OFYEAR, 'YYYY') AS YEAR,
    TO_CHAR(
        AVG(ENROLMARK),
        '990.00'
    ) AS AVERAGE_MARK,
    OFSEMESTER
FROM
    UNI.ENROLMENT
WHERE
    UPPER(UNITCODE) = 'FIT9136'
GROUP BY
    TO_CHAR(OFYEAR, 'YYYY'),
    OFSEMESTER
ORDER BY
    YEAR,
    OFSEMESTER;

--4

-- a. 

SELECT COUNT(stuid) AS repeated_students
  FROM uni.enrolment
 WHERE upper(unitcode) = 'FIT1045'
   AND to_char(
    ofyear,
    'YYYY'
) = 2019;


-- b. Repeat students are only counted once across 2019

SELECT COUNT(DISTINCT stuid) AS unique_students
  FROM uni.enrolment
 WHERE upper(unitcode) = 'FIT1045'
   AND to_char(
    ofyear,
    'YYYY'
) = 2019;


--5

SELECT COUNT(PREREQUNITCODE)
FROM UNI.PREREQ
WHERE UPPER(UNITCODE) = 'FIT5145';

--6

SELECT unitcode,
       ofsemester,
       COUNT(stuid) AS total_enrolments
  FROM uni.enrolment
 WHERE to_char(
    ofyear,
    'YYYY'
) = 2019
 GROUP BY unitcode,
          ofsemester
 ORDER BY total_enrolments,
          unitcode,
          ofsemester;

--7

SELECT unitcode,
       COUNT(prerequnitcode) AS total_prerequisite_units
  FROM uni.prereq
 GROUP BY unitcode;

--8

SELECT unitcode,
       COUNT(stuid) AS total_students_marks_withheld
  FROM uni.enrolment
 WHERE upper(enrolgrade) = 'WH'
   AND ofsemester = 2
   AND to_char(
    ofyear,
    'YYYY'
) = 2020
 GROUP BY unitcode
 ORDER BY total_students_marks_withheld DESC,
          unitcode;


--9

SELECT p.prerequnitcode,
       u.unitname,
       COUNT(*) AS times_used
  FROM uni.prereq p
  JOIN uni.unit u
ON p.prerequnitcode = u.unitcode
 GROUP BY p.prerequnitcode,
          u.unitname
 ORDER BY p.prerequnitcode;

--10

SELECT e.unitcode,
       u.unitname
  FROM uni.unit u
  JOIN uni.offering f
ON u.unitcode = f.unitcode
  JOIN uni.enrolment e
ON e.unitcode = f.unitcode
 WHERE e.enrolgrade = 'DEF'
   AND e.ofsemester = 2
   AND to_char(
    e.ofyear,
    'YYYY'
) = 2021
 GROUP BY e.unitcode,
          u.unitname
HAVING COUNT(DISTINCT e.stuid) >= 2
 ORDER BY e.unitcode;

--11

SELECT s.stuid,
       stufname
       || ' '
       || stulname AS fullname,
       to_char(
           studob,
           'DD/MM/YYYY'
       ) AS date_of_birth
  FROM uni.student s
  JOIN uni.enrolment e
ON s.stuid = e.stuid
 WHERE upper(e.unitcode) = 'FIT9132'
   AND studob = (
    SELECT MIN(studob)
      FROM uni.student s
      JOIN uni.enrolment e
    ON s.stuid = e.stuid
     WHERE upper(e.unitcode) = 'FIT9132'
)
 ORDER BY s.stuid;

--12

SELECT unitcode,
       ofsemester,
       COUNT(stuid) AS student_count
  FROM uni.enrolment
 WHERE to_char(
    ofyear,
    'YYYY'
) = 2019
 GROUP BY unitcode,
          ofsemester
HAVING COUNT(stuid) = (
    SELECT MAX(COUNT(stuid))
      FROM uni.enrolment
     WHERE to_char(
        ofyear,
        'YYYY'
    ) = 2019
     GROUP BY unitcode,
              ofsemester
)
 ORDER BY ofsemester,
          unitcode;

--13

SELECT stufname
       || ' '
       || stulname AS fullname,
       enrolmark
  FROM uni.student s
  JOIN uni.enrolment e
ON s.stuid = e.stuid
 WHERE upper(unitcode) = 'FIT3157'
   AND ofsemester = 1
   AND to_char(
    ofyear,
    'YYYY'
) = 2020
   AND enrolmark > (
    SELECT AVG(enrolmark)
      FROM uni.enrolment
     WHERE upper(unitcode) = 'FIT3157'
       AND ofsemester = 1
       AND to_char(
        ofyear,
        'YYYY'
    ) = 2020
)
 ORDER BY enrolmark DESC,
          fullname;







