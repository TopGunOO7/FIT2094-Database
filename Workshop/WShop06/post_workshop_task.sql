/*
POST WORKSHOP SQL
Student Editor Name: Gurgobind Singh 
Date Modified: 22/4/2025

*/

/* display SQL command when run*/
SET ECHO ON

/* drop all tables*/
DROP TABLE employee CASCADE CONSTRAINTS PURGE;
DROP TABLE train CASCADE CONSTRAINTS PURGE;

-- TABLE
CREATE TABLE employee (
    emp_no NUMBER(5) NOT NULL,
    emp_fname VARCHAR2(30),
    emp_lname VARCHAR2(30),
    emp_street VARCHAR2(50) NOT NULL,
    emp_town VARCHAR2(30) NOT NULL,
    emp_pcode CHAR(4) NOT NULL,
    emp_dob DATE NOT NULL,
    team_no NUMBER(3),
    mentor_no NUMBER(5)
);

CREATE TABLE team (
    team_no NUMBER(3) NOT NULL,
    emp_no NUMBER(5)
);


-- COMMENTS 
COMMENT ON COLUMN employee.emp_no IS
    'Identifier for employee';

COMMENT ON COLUMN employee.emp_fname IS
    'Employees first name';

COMMENT ON COLUMN employee.emp_lname IS
    'Employees last name';

COMMENT ON COLUMN employee.emp_street IS
    'Employees street name';

COMMENT ON COLUMN employee.emp_town IS
    'Employees town name';

COMMENT ON COLUMN employee.emp_pcode IS
    'Employees post code';

COMMENT ON COLUMN employee.emp_dob IS
    'Employees date of birth';

COMMENT ON COLUMN employee.mentor_no IS
    'Identifier for mentor';

COMMENT ON COLUMN team.team_no IS
    'Identifier for team';


-- PRIMARY KEY
ALTER TABLE employee ADD CONSTRAINT employee_pk PRIMARY KEY (emp_no);
ALTER TABLE team ADD CONSTRAINT team_pk PRIMARY KEY (team_no);



-- FOREIGN KEY
ALTER TABLE team ADD CONSTRAINT employee_team_fk FOREIGN KEY (emp_no)
REFERENCES employee (emp_no) ON DELETE SET NULL;

ALTER TABLE employee ADD CONSTRAINT team_employee_fk FOREIGN KEY (team_no)
REFERENCES team (team_no) ON DELETE SET NULL;

ALTER TABLE employee ADD CONSTRAINT emp_mentors_employee_fk FOREIGN KEY (mentor_no)
REFERENCES employee (mentor_no) ON DELETE SET NULL;






set echo off
