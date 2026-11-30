-- queries_and_operations.sql

PRAGMA foreign_keys = ON;
-- =========================================================
-- Read queries
-- =========================================================
SELECT
    u.User_ID,
    u.Username,
    m.Name AS Medication_Name,
    ms.Dosage,
    ms.Intake_Times,
    mh.Status AS Medication_Status
FROM USERS u
LEFT JOIN MEDICATION_SCHEDULE ms ON u.User_ID = ms.User_ID
LEFT JOIN MEDICATIONS m          ON ms.Medication_ID = m.Medication_ID
LEFT JOIN MEDICATION_HISTORY mh  ON ms.Schedule_ID = mh.Schedule_ID;

-- 2) Schedules active today 
SELECT u.Username, m.Name, ms.Dosage, ms.Intake_Times
FROM MEDICATION_SCHEDULE ms
JOIN USERS u       ON ms.User_ID = u.User_ID
JOIN MEDICATIONS m ON ms.Medication_ID = m.Medication_ID
WHERE DATE('now') BETWEEN ms.Start_Date AND COALESCE(ms.End_Date, '9999-12-31');

-- 3) Latest health measurements per user
SELECT u.Username, hm.Blood_Pressure, hm.Blood_Sugar, hm.Heart_Rate, hm.Weight, hm.Date_Time
FROM HEALTH_MEASUREMENTS hm
JOIN USERS u ON hm.User_ID = u.User_ID
WHERE hm.Date_Time = (SELECT MAX(Date_Time) FROM HEALTH_MEASUREMENTS WHERE User_ID = hm.User_ID);

-- 4) Medication adherence percentage per user
SELECT
    u.Username,
    COUNT(*) AS Total_Doses,
    SUM(mh.Status = 'Taken') AS Taken,
    ROUND(100.0 * SUM(mh.Status = 'Taken') / COUNT(*), 1) AS Adherence_Percent
FROM MEDICATION_HISTORY mh
JOIN USERS u ON mh.User_ID = u.User_ID
GROUP BY u.User_ID;
-- =========================================================

-- 5) Register a new user
INSERT INTO USERS (Username, Email, Password_Hash, Age, Gender)
VALUES ('new_user', 'new.user@example.com', 'hashed_pass_new', 21, 'Female');

-- 6) Add a medication plan (3 doses a day, so Dosages_Per_Day = 3 and 3 times)
INSERT INTO MEDICATION_SCHEDULE
    (User_ID, Medication_ID, Dosage, Frequency, Dosages_Per_Day, Intake_Times, Start_Date, End_Date)
VALUES (1, 2, '500mg', 'Every 8 hours', 3, '06:00,14:00,22:00', '2026-11-30', '2026-12-10');

-- 7) Record that a dose was taken (User/Medication must match the schedule)
INSERT INTO MEDICATION_HISTORY (User_ID, Medication_ID, Schedule_ID, Taken_Date_Time, Status)
VALUES (1, 1, 1, '2026-11-28 09:02', 'Taken');

-- 8) Record a health measurement
INSERT INTO HEALTH_MEASUREMENTS (User_ID, Blood_Pressure, Heart_Rate)
VALUES (1, '118/76', 71);

-- 9) Change a dose status (by History_ID)
UPDATE MEDICATION_HISTORY
SET Status = 'Taken', Taken_Date_Time = '2026-11-27 14:30'
WHERE History_ID = 2;

-- 10) Delete a specific medical record
DELETE FROM MEDICAL_RECORDS
WHERE User_ID = 4 AND Condition_Name = 'Annual Physical';
