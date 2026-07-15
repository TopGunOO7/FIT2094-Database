--****PLEASE ENTER YOUR DETAILS BELOW****
--T3-rm-dm.sql

--Student ID:  33524769
--Student Name: Gurgobind Singh Waldev Singh 

/* Comments for your marker:




*/

--(a)

DROP SEQUENCE competitor_seq;

DROP SEQUENCE team_seq;

CREATE SEQUENCE competitor_seq START WITH 100 INCREMENT BY 5;

CREATE SEQUENCE team_seq START WITH 100 INCREMENT BY 5;



--(b)


INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( competitor_seq.NEXTVAL,
           'Keith',
           'Rose',
           'M',
           TO_DATE('01/JAN/2004','DD/MON/YYYY'),
           'keith_rose@monash.edu',
           'Y',
           '0422141112' );
INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES (
 (
    SELECT event_id
      FROM event
     WHERE carn_date = (
            SELECT carn_date
              FROM carnival
             WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
        )
       AND eventtype_code = (
        SELECT eventtype_code
          FROM eventtype
         WHERE upper(eventtype_desc) = upper('10 km run')
    )
),
           (
               SELECT nvl(
                   max(e.entry_no),
                   0
               ) + 1
                 FROM entry e
                 JOIN event t
               ON e.event_id = t.event_id
                WHERE t.event_id IN (
                   SELECT event_id
                     FROM event
                    WHERE carn_date = (
                           SELECT carn_date
                             FROM carnival
                            WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025'
                            )
                       )
                      AND eventtype_code = (
                       SELECT eventtype_code
                         FROM eventtype
                        WHERE upper(eventtype_desc) = upper('10 km run')
                   )
               )
           ),
           NULL,
           NULL,
           NULL,
           (
               SELECT comp_no
                 FROM competitor
                WHERE comp_phone = '0422141112'
           ),
           NULL,
           (
               SELECT char_id
                 FROM charity
                WHERE upper(char_name) = upper('Salvation Army')
           ) );


INSERT INTO team (
    team_id,
    team_name,
    carn_date,
    event_id,
    entry_no
) VALUES ( team_seq.NEXTVAL,
           'Super Runners',
           (
               SELECT carn_date
                 FROM carnival
                WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
           ),
           (
               SELECT event_id
                 FROM event
                WHERE carn_date = (
                       SELECT carn_date
                         FROM carnival
                        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025'
                        )
                   )
                  AND eventtype_code = (
                   SELECT eventtype_code
                     FROM eventtype
                    WHERE upper(eventtype_desc) = upper('10 km run')
               )
           ),
           (
               SELECT entry_no
                 FROM entry e
                 JOIN competitor c
               ON e.comp_no = c.comp_no
                WHERE comp_phone = '0422141112'
           ) );


UPDATE entry
   SET
    team_id = (
        SELECT team_id
          FROM team
         WHERE upper(team_name) = upper('Super Runners')
    )
 WHERE event_id = (
        SELECT event_id
          FROM event
         WHERE carn_date = (
                SELECT carn_date
                  FROM carnival
                 WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
            )
           AND eventtype_code = (
            SELECT eventtype_code
              FROM eventtype
             WHERE upper(eventtype_desc) = upper('10 km run')
        )
    )
   AND entry_no = (
    SELECT entry_no
      FROM entry e
      JOIN competitor c
    ON e.comp_no = c.comp_no
     WHERE comp_phone = '0422141112'
);


INSERT INTO competitor (
    comp_no,
    comp_fname,
    comp_lname,
    comp_gender,
    comp_dob,
    comp_email,
    comp_unistatus,
    comp_phone
) VALUES ( competitor_seq.NEXTVAL,
           'Jackson',
           'Bull',
           'M',
           TO_DATE('29/FEB/2004','DD/MON/YYYY'),
           'jackson_bull@monash.edu',
           'Y',
           '0422412524' );


INSERT INTO entry (
    event_id,
    entry_no,
    entry_starttime,
    entry_finishtime,
    entry_elapsedtime,
    comp_no,
    team_id,
    char_id
) VALUES (
 (
    SELECT event_id
      FROM event
     WHERE carn_date = (
            SELECT carn_date
              FROM carnival
             WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
        )
       AND eventtype_code = (
        SELECT eventtype_code
          FROM eventtype
         WHERE upper(eventtype_desc) = upper('10 km run')
    )
),
           (
               SELECT nvl(
                   max(e.entry_no),
                   0
               ) + 1
                 FROM entry e
                 JOIN event t
               ON e.event_id = t.event_id
                WHERE t.event_id IN (
                   SELECT event_id
                     FROM event
                    WHERE carn_date = (
                           SELECT carn_date
                             FROM carnival
                            WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025'
                            )
                       )
                      AND eventtype_code = (
                       SELECT eventtype_code
                         FROM eventtype
                        WHERE upper(eventtype_desc) = upper('10 km run')
                   )
               )
           ),
           NULL,
           NULL,
           NULL,
           (
               SELECT comp_no
                 FROM competitor
                WHERE comp_phone = '0422412524'
           ),
           NULL,
           (
               SELECT char_id
                 FROM charity
                WHERE upper(char_name) = upper('RSPCA')
           ) );


UPDATE entry
   SET
    team_id = (
        SELECT team_id
          FROM team
         WHERE upper(team_name) = upper('Super Runners')
    )
 WHERE event_id = (
        SELECT event_id
          FROM event
         WHERE carn_date = (
                SELECT carn_date
                  FROM carnival
                 WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
            )
           AND eventtype_code = (
            SELECT eventtype_code
              FROM eventtype
             WHERE upper(eventtype_desc) = upper('10 km run')
        )
    )
   AND entry_no = (
    SELECT entry_no
      FROM entry e
      JOIN competitor c
    ON e.comp_no = c.comp_no
     WHERE comp_phone = '0422412524'
);



COMMIT;




--(c)


UPDATE entry
   SET 
    event_id = (
    SELECT event_id
      FROM event
     WHERE carn_date = (
            SELECT carn_date
              FROM carnival
             WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
        )
       AND eventtype_code = (
        SELECT eventtype_code
          FROM eventtype
         WHERE upper(eventtype_desc) = upper('5 km run')
    )
),
       char_id = (
           SELECT char_id
             FROM charity
            WHERE upper(char_name) = upper('Beyond Blue')
       ),
       entry_no = (
           SELECT nvl(
               max(e.entry_no),
               0
           ) + 1
             FROM entry e
             JOIN event t
           ON e.event_id = t.event_id
            WHERE t.event_id IN (
               SELECT event_id
                 FROM event
                WHERE carn_date = (
                       SELECT carn_date
                         FROM carnival
                        WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025'
                        )
                   )
                  AND eventtype_code = (
                   SELECT eventtype_code
                     FROM eventtype
                    WHERE upper(eventtype_desc) = upper('5 km run')
               )
           )
       )
 WHERE comp_no = (
    SELECT comp_no
      FROM competitor
     WHERE comp_phone = '0422412524'
);



COMMIT;





--(d)


UPDATE entry
   SET
    team_id = NULL
 WHERE comp_no = (
        SELECT comp_no
          FROM competitor
         WHERE comp_phone = '0422141112'
    )
   AND event_id = (
    SELECT event_id
      FROM event
     WHERE carn_date = (
            SELECT carn_date
              FROM carnival
             WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
        )
       AND eventtype_code = (
        SELECT eventtype_code
          FROM eventtype
         WHERE upper(eventtype_desc) = upper('10 km run')
    )
);


UPDATE entry
   SET
    team_id = NULL
 WHERE comp_no = (
        SELECT comp_no
          FROM competitor
         WHERE comp_phone = '0422412524'
    )
   AND event_id = (
    SELECT event_id
      FROM event
     WHERE carn_date = (
            SELECT carn_date
              FROM carnival
             WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
        )
       AND eventtype_code = (
        SELECT eventtype_code
          FROM eventtype
         WHERE upper(eventtype_desc) = upper('5 km run')
    )
);


DELETE FROM team
 WHERE team_id = (
        SELECT team_id
          FROM team
         WHERE upper(team_name) = upper('Super Runners')
    )
   AND event_id = (
    SELECT event_id
      FROM event
     WHERE carn_date = (
            SELECT carn_date
              FROM carnival
             WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
        )
       AND eventtype_code = (
        SELECT eventtype_code
          FROM eventtype
         WHERE upper(eventtype_desc) = upper('10 km run')
    )
)
   AND entry_no = (
    SELECT entry_no
      FROM entry e
      JOIN competitor c
    ON e.comp_no = c.comp_no
     WHERE c.comp_phone = '0422141112'
);


DELETE FROM entry
 WHERE comp_no = (
        SELECT comp_no
          FROM competitor
         WHERE comp_phone = '0422141112'
    )
   AND event_id = (
    SELECT event_id
      FROM event
     WHERE carn_date = (
            SELECT carn_date
              FROM carnival
             WHERE upper(carn_name) = upper('RM WINTER SERIES CAULFIELD 2025')
        )
       AND eventtype_code = (
        SELECT eventtype_code
          FROM eventtype
         WHERE upper(eventtype_desc) = upper('10 km run')
    )
);



COMMIT;


