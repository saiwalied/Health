
-- constraint_tests.sql
PRAGMA foreign_keys = ON;

-- 1) Invalid Status (only Taken / Missed / Skipped are allowed)
 INSERT INTO MEDICATION_HISTORY (User_ID, Medication_ID, Schedule_ID, Status)
 VALUES (1, 1, 1, 'Unknown');

-- 2) Missed dose must not have a Taken_Date_Time
 INSERT INTO MEDICATION_HISTORY (User_ID, Medication_ID, Schedule_ID, Taken_Date_Time, Status)
 VALUES (1, 1, 1, '2026-11-27 10:00', 'Missed');

-- 3) Taken dose must have a Taken_Date_Time
 INSERT INTO MEDICATION_HISTORY (User_ID, Medication_ID, Schedule_ID, Status)
 VALUES (1, 1, 1, 'Taken');

-- 4) User_ID / Medication_ID must match the schedule (schedule 1 belongs to user 1)
 INSERT INTO MEDICATION_HISTORY (User_ID, Medication_ID, Schedule_ID, Status)
 VALUES (2, 1, 1, 'Missed');

-- 5) Dosages_Per_Day must equal the number of times in Intake_Times
 INSERT INTO MEDICATION_SCHEDULE (User_ID, Medication_ID, Dosages_Per_Day, Intake_Times, Start_Date)
 VALUES (1, 1, 2, '09:00', '2026-11-27');

-- 6) End_Date must not be before Start_Date
 INSERT INTO MEDICATION_SCHEDULE (User_ID, Medication_ID, Dosages_Per_Day, Intake_Times, Start_Date, End_Date)
 VALUES (1, 1, 1, '09:00', '2026-11-27', '2026-11-01');

-- 7) Duplicate email
 INSERT INTO USERS (Username, Email, Password_Hash, Age, Gender)
 VALUES ('dup', 'noor.test@example.com', 'x', 20, 'Female');

-- 8) Invalid Gender
 INSERT INTO USERS (Username, Email, Password_Hash, Age, Gender)
 VALUES ('x', 'x@example.com', 'x', 20, 'Unknown');

-- 9) Invalid Age
 INSERT INTO USERS (Username, Email, Password_Hash, Age, Gender)
 VALUES ('x', 'y@example.com', 'x', -5, 'Male');

-- 10) Foreign key: user does not exist
 INSERT INTO MEDICAL_RECORDS (User_ID, Condition_Name) VALUES (999, 'Test');

-- =========================================================
-- CASCADE test: deleting a user removes all their data.
-- =========================================================
 DELETE FROM USERS WHERE User_ID = 4;
 SELECT COUNT(*) FROM MEDICATION_SCHEDULE WHERE User_ID = 4;   -- expect 0
