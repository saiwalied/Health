Health Tracker: Database

SQLite database for a personal medication and health tracking system. It stores users, their medication plans, the outcome of every dose, health measurements and medical records.

Files
File	Purpose
schema.sql	Creates the tables, constraints and indexes. Run this first. Contains DROP TABLE statements, so it erases existing data.
seed_data.sql	Sample data (4 users and related rows) for testing.
queries_and_operations.sql	Example read queries and insert, update and delete operations.
constraint_tests.sql	Statements that must fail, to prove the constraints work.
personal_health_tracker.db	The ready-made database: schema.sql plus seed_data.sql.
How to build the database
bash
sqlite3 personal_health_tracker.db < schema.sql
sqlite3 personal_health_tracker.db < seed_data.sql

Or open DB Browser for SQLite, create a new database, and paste each file in the Execute SQL tab.

Tables
Table	Purpose
USERS	Account and profile data
MEDICATIONS	Shared list of medications
MEDICATION_SCHEDULE	A user's plan for one medication: dose, frequency, intake times, dates
MEDICATION_HISTORY	Outcome of each dose: Taken, Missed or Skipped
HEALTH_MEASUREMENTS	Blood pressure, blood sugar, heart rate, weight
MEDICAL_RECORDS	Diagnoses, doctor's notes, attachments
Rules the data must follow
Status is Taken, Missed or Skipped.
Taken_Date_Time is required when the status is Taken, and must be NULL otherwise.
Intake_Times is a comma-separated list with no spaces, for example 06:00,14:00,22:00.
Dosages_Per_Day equals the number of times in Intake_Times.
In MEDICATION_HISTORY, User_ID and Medication_ID must match the schedule given by Schedule_ID.
End_Date is not before Start_Date.
Gender is Male, Female or Other.
Email is unique.
Age is between 1 and 129.
Dates use YYYY-MM-DD and date-times use YYYY-MM-DD HH:MM.
Notes for the backend
Run PRAGMA foreign_keys = ON; on every new connection. SQLite turns it off by default, and without it foreign keys and cascade deletes do not work.
Store passwords hashed (for example with bcrypt or argon2), never as plain text.
Use parameterised queries (? placeholders) to avoid SQL injection.
Deleting a user also deletes all of their schedules, history, measurements and records.
There is no active flag on a schedule. Whether a plan is active today is derived from its dates (see query 2 in queries_and_operations.sql).