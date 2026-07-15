   set echo on
spool applied7_alter_output.txt

/*
Databases Applied 7
applied7_alter.sql

student id: 33524769
student name: Gurgobind Singh Waldev Singh
last modified date: 15th April 2025

*/

-- Place DROP commands at head of schema file
DROP TABLE unit CASCADE CONSTRAINTS PURGE;
DROP TABLE course CASCADE CONSTRAINTS PURGE;
DROP TABLE course_detail CASCADE CONSTRAINTS PURGE;


-- Task 1 changing table structure
ALTER TABLE unit ADD (
    unit_credit_points NUMBER(2,0) DEFAULT 6 NOT NULL,
    CONSTRAINT chk_unitdreditpoints
        CHECK ( unit_credit_points IN ( 3,
                                        6,
                                        12 ) )
);

COMMENT ON COLUMN unit.unit_credit_points IS
    'unit credit points';



-- Task 2 create course table 
CREATE TABLE course (
    course_code        CHAR(7) NOT NULL,
    course_name        VARCHAR2(50) NOT NULL,
    course_totalpoints NUMBER(3) NOT NULL
);

COMMENT ON COLUMN course.course_code IS
    'course code';
COMMENT ON COLUMN course.course_name IS
    'course name';
COMMENT ON COLUMN course.course_totalpoints IS
    'course total points';

/* Add COURSE constraints here */
ALTER TABLE course ADD CONSTRAINT course_pk PRIMARY KEY ( course_code );



CREATE TABLE course_detail (
    course_code CHAR(7) NOT NULL,
    unit_code   CHAR(7) NOT NULL
);

COMMENT ON COLUMN course_detail.course_code IS
    'course code';
COMMENT ON COLUMN course_detail.unit_code IS
    'unit code';

/* Add COURSE DETAIL constraints here */
ALTER TABLE course_detail
    ADD CONSTRAINT course_coursedetail_fk FOREIGN KEY ( course_code )
        REFERENCES course ( course_code );
ALTER TABLE course_detail
    ADD CONSTRAINT unit_coursedetail_fk FOREIGN KEY ( unit_code )
        REFERENCES unit ( unit_code );





spool off
set echo off