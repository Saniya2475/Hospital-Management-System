# 🏥 Hospital Management System

A **PostgreSQL-based Hospital Management System** developed as a Database Management System (DBMS) project to efficiently manage hospital operations such as patient records, doctor information, consultations, billing, room allocation, and diagnostic test reports.

This project demonstrates practical implementation of relational database concepts including normalization, constraints, joins, indexing, views, transactions, and role-based access control.

---

## 📌 Project Overview

The Hospital Management System (HMS) is designed to streamline hospital data management by providing a structured relational database. The system stores and manages information related to:

- Patient Records
- Doctor Details
- Room Management
- Consultations
- Billing
- Medical Test Reports
- Medical Orders

The project emphasizes **data integrity**, **efficient querying**, and **secure database management** using PostgreSQL.

---

# ✨ Features

- 👨‍⚕️ Patient Management
- 🩺 Doctor Management
- 🏥 Room Allocation
- 💳 Billing Management
- 🧪 Test Report Management
- 📋 Medical Orders
- 🔍 SQL Views
- 📊 Aggregate Functions
- 🔗 SQL Joins
- 🔒 Role-Based Access Control
- 📑 Transactions (TCL)
- ⚡ Database Indexing

---

# 🛠️ Technologies Used

| Component | Technology |
|-----------|------------|
| Database | PostgreSQL |
| Query Language | SQL |
| Database Tool | pgAdmin 4 |
| Version Control | Git |
| Repository Hosting | GitHub |

---

# 📂 Project Structure

```
Hospital-Management-System/
│
├── README.md
├── LICENSE
├── .gitignore
│
├── database/
│   ├── schema.sql
│   ├── data.sql
│   ├── queries.sql
│   
│
├── docs/
│   ├── database_documentation.md
│   ├── ER_Diagram.png
│   └── HOSPITAL MANAGEMENT SYSTEM.pdf
│
└── HospitalManagement.sql
```

---

# 🗄️ Database Tables

| Table | Description |
|--------|-------------|
| Patient | Stores patient information |
| Doctors | Stores doctor details |
| Rooms | Stores room categories and availability |
| Room | Stores individual room numbers and fees |
| Bills | Stores billing records |
| Test_Report | Stores diagnostic reports |
| Consults | Maps patients with doctors |
| Assigned | Maps doctors with rooms |
| Orders | Stores medical instructions |
| Test | Lookup table for tests |

---

# 🔑 Primary Keys

| Table | Primary Key |
|--------|-------------|
| Patient | p_id |
| Doctors | doctor_id |
| Rooms | r_id |
| Room | number |
| Bills | b_id |
| Test_Report | test_id |
| Test | id |

### Composite Primary Keys

- Consults → (p_id, doctor_id)
- Assigned → (doctor_id, r_id)
- Orders → (patient_id, physician_id, instruction_code)

---

# 🔗 Relationships

- One Patient → Many Bills
- One Patient → Many Test Reports
- Many Patients ↔ Many Doctors (Consults)
- Many Doctors ↔ Many Rooms (Assigned)
- Orders reference both Patients and Doctors

---

# 📊 SQL Concepts Implemented

### DDL
- CREATE
- ALTER
- DROP

### DML
- INSERT
- UPDATE
- DELETE
- SELECT

### DCL
- CREATE ROLE
- GRANT
- REVOKE

### TCL
- COMMIT
- ROLLBACK
- SAVEPOINT
- SET TRANSACTION

### Aggregate Functions
- SUM()
- AVG()
- COUNT()
- MIN()
- MAX()

### SQL Operators
- AND
- OR
- BETWEEN
- LIKE
- NOT LIKE

### Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN

### Views
- Doctor_Specialization
- Patient_Test_Report

### Indexing
- Single Index
- Composite Index

---

# 🚀 Getting Started

## Prerequisites

- PostgreSQL
- pgAdmin 4 (Recommended)

---

## Installation

### Clone the Repository

```bash
git clone https://github.com/Saniya2475/Hospital-Management-System.git

cd Hospital-Management-System
```

### Create Database

```sql
CREATE DATABASE hospital_db;
```

### Execute Schema

Run:

```text
database/schema.sql
```

### Insert Data

Run:

```text
database/data.sql
```

### Execute Sample Queries

Run:

```text
database/queries.sql
```



# 📈 Database Features

- Fully Normalized Relational Database
- Primary & Foreign Keys
- Constraints
- Views
- Indexes
- Composite Keys
- Role-Based Access Control
- Transaction Management

---

# 📷 ER Diagram

Place the ER Diagram inside:

```
docs/ER_Diagram.png
```

Then it will appear automatically.

```markdown
![ER Diagram](docs/ER_Diagram.png)
```

---

# 📚 Documentation

Complete documentation is available in:

```
docs/database_documentation.md
```

---

# 🎯 Learning Outcomes

This project demonstrates practical knowledge of:

- Relational Database Design
- SQL Programming
- PostgreSQL
- Database Constraints
- Indexing
- Views
- Transactions
- Role-Based Security
- Query Optimization

---

# 🔮 Future Enhancements

- Web Application Integration
- Online Appointment Booking
- Electronic Medical Records
- Pharmacy Management
- Staff Management
- Dashboard & Analytics
- Cloud Database Deployment

---

# 👨‍💻 Author

- **Saniya Kokate**

# 🤝 Acknowledgements

This project was developed as part of the **Database Management System (DBMS)** course at **Usha Mittal Institute of Technology, SNDT Women's University**.

Special thanks to the faculty members and teammates for their guidance and collaboration during the development of this project.



---

# 📄 License

This project is licensed under the **MIT License**.

See the **LICENSE** file for more information.

---

⭐ **If you found this project helpful, consider giving it a Star on GitHub!**