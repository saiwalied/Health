
-- schema.sql
 
PRAGMA foreign_keys = ON;
 
-- =========================================================
-- Reset 
-- =========================================================
DROP TABLE IF EXISTS MEDICATION_HISTORY;
DROP TABLE IF EXISTS MEDICAL_RECORDS;
DROP TABLE IF EXISTS HEALTH_MEASUREMENTS;
DROP TABLE IF EXISTS MEDICATION_SCHEDULE;
DROP TABLE IF EXISTS MEDICATIONS;
DROP TABLE IF EXISTS USERS;
 
-- =========================================================
-- Tables 
-- =========================================================
CREATE TABLE USERS (
    User_ID       INTEGER PRIMARY KEY AUTOINCREMENT,
    Username      VARCHAR(255) NOT NULL,
    Email         VARCHAR(255) NOT NULL UNIQUE,
    Password_Hash VARCHAR(255) NOT NULL,
    Age           INTEGER CHECK (Age > 0 AND Age < 130),
    Gender        VARCHAR(20) CHECK (Gender IN ('Male', 'Female', 'Other'))
);
 
CREATE TABLE MEDICATIONS (
    Medication_ID INTEGER PRIMARY KEY AUTOINCREMENT,
    Name          VARCHAR(255) NOT NULL,
    Description   TEXT
);
 
CREATE TABLE MEDICATION_SCHEDULE (
    Schedule_ID      INTEGER PRIMARY KEY AUTOINCREMENT,
    User_ID          INTEGER NOT NULL,
    Medication_ID    INTEGER NOT NULL,
    Dosage           VARCHAR(100),
    Frequency        VARCHAR(100),
    Dosages_Per_Day  INTEGER NOT NULL CHECK (Dosages_Per_Day > 0),
    Intake_Times     TEXT NOT NULL,        
    Start_Date       DATE NOT NULL,
    End_Date         DATE,
    CHECK (End_Date IS NULL OR End_Date >= Start_Date),

    CHECK (Dosages_Per_Day = length(Intake_Times) - length(replace(Intake_Times, ',', '')) + 1),
    FOREIGN KEY (User_ID)       REFERENCES USERS(User_ID)             ON DELETE CASCADE,
    FOREIGN KEY (Medication_ID) REFERENCES MEDICATIONS(Medication_ID) ON DELETE CASCADE,
    UNIQUE (Schedule_ID, User_ID, Medication_ID)
);
 
CREATE TABLE HEALTH_MEASUREMENTS (
    Measurement_ID  INTEGER PRIMARY KEY AUTOINCREMENT,
    User_ID         INTEGER NOT NULL,
    Blood_Pressure  VARCHAR(20),           -- e.g. '120/80'
    Blood_Sugar     DECIMAL(5,2),
    Heart_Rate      INTEGER CHECK (Heart_Rate IS NULL OR Heart_Rate > 0),
    Weight          DECIMAL(5,2) CHECK (Weight IS NULL OR Weight > 0),
    Date_Time       DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (User_ID) REFERENCES USERS(User_ID) ON DELETE CASCADE
);
 
CREATE TABLE MEDICAL_RECORDS (
    Record_ID       INTEGER PRIMARY KEY AUTOINCREMENT,
    User_ID         INTEGER NOT NULL,
    Condition_Name  VARCHAR(255) NOT NULL,
    Diagnosis_Date  DATE,
    Doctor_Notes    TEXT,
    Attachments     TEXT,                  -- file path or URL
    FOREIGN KEY (User_ID) REFERENCES USERS(User_ID) ON DELETE CASCADE
);
 
CREATE TABLE MEDICATION_HISTORY (
    History_ID       INTEGER PRIMARY KEY AUTOINCREMENT,
    User_ID          INTEGER NOT NULL,
    Medication_ID    INTEGER NOT NULL,
    Schedule_ID      INTEGER NOT NULL,
    Taken_Date_Time  DATETIME,             -- NULL when Missed or Skipped
    Status           VARCHAR(20) NOT NULL CHECK (Status IN ('Taken', 'Missed', 'Skipped')),
    CHECK ((Status = 'Taken'  AND Taken_Date_Time IS NOT NULL)
        OR (Status <> 'Taken' AND Taken_Date_Time IS NULL)),
    -- prevents inconsistency: a schedule of user 1 recorded under User_ID = 2
    FOREIGN KEY (Schedule_ID, User_ID, Medication_ID)
        REFERENCES MEDICATION_SCHEDULE(Schedule_ID, User_ID, Medication_ID) ON DELETE CASCADE
);
 
-- =========================================================
-- Indexes
-- =========================================================
CREATE INDEX idx_schedule_user    ON MEDICATION_SCHEDULE(User_ID);
CREATE INDEX idx_schedule_med     ON MEDICATION_SCHEDULE(Medication_ID);
CREATE INDEX idx_measure_user     ON HEALTH_MEASUREMENTS(User_ID);
CREATE INDEX idx_records_user     ON MEDICAL_RECORDS(User_ID);
CREATE INDEX idx_history_user     ON MEDICATION_HISTORY(User_ID);
CREATE INDEX idx_history_schedule ON MEDICATION_HISTORY(Schedule_ID);
 