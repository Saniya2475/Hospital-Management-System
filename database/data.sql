-- ============================================
-- HOSPITAL MANAGEMENT SYSTEM
-- DATA.SQL
-- ============================================

-- ============================================
-- PATIENT TABLE
-- ============================================

INSERT INTO Patient
(p_id, name, age, dob, gender, address, contact)
VALUES
(1,'Amit Sharma',45,'1980-07-12','Male','123 Green Street, Mumbai','9876543210'),
(2,'Priya Mehta',30,'1995-05-22','Female','456 Blue Road, Delhi','9876543211'),
(3,'Rahul Gupta',27,'1997-03-15','Male','789 Red Lane, Bangalore','9876543212'),
(4,'Neha Verma',50,'1975-12-01','Female','101 Yellow Street, Chennai','9876543213'),
(5,'Vikas Singh',35,'1989-06-18','Male','222 White Avenue, Pune','9876543214'),
(6,'Sneha Kapoor',40,'1985-09-30','Female','333 Grey Street, Kolkata','9876543215'),
(7,'Rajesh Patil',29,'1994-11-25','Male','555 Orange Road, Hyderabad','9876543216'),
(8,'Ananya Nair',32,'1992-04-10','Female','777 Brown Lane, Ahmedabad','9876543217'),
(9,'Mohit Reddy',28,'1996-07-07','Male','999 Purple Street, Jaipur','9876543218'),
(10,'Kavita Joshi',55,'1970-03-20','Female','111 Pink Road, Chandigarh','9876543219'),
(11,'Harsh Kumar',41,'1983-12-15','Male','666 Black Street, Lucknow','9876543220'),
(12,'Pooja Deshmukh',26,'1998-08-05','Female','888 Cyan Avenue, Bhopal','9876543221');

-- ============================================
-- DOCTORS TABLE
-- ============================================

INSERT INTO Doctors
(doctor_id, name, qualification, specialization, experience, contact)
VALUES
(1,'Dr. Suresh Kumar','MBBS, MD','Cardiologist',15,'9998887771'),
(2,'Dr. Anjali Singh','MBBS, MS','Neurologist',10,'9998887772'),
(3,'Dr. Rohan Das','BDS, MDS','Dentist',8,'9998887773'),
(4,'Dr. Preeti Sharma','MBBS, MD','Dermatologist',12,'9998887774'),
(5,'Dr. Aman Verma','MBBS, MS','Orthopedic',9,'9998887775'),
(6,'Dr. Kavya Iyer','BAMS','Ayurvedic',14,'9998887776'),
(7,'Dr. Varun Malhotra','MBBS, MD','General Physician',7,'9998887777'),
(8,'Dr. Snehal Patil','MBBS, MS','ENT Specialist',11,'9998887778'),
(9,'Dr. Rajan Kapoor','BHMS','Homeopathy',16,'9998887779'),
(10,'Dr. Nisha Sharma','MBBS, MD','Pediatrician',13,'9998887780'),
(11,'Dr. Arjun Mehta','MBBS','General Surgeon',5,'9998887781'),
(12,'Dr. Kiran Joshi','MBBS, MS','Ophthalmologist',9,'9998887782'),
(13,'Dr. Rohit Nair','MBBS, MD','Psychiatrist',8,'9998887783'),
(14,'Dr. Meera Desai','MBBS, MS','Gynecologist',10,'9998887784'),
(15,'Dr. Anurag Tiwari','MBBS','Anesthesiologist',6,'9998887785');

-- ============================================
-- ROOMS TABLE
-- ============================================

INSERT INTO Rooms
(r_id, type, capacity, availability)
VALUES
(1,'ICU',2,TRUE),
(2,'General Ward',10,TRUE),
(3,'Private Room',1,FALSE),
(4,'Semi-Private Room',2,TRUE),
(5,'Deluxe Room',1,TRUE),
(6,'VIP Suite',1,FALSE),
(7,'Maternity Ward',5,TRUE),
(8,'Pediatric Ward',6,TRUE),
(9,'Psychiatric Ward',4,FALSE),
(10,'Isolation Room',1,TRUE);

-- ============================================
-- BILLS TABLE
-- ============================================

INSERT INTO Bills
(b_id, p_id, bill_date, amount, status)
VALUES
(1, 1, '2025-03-01', 5000.00, 'Paid'),
(2, 2, '2025-03-05', 3000.00, 'Pending'),
(3, 3, '2025-03-10', 7000.00, 'Unpaid'),
(4, 4, '2025-03-12', 4500.00, 'Paid'),
(5, 5, '2025-03-14', 6500.00, 'Unpaid'),
(6, 6, '2025-03-15', 3200.00, 'Paid'),
(7, 7, '2025-03-17', 7400.00, 'Pending'),
(8, 8, '2025-03-18', 2900.00, 'Paid'),
(9, 9, '2025-03-20', 5000.00, 'Unpaid'),
(10, 10, '2025-03-22', 3500.00, 'Pending'),
(11, 11, '2025-03-24', 6100.00, 'Paid'),
(12, 12, '2025-03-25', 4200.00, 'Paid');

-- ============================================
-- TEST_REPORT TABLE
-- ============================================

INSERT INTO Test_Report
(test_id, p_id, test_type, report_date, result)
VALUES
(1, 1, 'Blood Test', '2025-03-02', 'Normal'),
(2, 2, 'MRI Scan', '2025-03-06', 'Minor Injury Detected'),
(3, 3, 'X-Ray', '2025-03-11', 'Fracture in Left Arm'),
(4, 4, 'CT Scan', '2025-03-13', 'No Issues'),
(5, 5, 'Blood Test', '2025-03-15', 'High Cholesterol'),
(6, 6, 'ECG', '2025-03-16', 'Mild Arrhythmia'),
(7, 7, 'Ultrasound', '2025-03-18', 'Normal'),
(8, 8, 'Liver Function Test', '2025-03-19', 'Slight Abnormality'),
(9, 9, 'Kidney Function Test', '2025-03-21', 'Normal'),
(10, 10, 'X-Ray', '2025-03-23', 'No Issues');

-- ============================================
-- CONSULTS TABLE
-- ============================================

INSERT INTO Consults
(p_id, doctor_id)
VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6),
(7,7),
(8,8),
(9,9),
(10,10),
(11,11),
(12,12),
(1,13),
(2,14),
(3,15);

-- ============================================
-- ASSIGNED TABLE
-- ============================================

INSERT INTO Assigned
(doctor_id, r_id)
VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6),
(7,7),
(8,8),
(9,9),
(10,10);
