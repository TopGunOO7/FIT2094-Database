/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T6-rm-json.sql

--Student ID: 33524769
--Student Name: Gurgobind Singh Waldev Singh 


/* Comments for your marker:




*/


-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer


SELECT
    JSON_OBJECT(
        '_id' VALUE t.team_id,
                'carn_name' VALUE c.carn_name,
                'carn_date' VALUE to_char(
            c.carn_date,
            'DD-Mon-YYYY'
        ),
                'team_name' VALUE t.team_name,
                'team_leader' VALUE
            JSON_OBJECT(
                'name' VALUE TRIM(nvl(
                    tlead.comp_fname,
                    ''
                )
                                  || ' '
                                  || nvl(
                    tlead.comp_lname,
                    ''
                )),
                        'phone' VALUE tlead.comp_phone,
                        'email' VALUE tlead.comp_email
            ),
                'team_no_of_members' VALUE COUNT(DISTINCT e.entry_no),
                'team_members' VALUE JSON_ARRAYAGG(
            JSON_OBJECT(
                'competitor_name' VALUE TRIM(nvl(
                    cmp.comp_fname,
                    ''
                )
                                             || ' '
                                             || nvl(
                    cmp.comp_lname,
                    ''
                )),
                        'competitor_phone' VALUE cmp.comp_phone,
                        'event_type' VALUE et.eventtype_desc,
                        'entry_no' VALUE e.entry_no,
                        'starttime' VALUE nvl(
                    to_char(
                        e.entry_starttime,
                        'HH24:MI:SS'
                    ),
                    '-'
                ),
                        'finishtime' VALUE nvl(
                    to_char(
                        e.entry_finishtime,
                        'HH24:MI:SS'
                    ),
                    '-'
                ),
                        'elapsedtime' VALUE nvl(
                    to_char(
                        e.entry_elapsedtime,
                        'HH24:MI:SS'
                    ),
                    '-'
                )
            )
        )
    FORMAT JSON)
    || ','
  FROM team t
  JOIN entry tl_entry
ON t.event_id = tl_entry.event_id
   AND t.entry_no = tl_entry.entry_no
  JOIN competitor tlead
ON tlead.comp_no = tl_entry.comp_no
  JOIN entry e
ON e.team_id = t.team_id
  JOIN competitor cmp
ON cmp.comp_no = e.comp_no
  JOIN event ev
ON ev.event_id = e.event_id
  JOIN carnival c
ON c.carn_date = ev.carn_date
  JOIN eventtype et
ON et.eventtype_code = ev.eventtype_code
 GROUP BY t.team_id,
          c.carn_name,
          c.carn_date,
          t.team_name,
          tlead.comp_fname,
          tlead.comp_lname,
          tlead.comp_phone,
          tlead.comp_email
 ORDER BY t.team_id;







