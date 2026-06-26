==========================================================
-- Hospital Management System
-- queries.sql
-- PostgreSQL
-- ==========================================================

-- ==========================================================
-- BASIC COMMANDS (SELECT, INSERT, CREATE, DROP)
-- ==========================================================

-- 1. Display all patients
SELECT * FROM Patient;

-- 2. Display first 5 doctors
SELECT * FROM Doctors
LIMIT 5;

-- 3. Display patient name, age and gender
SELECT name, age, gender
FROM Patient;

-- 4. Insert a new doctor
INSERT INTO Doctors
(doctor_id, name, qualification, specialization, experience, contact)
VALUES
(16,'Dr. Alok Sharma','MBBS, MD','Oncologist',12,'9998887786');

-- 5. Drop Test_Report table
DROP TABLE Test_Report;

-- 6. Create Test_Report table

CREATE TABLE Test_Report(
    test_id INT PRIMARY KEY,
    p_id INT,
    report_date DATE,
    result TEXT,
    test_type VARCHAR(100),

    CONSTRAINT fk_test_patient
    FOREIGN KEY(p_id)
    REFERENCES Patient(p_id)
);

-- Insert values

INSERT INTO Test_Report
VALUES
(1,1,'2025-03-02','Normal','Blood Test'),
(2,2,'2025-03-06','Minor Injury Detected','MRI Scan'),
(3,3,'2025-03-11','Fracture in Left Arm','X-Ray'),
(4,4,'2025-03-13','No Issues','CT Scan'),
(5,5,'2025-03-15','High Cholesterol','Blood Test'),
(6,6,'2025-03-16','Mild Arrhythmia','ECG'),
(7,7,'2025-03-18','Normal','Ultrasound'),
(8,8,'2025-03-19','Slight Abnormality','Liver Function Test'),
(9,9,'2025-03-21','Normal','Kidney Function Test'),
(10,10,'2025-03-23','No Issues','X-Ray');

-- ==========================================================
-- ROW & COLUMN QUERIES
-- ==========================================================

-- Patients age less than 30

SELECT *
FROM Patient
WHERE age < 30;

-- Doctors having Gynecologist specialization

SELECT *
FROM Doctors
WHERE specialization='Gynecologist';

-- Female patients

SELECT *
FROM Patient
WHERE gender='Female';

-- Bills greater than 5000

SELECT *
FROM Bills
WHERE amount>5000;

-- Blood Test reports

SELECT *
FROM Test_Report
WHERE test_type='Blood Test';

-- ==========================================================
-- MODIFYING COMMANDS
-- ==========================================================

-- Update patient contact number

UPDATE Patient
SET contact='8010725251'
WHERE p_id=2;

-- Add Email column

ALTER TABLE Patient
ADD COLUMN email VARCHAR(100) UNIQUE;

-- Delete patient

DELETE FROM Patient
WHERE p_id=12;

-- Rename column

ALTER TABLE Rooms
RENAME COLUMN type TO room_type;

-- ==========================================================
-- COMPOUND CONDITIONS
-- ==========================================================

-- Male patients above 30 living in Mumbai

SELECT *
FROM Patient
WHERE gender='Male'
AND age>30
AND address LIKE '%Mumbai%';

-- Patients living in Delhi OR Bangalore

SELECT *
FROM Patient
WHERE address LIKE '%Delhi%'
OR address LIKE '%Bangalore%';

-- Patients between age 25 and 40

SELECT *
FROM Patient
WHERE age BETWEEN 25 AND 40;

-- Patients whose names start with A

SELECT *
FROM Patient
WHERE name LIKE 'A%';

-- Doctors whose qualification is not MBBS

SELECT *
FROM Doctors
WHERE qualification NOT LIKE '%MBBS%';

-- Unpaid bills between 3000 and 7000

SELECT *
FROM Bills
WHERE amount BETWEEN 3000 AND 7000
AND status='Unpaid';

-- ==========================================================
-- AGGREGATE FUNCTIONS
-- ==========================================================

-- 1. Total revenue collected

SELECT SUM(amount) AS Total_Revenue
FROM Bills;

-------------------------------------------------------------

-- 2. Average bill amount

SELECT AVG(amount) AS Average_Bill
FROM Bills;

-------------------------------------------------------------

-- 3. Total number of patients

SELECT COUNT(*) AS Total_Patients
FROM Patient;

-------------------------------------------------------------

-- 4. Minimum bill amount

SELECT MIN(amount) AS Minimum_Bill
FROM Bills;

-------------------------------------------------------------

-- 5. Maximum bill amount

SELECT MAX(amount) AS Maximum_Bill
FROM Bills;

-------------------------------------------------------------

-- 6. Youngest and oldest patient

SELECT
MIN(age) AS Youngest,
MAX(age) AS Oldest
FROM Patient;

-- ==========================================================
-- ORDER BY
-- ==========================================================

-- 1. Patients sorted by age (Descending)

SELECT *
FROM Patient
ORDER BY age DESC;

-------------------------------------------------------------

-- 2. Doctors sorted by experience

SELECT *
FROM Doctors
ORDER BY experience DESC;

-------------------------------------------------------------

-- 3. Bills sorted by amount

SELECT *
FROM Bills
ORDER BY amount DESC;

-- ==========================================================
-- GROUP BY
-- ==========================================================

-- 1. Count patients by gender

SELECT
gender,
COUNT(*) AS Total_Patients
FROM Patient
GROUP BY gender;

-------------------------------------------------------------

-- 2. Count doctors by specialization

SELECT
specialization,
COUNT(*) AS Total_Doctors
FROM Doctors
GROUP BY specialization;

-------------------------------------------------------------

-- 3. Revenue generated by bill status

SELECT
status,
SUM(amount) AS Total_Revenue
FROM Bills
GROUP BY status;

-------------------------------------------------------------

-- 4. Total revenue generated by each patient

SELECT
p_id,
SUM(amount) AS Total_Bill
FROM Bills
GROUP BY p_id;

-- ==========================================================
-- INNER JOIN
-- ==========================================================

-- 1. Patients with their doctors

SELECT
Patient.name AS Patient_Name,
Doctors.name AS Doctor_Name,
Doctors.specialization
FROM Patient
INNER JOIN Consults
ON Patient.p_id = Consults.p_id
INNER JOIN Doctors
ON Consults.doctor_id = Doctors.doctor_id;

-------------------------------------------------------------

-- 2. Bills along with patient details

SELECT
Patient.name,
Bills.bill_date,
Bills.amount,
Bills.status
FROM Patient
INNER JOIN Bills
ON Patient.p_id = Bills.p_id;

-- ==========================================================
-- LEFT JOIN
-- ==========================================================

-- Patients including those without doctors

SELECT
Patient.name AS Patient_Name,
Doctors.name AS Doctor_Name,
Doctors.specialization
FROM Patient
LEFT JOIN Consults
ON Patient.p_id = Consults.p_id
LEFT JOIN Doctors
ON Consults.doctor_id = Doctors.doctor_id;

-- ==========================================================
-- RIGHT JOIN
-- ==========================================================

-- Doctors including those without patients

SELECT
Doctors.name AS Doctor_Name,
Doctors.specialization,
Patient.name AS Patient_Name
FROM Patient
RIGHT JOIN Consults
ON Patient.p_id = Consults.p_id
RIGHT JOIN Doctors
ON Consults.doctor_id = Doctors.doctor_id;

-- ==========================================================
-- LEFT JOIN (Bills + Test Reports)
-- ==========================================================

SELECT
Patient.name,
Bills.amount,
Bills.status,
Test_Report.test_type,
Test_Report.result
FROM Patient
LEFT JOIN Bills
ON Patient.p_id = Bills.p_id
LEFT JOIN Test_Report
ON Patient.p_id = Test_Report.p_id;

-- ==========================================================
-- FULL OUTER JOIN
-- ==========================================================

SELECT
Patient.name AS Patient_Name,
Doctors.name AS Doctor_Name,
Doctors.specialization
FROM Patient
LEFT JOIN Consults
ON Patient.p_id = Consults.p_id
LEFT JOIN Doctors
ON Consults.doctor_id = Doctors.doctor_id

UNION

SELECT
Patient.name AS Patient_Name,
Doctors.name AS Doctor_Name,
Doctors.specialization
FROM Patient
RIGHT JOIN Consults
ON Patient.p_id = Consults.p_id
RIGHT JOIN Doctors
ON Consults.doctor_id = Doctors.doctor_id;

-- ==========================================================
-- ALTERING KEYS & CONSTRAINTS
-- ==========================================================

-- 1. Add Primary Key to Patient table

ALTER TABLE Patient
ADD CONSTRAINT pk_patient
PRIMARY KEY (p_id);

-------------------------------------------------------------

-- 2. Add Foreign Key in Bills table referencing Patient

ALTER TABLE Bills
ADD CONSTRAINT fk_bills_patient
FOREIGN KEY (p_id)
REFERENCES Patient(p_id);

-------------------------------------------------------------

-- 3. Add Foreign Key in Consults table referencing Patient

ALTER TABLE Consults
ADD CONSTRAINT fk_consults_patient
FOREIGN KEY (p_id)
REFERENCES Patient(p_id);

-------------------------------------------------------------

-- 4. Remove Foreign Key from Bills

ALTER TABLE Bills
DROP CONSTRAINT fk_bills_patient;

-------------------------------------------------------------

-- 5. Make Doctor Name Unique

ALTER TABLE Doctors
ADD CONSTRAINT uq_doctor_name
UNIQUE(name);

-------------------------------------------------------------

-- 6. Rename Contact column

ALTER TABLE Patient
RENAME COLUMN contact TO phone_number;

-- ==========================================================
-- ALIASES
-- ==========================================================

-- Patient Alias

SELECT
p_id AS Patient_ID,
name AS Patient_Name
FROM Patient;

-------------------------------------------------------------

-- Doctor Alias

SELECT
doctor_id AS Doctor_ID,
name AS Doctor_Name
FROM Doctors;

-- ==========================================================
-- VIEWS
-- ==========================================================

-- Doctors and their specialization

CREATE VIEW Doctor_Specialization AS
SELECT
doctor_id,
name,
specialization
FROM Doctors;

-------------------------------------------------------------

SELECT *
FROM Doctor_Specialization;

-------------------------------------------------------------

-- Patients with test reports

CREATE VIEW Patient_Test_Report AS
SELECT
Patient.p_id,
Patient.name,
Test_Report.test_type,
Test_Report.result
FROM Patient
JOIN Test_Report
ON Patient.p_id=Test_Report.p_id;

-------------------------------------------------------------

SELECT *
FROM Patient_Test_Report;

-- ==========================================================
-- DATA CONTROL LANGUAGE (DCL)
-- ==========================================================

-- Create Receptionist Role

CREATE ROLE hms_receptionist
LOGIN
PASSWORD 'Reception@123';

-------------------------------------------------------------

-- Grant SELECT permission

GRANT SELECT
ON Patient
TO hms_receptionist;

-------------------------------------------------------------

-- Check Granted Privileges

SELECT *
FROM information_schema.role_table_grants;

-------------------------------------------------------------

-- Revoke Permission

REVOKE ALL
ON Patient
FROM hms_receptionist;

-------------------------------------------------------------

-- Drop User

DROP ROLE hms_receptionist;

-------------------------------------------------------------

-- Create Doctor Role

CREATE ROLE hms_doctor
LOGIN
PASSWORD 'Doctor@123';

-------------------------------------------------------------

GRANT SELECT
ON Patient
TO hms_doctor;

-- ==========================================================
-- TRANSACTION CONTROL LANGUAGE (TCL)
-- ==========================================================

-- COMMIT

BEGIN;

UPDATE Bills
SET status='Paid'
WHERE b_id=2;

COMMIT;

-------------------------------------------------------------

-- ROLLBACK

BEGIN;

UPDATE Bills
SET amount=9000
WHERE b_id=1;

ROLLBACK;

-------------------------------------------------------------

-- SAVEPOINT

BEGIN;

UPDATE Patient
SET age=31
WHERE p_id=2;

SAVEPOINT patient_save;

UPDATE Bills
SET amount=6000
WHERE b_id=2;

ROLLBACK TO patient_save;

COMMIT;

-------------------------------------------------------------

-- SET TRANSACTION

BEGIN;

SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

SELECT *
FROM Patient;

COMMIT;

-- ==========================================================
-- INDEXING
-- ==========================================================

-- Index on Patient ID

CREATE INDEX idx_patient_id
ON Patient(p_id);

-------------------------------------------------------------

-- Composite Index

CREATE INDEX idx_age_gender
ON Patient(age,gender);

-------------------------------------------------------------

-- Drop Index

DROP INDEX idx_patient_id;

-------------------------------------------------------------

DROP INDEX idx_age_gender;

-- ==========================================================
-- END OF QUERIES
-- ==========================================================