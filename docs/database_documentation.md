# Hospital Management System - Database Documentation

## 1. Introduction

The Hospital Management System is a PostgreSQL-based relational database designed to efficiently manage hospital operations. It stores and organizes information related to patients, doctors, rooms, consultations, billing, and medical test reports.

The project demonstrates the practical implementation of Database Management System (DBMS) concepts such as normalization, primary and foreign keys, constraints, joins, views, indexing, and role-based access control.

---

# 2. Objectives

* Maintain patient records.
* Store doctor information.
* Manage room allocation.
* Generate and maintain bills.
* Store diagnostic test reports.
* Demonstrate SQL concepts using PostgreSQL.

---

# 3. Software Requirements

* PostgreSQL
* pgAdmin 4
* Visual Studio Code
* Git
* GitHub

---

# 4. Database Tables

The database consists of the following tables:

* Patient
* Doctors
* Rooms
* Room
* Bills
* Consults
* Assigned
* Orders
* Test_Report
* Test

---

# 5. Table Description

## Patient

Stores patient information including name, age, gender, address, and contact details.

Primary Key:

* p_id

---

## Doctors

Stores doctor information such as qualification, specialization, experience, and contact number.

Primary Key:

* doctor_id

---

## Rooms

Stores different room types available in the hospital.

Primary Key:

* r_id

---

## Room

Stores individual room numbers, capacity, and room fees.

Primary Key:

* number

---

## Bills

Stores patient billing details.

Primary Key:

* b_id

Foreign Key:

* p_id → Patient(p_id)

---

## Consults

Represents the relationship between patients and doctors.

Composite Primary Key:

* (p_id, doctor_id)

Foreign Keys:

* p_id → Patient
* doctor_id → Doctors

---

## Assigned

Represents doctor-room assignments.

Composite Primary Key:

* (doctor_id, r_id)

Foreign Keys:

* doctor_id → Doctors
* r_id → Rooms

---

## Orders

Stores medical instructions prescribed by doctors.

Composite Primary Key:

* (patient_id, physician_id, instruction_code)

---

## Test_Report

Stores laboratory and diagnostic reports.

Primary Key:

* test_id

Foreign Key:

* p_id → Patient

---

## Test

Stores available diagnostic test information.

Primary Key:

* id

---

# 6. Constraints Used

* PRIMARY KEY
* FOREIGN KEY
* UNIQUE
* CHECK
* NOT NULL

---

# 7. SQL Concepts Implemented

### DDL

* CREATE TABLE
* ALTER TABLE
* DROP TABLE

### DML

* INSERT
* UPDATE
* DELETE
* SELECT

### DCL

* GRANT
* REVOKE

### TCL

* COMMIT
* ROLLBACK
* SAVEPOINT

---

# 8. SQL Features Used

* Aggregate Functions
* GROUP BY
* ORDER BY
* INNER JOIN
* LEFT JOIN
* RIGHT JOIN
* FULL OUTER JOIN
* Views
* Indexing

---

# 9. Database Relationships

* One Patient can have multiple Bills.
* One Patient can have multiple Test Reports.
* One Doctor can consult multiple Patients.
* Multiple Doctors can be assigned to multiple Rooms.

---

# 10. Future Enhancements

* Online Appointment System
* Electronic Medical Records
* Pharmacy Management
* Staff Management
* AI-Based Patient Analysis
* Web Application Integration

---

# 11. Conclusion

The Hospital Management System successfully demonstrates the implementation of a relational database using PostgreSQL. It covers essential DBMS concepts including database design, normalization, SQL programming, constraints, joins, indexing, and role-based security. The project serves as a strong academic project and provides a foundation for future healthcare management applications.
