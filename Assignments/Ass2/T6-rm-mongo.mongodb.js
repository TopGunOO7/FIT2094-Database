// *****PLEASE ENTER YOUR DETAILS BELOW*****
// T6-rm-mongo.mongodb.js

// Student ID: 33524769
// Student Name: Gurgobind Singh Waldev Singh 

// Comments for your marker:

// ===================================================================================
// DO NOT modify or remove any of the comments below (items marked with //)
// ===================================================================================

// Use (connect to) your database - you MUST update xyz001
// with your authcate username

use("gwal0022");

// (b)
// PLEASE PLACE REQUIRED MONGODB COMMAND TO CREATE THE COLLECTION HERE
// YOU MAY PICK ANY COLLECTION NAME
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer

// Drop collection

db.team_info.drop();

// Create collection and insert documents

db.team_info.insertMany([{ "_id": 1, "carn_name": "RM Spring Series Clayton 2024", "carn_date": "22-Sep-2024", "team_name": "Avengers", "team_leader": { "name": "Tony Stark", "phone": "0112355601", "email": "tony_stark@monash.edu" }, "team_no_of_members": 7, "team_members": [{ "competitor_name": "Clint Barton", "competitor_phone": "0112355606", "event_type": "5 Km Run", "entry_no": 6, "starttime": "09:30:10", "finishtime": "10:05:00", "elapsedtime": "00:34:50" }, { "competitor_name": "Stephen Strange", "competitor_phone": "0112355607", "event_type": "5 Km Run", "entry_no": 7, "starttime": "09:31:00", "finishtime": "10:07:30", "elapsedtime": "00:36:30" }, { "competitor_name": "Tony Stark", "competitor_phone": "0112355601", "event_type": "5 Km Run", "entry_no": 1, "starttime": "09:30:05", "finishtime": "09:52:05", "elapsedtime": "00:22:00" }, { "competitor_name": "Steve Rogers", "competitor_phone": "0112355602", "event_type": "5 Km Run", "entry_no": 2, "starttime": "09:30:12", "finishtime": "09:53:42", "elapsedtime": "00:23:30" }, { "competitor_name": "Peter Parker", "competitor_phone": "0112355603", "event_type": "5 Km Run", "entry_no": 3, "starttime": "09:30:40", "finishtime": "10:05:00", "elapsedtime": "00:34:20" }, { "competitor_name": "Natasha Romanoff", "competitor_phone": "0112355604", "event_type": "5 Km Run", "entry_no": 4, "starttime": "09:30:30", "finishtime": "10:03:00", "elapsedtime": "00:32:30" }, { "competitor_name": "Bruce Banner", "competitor_phone": "0112355605", "event_type": "5 Km Run", "entry_no": 5, "starttime": "09:30:28", "finishtime": "09:54:30", "elapsedtime": "00:24:02" }] },
{ "_id": 2, "carn_name": "RM Spring Series Caulfield 2024", "carn_date": "05-Oct-2024", "team_name": "Guardians Of The Galaxy", "team_leader": { "name": "Peter Quill", "phone": "0112355621", "email": "quill@monash.edu" }, "team_no_of_members": 7, "team_members": [{ "competitor_name": "Rocket Raccoon", "competitor_phone": "0112355626", "event_type": "10 Km Run", "entry_no": 23, "starttime": "08:50:00", "finishtime": "09:45:30", "elapsedtime": "00:55:30" }, { "competitor_name": "Groot", "competitor_phone": "0112355627", "event_type": "10 Km Run", "entry_no": 24, "starttime": "08:51:10", "finishtime": "09:51:10", "elapsedtime": "01:00:00" }, { "competitor_name": "Peter Quill", "competitor_phone": "0112355621", "event_type": "10 Km Run", "entry_no": 18, "starttime": "08:46:00", "finishtime": "09:52:00", "elapsedtime": "01:06:00" }, { "competitor_name": "Gamora Zen", "competitor_phone": "0112355622", "event_type": "10 Km Run", "entry_no": 19, "starttime": "08:46:40", "finishtime": "09:55:40", "elapsedtime": "01:09:00" }, { "competitor_name": "Mantis", "competitor_phone": "0112355623", "event_type": "10 Km Run", "entry_no": 20, "starttime": "08:47:20", "finishtime": "09:50:20", "elapsedtime": "01:03:00" }, { "competitor_name": "Drax Destroyer", "competitor_phone": "0112355624", "event_type": "10 Km Run", "entry_no": 21, "starttime": "08:48:00", "finishtime": "09:58:00", "elapsedtime": "01:10:00" }, { "competitor_name": "Nebula Zen", "competitor_phone": "0112355625", "event_type": "10 Km Run", "entry_no": 22, "starttime": "08:49:00", "finishtime": "10:00:00", "elapsedtime": "01:11:00" }] },
{ "_id": 3, "carn_name": "RM Summer Series Caulfield 2025", "carn_date": "02-Feb-2025", "team_name": "Marvels", "team_leader": { "name": "Nick Fury", "phone": "0112355609", "email": "nick_fury@gmail.com" }, "team_no_of_members": 3, "team_members": [{ "competitor_name": "Stephen Strange", "competitor_phone": "0112355607", "event_type": "5 Km Run", "entry_no": 7, "starttime": "08:31:20", "finishtime": "09:00:20", "elapsedtime": "00:29:00" }, { "competitor_name": "Nick Fury", "competitor_phone": "0112355609", "event_type": "5 Km Run", "entry_no": 9, "starttime": "08:31:50", "finishtime": "09:02:45", "elapsedtime": "00:30:55" }, { "competitor_name": "Wanda Maximoff", "competitor_phone": "0112355608", "event_type": "5 Km Run", "entry_no": 8, "starttime": "08:31:35", "finishtime": "09:03:00", "elapsedtime": "00:31:25" }] },
{ "_id": 4, "carn_name": "RM Summer Series Caulfield 2025", "carn_date": "02-Feb-2025", "team_name": "Infinity Wars", "team_leader": { "name": "Thor Odinson", "phone": "0112355610", "email": "thor_odinson@monash.edu" }, "team_no_of_members": 3, "team_members": [{ "competitor_name": "Thor Odinson", "competitor_phone": "0112355610", "event_type": "21.1 Km Half Marathon", "entry_no": 1, "starttime": "08:00:10", "finishtime": "09:52:15", "elapsedtime": "01:52:05" }, { "competitor_name": "Valkyrie Asgard", "competitor_phone": "0112355612", "event_type": "21.1 Km Half Marathon", "entry_no": 3, "starttime": "08:01:05", "finishtime": "10:03:50", "elapsedtime": "02:02:45" }, { "competitor_name": "Loki Odinson", "competitor_phone": "0112355611", "event_type": "21.1 Km Half Marathon", "entry_no": 2, "starttime": "08:00:50", "finishtime": "09:55:00", "elapsedtime": "01:54:10" }] },
{ "_id": 5, "carn_name": "RM Autumn Series Clayton 2025", "carn_date": "15-Mar-2025", "team_name": "Avengers", "team_leader": { "name": "Scott Lang", "phone": "0112355613", "email": "scott_lang@monash.edu" }, "team_no_of_members": 3, "team_members": [{ "competitor_name": "Scott Lang", "competitor_phone": "0112355613", "event_type": "3 Km Community Run/Walk", "entry_no": 1, "starttime": "08:00:10", "finishtime": "08:17:00", "elapsedtime": "00:16:50" }, { "competitor_name": "Hope van Dyne", "competitor_phone": "0112355614", "event_type": "3 Km Community Run/Walk", "entry_no": 2, "starttime": "08:00:45", "finishtime": "08:18:40", "elapsedtime": "00:17:55" }, { "competitor_name": "Sam Wilson", "competitor_phone": "0112355616", "event_type": "3 Km Community Run/Walk", "entry_no": 3, "starttime": "08:00:30", "finishtime": "08:18:40", "elapsedtime": "00:18:10" }] },
{ "_id": 6, "carn_name": "RM Autumn Series Clayton 2025", "carn_date": "15-Mar-2025", "team_name": "Guardians Of The Galaxy", "team_leader": { "name": "Thor Odinson", "phone": "0112355610", "email": "thor_odinson@monash.edu" }, "team_no_of_members": 4, "team_members": [{ "competitor_name": "Thor Odinson", "competitor_phone": "0112355610", "event_type": "42.2 Km Marathon", "entry_no": 10, "starttime": "07:45:19", "finishtime": "12:10:20", "elapsedtime": "04:25:01" }, { "competitor_name": "Mantis", "competitor_phone": "0112355623", "event_type": "42.2 Km Marathon", "entry_no": 15, "starttime": "07:45:19", "finishtime": "-", "elapsedtime": "-" }, { "competitor_name": "Loki Odinson", "competitor_phone": "0112355611", "event_type": "42.2 Km Marathon", "entry_no": 11, "starttime": "07:45:03", "finishtime": "11:53:35", "elapsedtime": "04:08:32" }, { "competitor_name": "Gamora Zen", "competitor_phone": "0112355622", "event_type": "42.2 Km Marathon", "entry_no": 14, "starttime": "07:45:35", "finishtime": "-", "elapsedtime": "-" }] },
]);

// List all documents you added

db.team_info.find();



// (c)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer


db.team_info.find(
    { "team_members.event_type": { "$in": ["5 Km Run", "10 Km Run"] } },
    { "_id": 0, "carn_date": 1, "carn_name": 1, "team_name": 1, "team_leader.name": 1 }
);



// (d)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer


// (i) Add new team

db.team_info.insertOne(
    {
        "_id": 7,
        "carn_name": "RM WINTER SERIES CAULFIELD 2025",
        "carn_date": "29-Jun-2025",
        "team_name": "The Great Runners",
        "team_leader": {
            "name": "Jackson Bull",
            "phone": "0422412524",
            "email": "jackson_bull@monash.edu"
        },
        "team_no_of_members": 1,
        "team_members": [{
            "competitor_name": "Jackson Bull",
            "competitor_phone": "0422412524",
            "event_type": "5 Km Run",
            "entry_no": 1,
            "starttime": "-",
            "finishtime": "-",
            "elapsedtime": "-"
        }]

    }
);


// Illustrate/confirm changes made

db.team_info.find(
    { "_id": 7, "team_name": "The Great Runners" },
    { "_id": 1, "carn_name": 1, "carn_date": 1, "team_name": 1, "team_leader": 1, "team_no_of_members": 1, "team_members": 1 }
);


// (ii) Add new team member

db.team_info.updateOne(
    { "_id": 7, "team_name": "The Great Runners" },
    {
        "$push": {
            "team_members": {
                "competitor_name": "Steve Bull ",
                "competitor_phone": "0422251427",
                "event_type": "10 Km Run",
                "entry_no": 2,
                "starttime": "-",
                "finishtime": "-",
                "elapsedtime": "-"
            }
        },
        "$inc": { "team_no_of_members": 1 }
    }
);



// Illustrate/confirm changes made

db.team_info.find(
    { "_id": 7, "team_name": "The Great Runners" },
    { "_id": 1, "carn_name": 1, "carn_date": 1, "team_name": 1, "team_leader": 1, "team_no_of_members": 1, "team_members": 1 }
);



