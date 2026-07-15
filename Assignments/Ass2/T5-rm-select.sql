/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T5-rm-select.sql

--Student ID: 33524769
--Student Name: Gurgobind Singh Waldev Singh 


/* Comments for your marker:




*/


/* (a) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer


SELECT t.team_name,
       to_char(
           t.carn_date,
           'DD-MON-YYYY'
       ) AS carnival_date,
       c.comp_fname
       || ' '
       || c.comp_lname AS teamleader,
       COUNT(e2.entry_no) AS team_no_members
  FROM team t
  JOIN entry e
ON t.entry_no = e.entry_no
   AND t.event_id = e.event_id
  JOIN competitor c
ON e.comp_no = c.comp_no
  JOIN entry e2
ON t.team_id = e2.team_id
   AND t.event_id = e2.event_id
 WHERE t.carn_date < sysdate
   AND t.team_name IN (
    SELECT team_name
      FROM team t2
     WHERE t2.carn_date < sysdate
     GROUP BY team_name
    HAVING COUNT(*) = (
        SELECT MAX(COUNT(*))
          FROM team t3
         WHERE t3.carn_date < sysdate
         GROUP BY team_name
    )
)
 GROUP BY t.team_name,
          t.carn_date,
          c.comp_fname,
          c.comp_lname
 ORDER BY t.team_name,
          t.carn_date;




/* (b) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer


SELECT et.eventtype_desc AS "Event",
       c.carn_name
       || ' held '
       || to_char(
           c.carn_date,
           'Dy DD-MON-YYYY'
       ) AS "Carnival",
       to_char(
           e.entry_elapsedtime,
           'HH24:MI:SS'
       ) AS "Current Record",
       lpad(
           cmp.comp_no,
           5,
           '0'
       )
       || ' '
       || cmp.comp_fname
       || ' '
       || cmp.comp_lname AS "Competitor No and Name",
       to_char(floor(months_between(
           c.carn_date,
           cmp.comp_dob
       ) / 12)) AS "Age at Carnival"
  FROM entry e
  JOIN event ev
ON e.event_id = ev.event_id
  JOIN eventtype et
ON ev.eventtype_code = et.eventtype_code
  JOIN carnival c
ON ev.carn_date = c.carn_date
  JOIN competitor cmp
ON e.comp_no = cmp.comp_no
 WHERE e.entry_elapsedtime IS NOT NULL
   AND ( ev.eventtype_code,
         e.entry_elapsedtime ) IN (
    SELECT ev2.eventtype_code,
           MIN(e2.entry_elapsedtime)
      FROM entry e2
      JOIN event ev2
    ON e2.event_id = ev2.event_id
     WHERE e2.entry_elapsedtime IS NOT NULL
     GROUP BY ev2.eventtype_code
)
 ORDER BY et.eventtype_desc,
          cmp.comp_no;



/* (c) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer

                                      
SELECT c.carn_name AS "Carnival Name",
       to_char(
           c.carn_date,
           'DD MON YYYY'
       ) AS "Carnival Date",
       et.eventtype_desc AS "Event Description",
       CASE
           WHEN COUNT(e.entry_no) = 0 THEN
               'Not offered'
           ELSE
               lpad(
                   to_char(count(e.entry_no)),
                   17
               )
       END AS "Number of Entries",
       CASE
           WHEN COUNT(e.entry_no) = 0 THEN
               ' '
           ELSE
               lpad(
                   to_char(round(
                       COUNT(e.entry_no) * 100.0 /(
                           SELECT COUNT(*)
                             FROM entry e2
                             JOIN event ev2
                           ON e2.event_id = ev2.event_id
                            WHERE ev2.carn_date = c.carn_date
                       ),
                       0
                   )),
                   21
               )
       END AS "% of Carnival Entries"
  FROM carnival c
 CROSS JOIN eventtype et
  LEFT JOIN event ev
ON ev.carn_date = c.carn_date
   AND ev.eventtype_code = et.eventtype_code
  LEFT JOIN entry e
ON e.event_id = ev.event_id
 GROUP BY c.carn_name,
          c.carn_date,
          et.eventtype_desc
 ORDER BY c.carn_date,
          CASE
              WHEN COUNT(e.entry_no) = 0 THEN
                  0
              ELSE
                  1
          END,
          COUNT(e.entry_no) DESC,
          et.eventtype_desc;

