/*
==========================================================
Hospital Management System
Database : PostgreSQL

Developed By:
- Saniya Kokate

Schema File
==========================================================
*/

-- ======================================================
-- DROP TABLES
-- ======================================================

DROP TABLE IF EXISTS assigned CASCADE;
DROP TABLE IF EXISTS consults CASCADE;
DROP TABLE IF EXISTS bills CASCADE;
DROP TABLE IF EXISTS test_report CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS rooms CASCADE;
DROP TABLE IF EXISTS room CASCADE;
DROP TABLE IF EXISTS doctors CASCADE;
DROP TABLE IF EXISTS patient CASCADE;
DROP TABLE IF EXISTS test CASCADE;

-- ======================================================
-- TEST TABLE
-- ======================================================

CREATE TABLE test (
    id INTEGER PRIMARY KEY,
    name VARCHAR(100),
    description VARCHAR(255)
);

-- ======================================================
-- ROOM TABLE
-- ======================================================

CREATE TABLE room (
    number INTEGER PRIMARY KEY,
    capacity INTEGER,
    fee NUMERIC(10,2)
);

-- ======================================================
-- PATIENT TABLE
-- ======================================================

CREATE TABLE patient (
    p_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INTEGER CHECK(age > 0),
    dob DATE NOT NULL,
    gender VARCHAR(10)
        CHECK (gender IN ('Male','Female','Other')),
    address VARCHAR(255),
    contact VARCHAR(15) UNIQUE NOT NULL
);

CREATE INDEX idx_patient_name
ON patient(name);

CREATE INDEX idx_patient_age_gender
ON patient(age, gender);

-- ======================================================
-- DOCTORS TABLE
-- ======================================================

CREATE TABLE doctors (
    doctor_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    qualification VARCHAR(100),
    specialization VARCHAR(100),
    experience INTEGER CHECK(experience >= 0),
    contact VARCHAR(15) UNIQUE NOT NULL
);

-- ======================================================
-- ROOMS TABLE
-- ======================================================

CREATE TABLE rooms (
    r_id INTEGER PRIMARY KEY,
    type VARCHAR(50) NOT NULL,
    capacity INTEGER CHECK(capacity > 0),
    availability BOOLEAN DEFAULT TRUE
);

-- ======================================================
-- BILLS TABLE
-- ======================================================

CREATE TABLE bills (

    b_id INTEGER PRIMARY KEY,

    p_id INTEGER,

    bill_date DATE NOT NULL,

    amount NUMERIC(10,2)
        CHECK(amount >= 0),

    status VARCHAR(10)
        CHECK(status IN ('Paid','Pending','Unpaid')),

    CONSTRAINT fk_bill_patient
    FOREIGN KEY(p_id)
    REFERENCES patient(p_id)
    ON DELETE CASCADE
);

-- ======================================================
-- CONSULTS TABLE
-- ======================================================

CREATE TABLE consults (

    p_id INTEGER,

    doctor_id INTEGER,

    PRIMARY KEY(p_id, doctor_id),

    CONSTRAINT fk_consult_patient
    FOREIGN KEY(p_id)
    REFERENCES patient(p_id)
    ON DELETE CASCADE,

    CONSTRAINT fk_consult_doctor
    FOREIGN KEY(doctor_id)
    REFERENCES doctors(doctor_id)
    ON DELETE CASCADE
);

-- ======================================================
-- ASSIGNED TABLE
-- ======================================================

CREATE TABLE assigned (

    doctor_id INTEGER,

    r_id INTEGER,

    PRIMARY KEY(doctor_id,r_id),

    CONSTRAINT fk_assigned_doctor
    FOREIGN KEY(doctor_id)
    REFERENCES doctors(doctor_id)
    ON DELETE CASCADE,

    CONSTRAINT fk_assigned_room
    FOREIGN KEY(r_id)
    REFERENCES rooms(r_id)
    ON DELETE CASCADE
);

-- ======================================================
-- ORDERS TABLE
-- ======================================================

CREATE TABLE orders (

    patient_id INTEGER,

    physician_id INTEGER,

    instruction_code INTEGER,

    date DATE,

    PRIMARY KEY
    (
        patient_id,
        physician_id,
        instruction_code
    ),

    CONSTRAINT fk_order_patient
    FOREIGN KEY(patient_id)
    REFERENCES patient(p_id)
    ON DELETE CASCADE,

    CONSTRAINT fk_order_doctor
    FOREIGN KEY(physician_id)
    REFERENCES doctors(doctor_id)
    ON DELETE CASCADE
);

-- ======================================================
-- TEST REPORT TABLE
-- ======================================================

CREATE TABLE test_report (

    test_id INTEGER PRIMARY KEY,

    p_id INTEGER,

    test_type VARCHAR(100) NOT NULL,

    report_date DATE NOT NULL,

    result VARCHAR(255),

    CONSTRAINT fk_test_patient
    FOREIGN KEY(p_id)
    REFERENCES patient(p_id)
    ON DELETE CASCADE
);

-- ======================================================
-- VIEW
-- ======================================================

CREATE VIEW doctor_specialization AS

SELECT

    doctor_id,

    name,

    specialization,

    experience

FROM doctors;

-- ======================================================
-- END OF SCHEMA
-- ======================================================