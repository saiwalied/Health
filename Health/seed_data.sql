-- seed_data.sql
-- Sample data for testing. Run AFTER schema.sql.

PRAGMA foreign_keys = ON;

INSERT INTO USERS (Username, Email, Password_Hash, Age, Gender) VALUES
('noor_test',    'noor.test@example.com',    'hashed_pass_123', 20, 'Female'),
('omar_ali',     'omar.ali@example.com',     'hashed_pass_456', 25, 'Male'),
('salma_hassan', 'salma.hassan@example.com', 'hashed_pass_789', 22, 'Female'),
('karim_tarek',  'karim.tarek@example.com',  'hashed_pass_000', 30, 'Male');

INSERT INTO MEDICATIONS (Name, Description) VALUES
('Vitamin D3',    'Daily supplement after breakfast'),
('Panadol Extra', 'Pain and fever relief'),
('Augmentin',     'Antibiotic after meals'),
('Omega-3',       'Heart and brain support');

INSERT INTO MEDICATION_SCHEDULE
    (User_ID, Medication_ID, Dosage, Frequency, Dosages_Per_Day, Intake_Times, Start_Date, End_Date) VALUES
(1, 1, '1000 IU', 'Once daily',    1, '09:00',             '2026-11-27', '2026-12-27'),
(2, 2, '500mg',   'Every 8 hours', 3, '06:00,14:00,22:00', '2026-11-27', '2026-12-05'),
(3, 3, '1g',      'Twice daily',   2, '08:00,20:00',       '2026-11-27', '2026-12-04'),
(4, 4, '1000mg',  'Once daily',    1, '21:00',             '2026-11-27', '2027-01-27');

INSERT INTO HEALTH_MEASUREMENTS (User_ID, Blood_Pressure, Blood_Sugar, Heart_Rate, Weight) VALUES
(1, NULL,     NULL, 74,   NULL),
(2, '120/80', NULL, NULL, NULL),
(3, NULL,     98,   NULL, NULL),
(4, NULL,     NULL, NULL, 78.5);

INSERT INTO MEDICAL_RECORDS (User_ID, Condition_Name, Diagnosis_Date, Doctor_Notes, Attachments) VALUES
(1, 'Routine Checkup', '2026-11-20', 'General health looks good', NULL),
(2, 'Dental Visit',    '2026-11-21', 'Routine cleaning',          NULL),
(3, 'Blood Test',      '2026-11-22', 'Normal fasting glucose',    'reports/salma_blood_test.pdf'),
(4, 'Annual Physical', '2026-11-23', 'Advised regular cardio',    NULL);

INSERT INTO MEDICATION_HISTORY (User_ID, Medication_ID, Schedule_ID, Taken_Date_Time, Status) VALUES
(1, 1, 1, '2026-11-27 09:05', 'Taken'),
(2, 2, 2, NULL,               'Missed'),
(3, 3, 3, '2026-11-27 08:10', 'Taken'),
(4, 4, 4, NULL,               'Skipped');
