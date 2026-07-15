--****PLEASE ENTER YOUR DETAILS BELOW****
--T4-rm-mods.sql

--Student ID:  33524769
--Student Name: Gurgobind Singh Waldev Singh 

/* Comments for your marker:




*/

--(a)


ALTER TABLE competitor ADD comp_completed_events NUMBER(3);


COMMENT ON COLUMN competitor.comp_completed_events IS
    'Total number of completed events for each competitor';


UPDATE competitor c
   SET
    comp_completed_events = (
        SELECT COUNT(*)
          FROM entry e
         WHERE e.comp_no = c.comp_no
           AND e.entry_finishtime IS NOT NULL
    );



COMMIT;



SELECT comp_no,
       comp_fname,
       comp_lname,
       comp_completed_events
  FROM competitor
 ORDER BY comp_no;



DESC competitor;






--(b)


DROP TABLE entry_charity CASCADE CONSTRAINTS PURGE;

CREATE TABLE entry_charity (
    event_id             NUMBER(6) NOT NULL,
    entry_no             NUMBER(5) NOT NULL,
    char_id              NUMBER(3) NOT NULL,
    char_fund_percentage NUMBER(3) NOT NULL
);


COMMENT ON COLUMN entry_charity.event_id IS
    'Event id (unique identifier for an event)';

COMMENT ON COLUMN entry_charity.entry_no IS
    'Entry number (unique only within an event)';

COMMENT ON COLUMN entry_charity.char_id IS
    'Charity unique identifier';

COMMENT ON COLUMN entry_charity.char_fund_percentage IS
    'Percentage (0-100) of total funds donated to the specified charity';


ALTER TABLE entry_charity
    ADD CONSTRAINT entry_charity_pk PRIMARY KEY ( event_id,
                                                  entry_no,
                                                  char_id );


ALTER TABLE entry_charity
    ADD CONSTRAINT ck_char_fund_percentage CHECK ( char_fund_percentage BETWEEN 0 AND
    100 );


ALTER TABLE entry_charity
    ADD CONSTRAINT entry_charity_entry_fk
        FOREIGN KEY ( event_id,
                      entry_no )
            REFERENCES entry ( event_id,
                               entry_no );

ALTER TABLE entry_charity
    ADD CONSTRAINT entry_charity_charity_fk FOREIGN KEY ( char_id )
        REFERENCES charity ( char_id );




INSERT INTO entry_charity (
    event_id,
    entry_no,
    char_id,
    char_fund_percentage
)
    SELECT event_id,
           entry_no,
           char_id,
           100
      FROM entry
     WHERE char_id IS NOT NULL;


ALTER TABLE entry DROP COLUMN char_id; 



COMMIT;



SELECT *
  FROM entry_charity
 ORDER BY event_id;



DESC entry_charity;









