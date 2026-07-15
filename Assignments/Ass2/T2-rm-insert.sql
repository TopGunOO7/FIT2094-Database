/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T2-rm-insert.sql

--Student ID: 33524769
--Student Name: Gurgobind Singh Waldev Singh 

/* Comments for your marker:



*/

-- Task 2 Load the COMPETITOR, ENTRY and TEAM tables with your own
-- test data following the data requirements expressed in the brief

-- =======================================
-- COMPETITOR
-- =======================================

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(1, 'Tony', 'Stark', 'M', to_date('01/MAR/2004', 'DD/MON/YYYY'), 'tony_stark@monash.edu', 'Y', '0112355601');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(2, 'Steve', 'Rogers', 'M', to_date('08/JUL/1996', 'DD/MON/YYYY'), 'steve_rogers@gmail.com', 'N', '0112355602');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(3, 'Peter', 'Parker', 'M', to_date('10/AUG/2004', 'DD/MON/YYYY'), 'peter_parker@gmail.com', 'N', '0112355603');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(4, 'Natasha', 'Romanoff', 'F', to_date('03/DEC/1995', 'DD/MON/YYYY'), 'natasha_romanoff@yahoo.com', 'N', '0112355604');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(5, 'Bruce', 'Banner', 'M', to_date('18/DEC/1995', 'DD/MON/YYYY'), 'bruce_banner@monash.edu', 'Y', '0112355605');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(6, 'Clint', 'Barton', 'M', to_date('07/JAN/2004', 'DD/MON/YYYY'), 'clint_barton@gmail.com', 'N', '0112355606');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(7, 'Stephen', 'Strange', 'M', to_date('18/NOV/1995', 'DD/MON/YYYY'), 'stephen_strange@yahoo.com', 'N', '0112355607');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(8, 'Wanda', 'Maximoff', 'F', to_date('10/FEB/1996', 'DD/MON/YYYY'), 'wanda_maximoff@monash.edu', 'Y', '0112355608');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(9, 'Nick', 'Fury', 'M', to_date('04/JUN/1995', 'DD/MON/YYYY'), 'nick_fury@gmail.com', 'N', '0112355609');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(10, 'Thor', 'Odinson', 'M', to_date('01/JAN/1997', 'DD/MON/YYYY'), 'thor_odinson@monash.edu', 'Y', '0112355610');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(11, 'Loki', 'Odinson', 'M', to_date('01/APR/1998', 'DD/MON/YYYY'), 'loki@gmail.com', 'N', '0112355611');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(12, 'Valkyrie', 'Asgard', 'F', to_date('08/AUG/1999', 'DD/MON/YYYY'), 'valkyrie@monash.edu', 'Y', '0112355612');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(13, 'Scott', 'Lang', 'M', to_date('06/APR/2004', 'DD/MON/YYYY'), 'scott_lang@monash.edu', 'Y', '0112355613');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(14, 'Hope', 'van Dyne', 'F', to_date('10/JAN/2002', 'DD/MON/YYYY'), 'hope_van_dyne@yahoo.com', 'N', '0112355614');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(15, 'Carol', 'Danvers', 'U', to_date('17/DEC/1995', 'DD/MON/YYYY'), 'carol_danvers@monash.edu', 'Y', '0112355615');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(16, 'Sam', 'Wilson', 'M', to_date('23/SEP/1996', 'DD/MON/YYYY'), 'sam_wilson@gmail.com', 'N', '0112355616');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(17, 'Bucky', 'Barnes', 'M', to_date('10/JUN/2003', 'DD/MON/YYYY'), 'bucky_barnes@gmail.com', 'N', '0112355617');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(18, 'Shuri', 'Wakanda', 'F', to_date('05/JUL/2001', 'DD/MON/YYYY'), 'shuri@monash.edu', 'Y', '0112355618');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(19, 'Tchalla', 'Wakanda', 'M', to_date('29/NOV/1995', 'DD/MON/YYYY'), 'tchalla@monash.edu', 'Y', '0112355619');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(20, 'Thanos', 'Titan', 'M', to_date('15/JUN/1995', 'DD/MON/YYYY'), 'thanos@gmail.com', 'N', '0112355620');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(21, 'Peter', 'Quill', 'M', to_date('01/DEC/1998', 'DD/MON/YYYY'), 'quill@monash.edu', 'Y', '0112355621');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(22, 'Gamora', 'Zen', 'F', to_date('15/OCT/1996', 'DD/MON/YYYY'), 'gamora@monash.edu', 'Y', '0112355622');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(23, 'Mantis', NULL, 'F', to_date('09/JUN/1995', 'DD/MON/YYYY'), 'mantis@monash.edu', 'Y', '0112355623');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(24, 'Drax', 'Destroyer', 'M', to_date('27/MAR/1997', 'DD/MON/YYYY'), 'drax@gmail.com', 'N', '0112355624');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(25, 'Nebula', 'Zen', 'U', to_date('12/AUG/1997', 'DD/MON/YYYY'), 'nebula@monash.edu', 'Y', '0112355625');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(26, 'Rocket', 'Raccoon', 'M', to_date('05/MAY/1995', 'DD/MON/YYYY'), 'rocket@gmail.com', 'N', '0112355626');

INSERT INTO competitor (comp_no, comp_fname, comp_lname, comp_gender, comp_dob, comp_email, comp_unistatus, comp_phone) VALUES
(27, 'Groot', NULL, 'U', to_date('01/JUN/2000', 'DD/MON/YYYY'), 'groot@monash.edu', 'Y', '0112355627');






-- =======================================
-- ENTRY
-- =======================================


INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 1, TO_DATE('09:30:05','HH24:MI:SS'), TO_DATE('09:52:05','HH24:MI:SS'), TO_DATE('00:22:00','HH24:MI:SS'), 1, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 2, TO_DATE('09:30:12','HH24:MI:SS'), TO_DATE('09:53:42','HH24:MI:SS'), TO_DATE('00:23:30','HH24:MI:SS'), 2, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 3, TO_DATE('09:30:40','HH24:MI:SS'), TO_DATE('10:05:00','HH24:MI:SS'), TO_DATE('00:34:20','HH24:MI:SS'), 3, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 4, TO_DATE('09:30:30','HH24:MI:SS'), TO_DATE('10:03:00','HH24:MI:SS'), TO_DATE('00:32:30','HH24:MI:SS'), 4, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 5, TO_DATE('09:30:28','HH24:MI:SS'), TO_DATE('09:54:30','HH24:MI:SS'), TO_DATE('00:24:02','HH24:MI:SS'), 5, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 6, TO_DATE('09:30:10','HH24:MI:SS'), TO_DATE('10:05:00','HH24:MI:SS'), TO_DATE('00:34:50','HH24:MI:SS'), 6, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 7, TO_DATE('09:31:00','HH24:MI:SS'), TO_DATE('10:07:30','HH24:MI:SS'), TO_DATE('00:36:30','HH24:MI:SS'), 7, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 8, TO_DATE('09:32:00','HH24:MI:SS'), TO_DATE('10:06:30','HH24:MI:SS'), TO_DATE('00:34:30','HH24:MI:SS'), 8, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 9, TO_DATE('09:30:20','HH24:MI:SS'), TO_DATE('10:05:00','HH24:MI:SS'), TO_DATE('00:34:40','HH24:MI:SS'), 9, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 10, TO_DATE('09:34:00','HH24:MI:SS'), TO_DATE('10:03:45','HH24:MI:SS'), TO_DATE('00:29:45','HH24:MI:SS'), 10, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 11, TO_DATE('09:32:00','HH24:MI:SS'), TO_DATE('09:57:30','HH24:MI:SS'), TO_DATE('00:25:30','HH24:MI:SS'), 11, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 12, NULL, NULL, NULL, 12, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 13, NULL, NULL, NULL, 13, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 14, TO_DATE('09:30:05','HH24:MI:SS'), TO_DATE('09:58:05','HH24:MI:SS'), TO_DATE('00:28:00','HH24:MI:SS'), 14, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 15, TO_DATE('09:31:20','HH24:MI:SS'), TO_DATE('10:01:20','HH24:MI:SS'), TO_DATE('00:30:00','HH24:MI:SS'), 15, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 16, TO_DATE('09:32:00','HH24:MI:SS'), TO_DATE('10:01:15','HH24:MI:SS'), TO_DATE('00:29:15','HH24:MI:SS'), 16, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 17, TO_DATE('09:33:15','HH24:MI:SS'), TO_DATE('10:03:45','HH24:MI:SS'), TO_DATE('00:30:30','HH24:MI:SS'), 17, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 18, TO_DATE('09:34:00','HH24:MI:SS'), TO_DATE('10:02:30','HH24:MI:SS'), TO_DATE('00:28:30','HH24:MI:SS'), 18, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 19, TO_DATE('09:30:20','HH24:MI:SS'), TO_DATE('09:56:00','HH24:MI:SS'), TO_DATE('00:25:40','HH24:MI:SS'), 19, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (1, 20, TO_DATE('09:30:55','HH24:MI:SS'), TO_DATE('10:07:30','HH24:MI:SS'), TO_DATE('00:36:35','HH24:MI:SS'), 20, NULL, 4);



INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 1, TO_DATE('08:30:12','HH24:MI:SS'), TO_DATE('09:15:12','HH24:MI:SS'), TO_DATE('00:45:00','HH24:MI:SS'), 1, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 2, TO_DATE('08:31:05','HH24:MI:SS'), TO_DATE('09:29:05','HH24:MI:SS'), TO_DATE('00:58:00','HH24:MI:SS'), 2, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 3, TO_DATE('08:32:40','HH24:MI:SS'), TO_DATE('09:37:40','HH24:MI:SS'), TO_DATE('01:05:00','HH24:MI:SS'), 3, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 4, TO_DATE('08:33:20','HH24:MI:SS'), TO_DATE('09:43:20','HH24:MI:SS'), TO_DATE('01:10:00','HH24:MI:SS'), 4, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 5, TO_DATE('08:34:00','HH24:MI:SS'), TO_DATE('09:46:00','HH24:MI:SS'), TO_DATE('01:12:00','HH24:MI:SS'), 5, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 6, NULL, NULL, NULL, 6, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 7, TO_DATE('08:34:30','HH24:MI:SS'), TO_DATE('09:29:30','HH24:MI:SS'), TO_DATE('00:55:00','HH24:MI:SS'), 7, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 8, TO_DATE('08:35:10','HH24:MI:SS'), TO_DATE('09:22:10','HH24:MI:SS'), TO_DATE('00:47:00','HH24:MI:SS'), 8, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 9, TO_DATE('08:36:00','HH24:MI:SS'), TO_DATE('09:39:00','HH24:MI:SS'), TO_DATE('01:03:00','HH24:MI:SS'), 9, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 10, TO_DATE('08:37:03','HH24:MI:SS'), TO_DATE('09:36:03','HH24:MI:SS'), TO_DATE('00:59:00','HH24:MI:SS'), 10, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 11, TO_DATE('08:38:00','HH24:MI:SS'), TO_DATE('09:25:00','HH24:MI:SS'), TO_DATE('00:47:00','HH24:MI:SS'), 11, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 12, TO_DATE('08:38:45','HH24:MI:SS'), TO_DATE('09:32:45','HH24:MI:SS'), TO_DATE('00:54:00','HH24:MI:SS'), 12, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 13, TO_DATE('08:39:15','HH24:MI:SS'), TO_DATE('09:36:15','HH24:MI:SS'), TO_DATE('00:57:00','HH24:MI:SS'), 13, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 14, TO_DATE('08:40:00','HH24:MI:SS'), TO_DATE('09:41:00','HH24:MI:SS'), TO_DATE('01:01:00','HH24:MI:SS'), 14, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 15, TO_DATE('08:41:10','HH24:MI:SS'), TO_DATE('09:42:40','HH24:MI:SS'), TO_DATE('01:01:30','HH24:MI:SS'), 15, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 16, NULL, NULL, NULL, 16, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 17, TO_DATE('08:45:00','HH24:MI:SS'), TO_DATE('09:48:00','HH24:MI:SS'), TO_DATE('01:03:00','HH24:MI:SS'), 20, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 18, TO_DATE('08:46:00','HH24:MI:SS'), TO_DATE('09:52:00','HH24:MI:SS'), TO_DATE('01:06:00','HH24:MI:SS'), 21, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 19, TO_DATE('08:46:40','HH24:MI:SS'), TO_DATE('09:55:40','HH24:MI:SS'), TO_DATE('01:09:00','HH24:MI:SS'), 22, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 20, TO_DATE('08:47:20','HH24:MI:SS'), TO_DATE('09:50:20','HH24:MI:SS'), TO_DATE('01:03:00','HH24:MI:SS'), 23, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 21, TO_DATE('08:48:00','HH24:MI:SS'), TO_DATE('09:58:00','HH24:MI:SS'), TO_DATE('01:10:00','HH24:MI:SS'), 24, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 22, TO_DATE('08:49:00','HH24:MI:SS'), TO_DATE('10:00:00','HH24:MI:SS'), TO_DATE('01:11:00','HH24:MI:SS'), 25, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 23, TO_DATE('08:50:00','HH24:MI:SS'), TO_DATE('09:45:30','HH24:MI:SS'), TO_DATE('00:55:30','HH24:MI:SS'), 26, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (4, 24, TO_DATE('08:51:10','HH24:MI:SS'), TO_DATE('09:51:10','HH24:MI:SS'), TO_DATE('01:00:00','HH24:MI:SS'), 27, NULL, 4);



INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (6, 1, TO_DATE('08:30:30','HH24:MI:SS'), TO_DATE('08:50:00','HH24:MI:SS'), TO_DATE('00:19:30','HH24:MI:SS'), 27, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (6, 2, TO_DATE('08:30:45','HH24:MI:SS'), TO_DATE('08:46:10','HH24:MI:SS'), TO_DATE('00:15:25','HH24:MI:SS'), 26, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (6, 3, TO_DATE('08:31:10','HH24:MI:SS'), TO_DATE('08:52:10','HH24:MI:SS'), TO_DATE('00:21:00','HH24:MI:SS'), 25, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (6, 4, TO_DATE('08:31:20','HH24:MI:SS'), TO_DATE('08:47:00','HH24:MI:SS'), TO_DATE('00:15:40','HH24:MI:SS'), 24, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (6, 5, TO_DATE('08:31:50','HH24:MI:SS'), TO_DATE('08:47:10','HH24:MI:SS'), TO_DATE('00:15:20','HH24:MI:SS'), 23, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (6, 6, TO_DATE('08:32:10','HH24:MI:SS'), TO_DATE('08:52:30','HH24:MI:SS'), TO_DATE('00:20:20','HH24:MI:SS'), 22, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (6, 7, TO_DATE('08:32:15','HH24:MI:SS'), TO_DATE('08:52:30','HH24:MI:SS'), TO_DATE('00:20:15','HH24:MI:SS'), 21, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (6, 8, TO_DATE('08:32:30','HH24:MI:SS'), TO_DATE('08:51:10','HH24:MI:SS'), TO_DATE('00:18:40','HH24:MI:SS'), 20, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (6, 9, TO_DATE('08:32:45','HH24:MI:SS'), TO_DATE('08:53:20','HH24:MI:SS'), TO_DATE('00:20:35','HH24:MI:SS'), 19, NULL, 2);



INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (7, 1, TO_DATE('08:30:10','HH24:MI:SS'), TO_DATE('08:53:15','HH24:MI:SS'), TO_DATE('00:23:05','HH24:MI:SS'), 1, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (7, 2, TO_DATE('08:30:25','HH24:MI:SS'), TO_DATE('08:57:50','HH24:MI:SS'), TO_DATE('00:27:25','HH24:MI:SS'), 2, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (7, 3, TO_DATE('08:30:45','HH24:MI:SS'), TO_DATE('09:15:30','HH24:MI:SS'), TO_DATE('00:44:45','HH24:MI:SS'), 3, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (7, 4, TO_DATE('08:30:35','HH24:MI:SS'), TO_DATE('08:59:00','HH24:MI:SS'), TO_DATE('00:28:25','HH24:MI:SS'), 4, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (7, 5, TO_DATE('08:30:20','HH24:MI:SS'), TO_DATE('08:59:40','HH24:MI:SS'), TO_DATE('00:29:20','HH24:MI:SS'), 5, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (7, 6, TO_DATE('08:31:00','HH24:MI:SS'), TO_DATE('09:10:15','HH24:MI:SS'), TO_DATE('00:39:15','HH24:MI:SS'), 6, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (7, 7, TO_DATE('08:31:20','HH24:MI:SS'), TO_DATE('09:00:20','HH24:MI:SS'), TO_DATE('00:29:00','HH24:MI:SS'), 7, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (7, 8, TO_DATE('08:31:35','HH24:MI:SS'), TO_DATE('09:03:00','HH24:MI:SS'), TO_DATE('00:31:25','HH24:MI:SS'), 8, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (7, 9, TO_DATE('08:31:50','HH24:MI:SS'), TO_DATE('09:02:45','HH24:MI:SS'), TO_DATE('00:30:55','HH24:MI:SS'), 9, NULL, 3);




INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (9, 1, TO_DATE('08:00:10','HH24:MI:SS'), TO_DATE('09:52:15','HH24:MI:SS'), TO_DATE('01:52:05','HH24:MI:SS'), 10, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (9, 2, TO_DATE('08:00:50','HH24:MI:SS'), TO_DATE('09:55:00','HH24:MI:SS'), TO_DATE('01:54:10','HH24:MI:SS'), 11, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (9, 3, TO_DATE('08:01:05','HH24:MI:SS'), TO_DATE('10:03:50','HH24:MI:SS'), TO_DATE('02:02:45','HH24:MI:SS'), 12, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (9, 4, TO_DATE('08:02:10','HH24:MI:SS'), TO_DATE('10:30:40','HH24:MI:SS'), TO_DATE('02:28:30','HH24:MI:SS'), 13, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (9, 5, TO_DATE('08:01:45','HH24:MI:SS'), TO_DATE('10:30:00','HH24:MI:SS'), TO_DATE('02:28:15','HH24:MI:SS'), 14, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (9, 6, TO_DATE('08:00:30','HH24:MI:SS'), NULL, NULL, 15, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (9, 7, TO_DATE('08:15:10','HH24:MI:SS'), NULL, NULL, 16, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (9, 8, TO_DATE('08:02:55','HH24:MI:SS'), TO_DATE('10:36:40','HH24:MI:SS'), TO_DATE('02:33:45','HH24:MI:SS'), 17, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (9, 9, TO_DATE('08:03:20','HH24:MI:SS'), TO_DATE('09:53:30','HH24:MI:SS'), TO_DATE('01:50:10','HH24:MI:SS'), 18, NULL, 1);




INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (10, 1, TO_DATE('08:00:10','HH24:MI:SS'), TO_DATE('08:17:00','HH24:MI:SS'), TO_DATE('00:16:50','HH24:MI:SS'), 13, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (10, 2, TO_DATE('08:00:45','HH24:MI:SS'), TO_DATE('08:18:40','HH24:MI:SS'), TO_DATE('00:17:55','HH24:MI:SS'), 14, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (10, 3, TO_DATE('08:00:30','HH24:MI:SS'), TO_DATE('08:18:40','HH24:MI:SS'), TO_DATE('00:18:10','HH24:MI:SS'), 16, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (10, 4, TO_DATE('08:00:15','HH24:MI:SS'), TO_DATE('08:17:50','HH24:MI:SS'), TO_DATE('00:17:35','HH24:MI:SS'), 18, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (10, 5, TO_DATE('08:01:05','HH24:MI:SS'), TO_DATE('08:19:00','HH24:MI:SS'), TO_DATE('00:17:55','HH24:MI:SS'), 17, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (10, 6, TO_DATE('08:02:10','HH24:MI:SS'), TO_DATE('08:20:00','HH24:MI:SS'), TO_DATE('00:17:50','HH24:MI:SS'), 19, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (10, 7, TO_DATE('08:00:20','HH24:MI:SS'), TO_DATE('08:18:50','HH24:MI:SS'), TO_DATE('00:18:30','HH24:MI:SS'), 20, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (10, 8, TO_DATE('08:00:05','HH24:MI:SS'), TO_DATE('08:17:00','HH24:MI:SS'), TO_DATE('00:16:55','HH24:MI:SS'), 27, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (10, 9, NULL, NULL, NULL, 26, NULL, 4);



INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 1, TO_DATE('07:45:05','HH24:MI:SS'), TO_DATE('11:01:05','HH24:MI:SS'), TO_DATE('03:16:00','HH24:MI:SS'), 9, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 2, TO_DATE('07:45:12','HH24:MI:SS'), TO_DATE('12:03:22','HH24:MI:SS'), TO_DATE('04:18:10','HH24:MI:SS'), 2, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 3, TO_DATE('07:45:18','HH24:MI:SS'), TO_DATE('11:12:00','HH24:MI:SS'), TO_DATE('03:26:42','HH24:MI:SS'), 3, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 4, TO_DATE('07:45:25','HH24:MI:SS'), TO_DATE('12:33:40','HH24:MI:SS'), TO_DATE('04:48:15','HH24:MI:SS'), 4, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 5, TO_DATE('07:45:10','HH24:MI:SS'), TO_DATE('11:06:30','HH24:MI:SS'), TO_DATE('03:21:20','HH24:MI:SS'), 5, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 6, TO_DATE('07:45:30','HH24:MI:SS'), TO_DATE('11:45:30','HH24:MI:SS'), TO_DATE('04:00:00','HH24:MI:SS'), 6, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 7, TO_DATE('07:45:08','HH24:MI:SS'), TO_DATE('12:40:00','HH24:MI:SS'), TO_DATE('04:54:52','HH24:MI:SS'), 7, NULL, 3);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 8, TO_DATE('07:45:15','HH24:MI:SS'), TO_DATE('11:30:45','HH24:MI:SS'), TO_DATE('03:45:30','HH24:MI:SS'), 8, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 9, TO_DATE('07:45:07','HH24:MI:SS'), TO_DATE('11:00:27','HH24:MI:SS'), TO_DATE('03:15:20','HH24:MI:SS'), 1, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 10, TO_DATE('07:45:19','HH24:MI:SS'), TO_DATE('12:10:20','HH24:MI:SS'), TO_DATE('04:25:01','HH24:MI:SS'), 10, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 11, TO_DATE('07:45:03','HH24:MI:SS'), TO_DATE('11:53:35','HH24:MI:SS'), TO_DATE('04:08:32','HH24:MI:SS'), 11, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 12, TO_DATE('07:45:30','HH24:MI:SS'), NULL, NULL, 12, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 13, TO_DATE('07:45:10','HH24:MI:SS'), NULL, NULL, 15, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 14, TO_DATE('07:45:35','HH24:MI:SS'), NULL, NULL, 22, NULL, NULL);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (11, 15, TO_DATE('07:45:19','HH24:MI:SS'), NULL, NULL, 23, NULL, 1);



INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (14, 1, NULL, NULL, NULL, 27, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (14, 2, NULL, NULL, NULL, 5, NULL, 2);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (14, 3, NULL, NULL, NULL, 16, NULL, 1);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (14, 4, NULL, NULL, NULL, 18, NULL, 4);

INSERT INTO entry (event_id, entry_no, entry_starttime, entry_finishtime, entry_elapsedtime, comp_no, team_id, char_id)
VALUES (14, 5, NULL, NULL, NULL, 24, NULL, 3);




-- =======================================
-- TEAM
-- =======================================

INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no)
VALUES (1, 'Avengers', TO_DATE('22/SEP/2024','DD/MON/YYYY'), 1, 1);

INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no)
VALUES (2, 'Guardians Of The Galaxy', TO_DATE('05/OCT/2024','DD/MON/YYYY'), 4, 18);

INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no)
VALUES (3, 'Marvels', TO_DATE('02/FEB/2025','DD/MON/YYYY'), 7, 9);

INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no)
VALUES (4, 'Infinity Wars', TO_DATE('02/FEB/2025','DD/MON/YYYY'), 9, 1);

INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no)
VALUES (5, 'Avengers', TO_DATE('15/MAR/2025','DD/MON/YYYY'), 10, 1);

INSERT INTO team (team_id, team_name, carn_date, event_id, entry_no)
VALUES (6, 'Guardians Of The Galaxy', TO_DATE('15/MAR/2025','DD/MON/YYYY'), 11, 10);



UPDATE entry
SET team_id = 1
WHERE event_id = 1 AND entry_no = 1;

UPDATE entry
SET team_id = 1
WHERE event_id = 1 AND entry_no = 2;

UPDATE entry
SET team_id = 1
WHERE event_id = 1 AND entry_no = 3;

UPDATE entry
SET team_id = 1
WHERE event_id = 1 AND entry_no = 4;

UPDATE entry
SET team_id = 1
WHERE event_id = 1 AND entry_no = 5;

UPDATE entry
SET team_id = 1
WHERE event_id = 1 AND entry_no = 6;

UPDATE entry
SET team_id = 1
WHERE event_id = 1 AND entry_no = 7;


UPDATE entry
SET team_id = 2
WHERE event_id = 4 AND entry_no = 18;

UPDATE entry
SET team_id = 2
WHERE event_id = 4 AND entry_no = 19;

UPDATE entry
SET team_id = 2
WHERE event_id = 4 AND entry_no = 20;

UPDATE entry
SET team_id = 2
WHERE event_id = 4 AND entry_no = 21;

UPDATE entry
SET team_id = 2
WHERE event_id = 4 AND entry_no = 22;

UPDATE entry
SET team_id = 2
WHERE event_id = 4 AND entry_no = 23;

UPDATE entry
SET team_id = 2
WHERE event_id = 4 AND entry_no = 24;


UPDATE entry
SET team_id = 3
WHERE event_id = 7 AND entry_no = 9;

UPDATE entry
SET team_id = 3
WHERE event_id = 7 AND entry_no = 8;

UPDATE entry
SET team_id = 3
WHERE event_id = 7 AND entry_no = 7;


UPDATE entry
SET team_id = 4
WHERE event_id = 9 AND entry_no = 1;

UPDATE entry
SET team_id = 4
WHERE event_id = 9 AND entry_no = 2;

UPDATE entry
SET team_id = 4
WHERE event_id = 9 AND entry_no = 3;


UPDATE entry
SET team_id = 5
WHERE event_id = 10 AND entry_no = 1;

UPDATE entry
SET team_id = 5
WHERE event_id = 10 AND entry_no = 2;

UPDATE entry
SET team_id = 5
WHERE event_id = 10 AND entry_no = 3;


UPDATE entry
SET team_id = 6
WHERE event_id = 11 AND entry_no = 10;

UPDATE entry
SET team_id = 6
WHERE event_id = 11 AND entry_no = 11;

UPDATE entry
SET team_id = 6
WHERE event_id = 11 AND entry_no = 14;

UPDATE entry
SET team_id = 6
WHERE event_id = 11 AND entry_no = 15;









COMMIT;
