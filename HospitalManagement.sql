--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

-- Started on 2026-06-26 19:40:01

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 225 (class 1259 OID 18274)
-- Name: assigned; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.assigned (
    doctor_id integer NOT NULL,
    r_id integer NOT NULL
);


ALTER TABLE public.assigned OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 18237)
-- Name: bills; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bills (
    b_id integer NOT NULL,
    p_id integer,
    bill_date date NOT NULL,
    amount numeric(10,2),
    status character varying(10),
    CONSTRAINT bills_amount_check CHECK ((amount >= (0)::numeric)),
    CONSTRAINT bills_status_check CHECK (((status)::text = ANY ((ARRAY['Paid'::character varying, 'Unpaid'::character varying, 'Pending'::character varying])::text[])))
);


ALTER TABLE public.bills OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 18259)
-- Name: consults; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.consults (
    p_id integer NOT NULL,
    doctor_id integer NOT NULL
);


ALTER TABLE public.consults OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 18222)
-- Name: doctors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.doctors (
    doctor_id integer NOT NULL,
    name character varying(100) NOT NULL,
    qualification character varying(100),
    specialization character varying(100),
    experience integer,
    contact character varying(15) NOT NULL,
    CONSTRAINT doctors_experience_check CHECK ((experience >= 0))
);


ALTER TABLE public.doctors OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 18313)
-- Name: doctor_specialization; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.doctor_specialization AS
 SELECT name,
    specialization,
    experience
   FROM public.doctors;


ALTER VIEW public.doctor_specialization OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 18146)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    patient_id integer NOT NULL,
    physician_id integer NOT NULL,
    instruction_code integer NOT NULL,
    date date
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 18213)
-- Name: patient; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.patient (
    p_id integer NOT NULL,
    name character varying(100) NOT NULL,
    age integer,
    dob date NOT NULL,
    gender character varying(10),
    address character varying(255),
    contact character varying(15) NOT NULL,
    CONSTRAINT patient_age_check CHECK ((age > 0)),
    CONSTRAINT patient_gender_check CHECK (((gender)::text = ANY ((ARRAY['Male'::character varying, 'Female'::character varying, 'Other'::character varying])::text[])))
);


ALTER TABLE public.patient OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 18074)
-- Name: room; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.room (
    number integer NOT NULL,
    capacity integer,
    fee numeric(10,2)
);


ALTER TABLE public.room OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 18230)
-- Name: rooms; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rooms (
    r_id integer NOT NULL,
    type character varying(50) NOT NULL,
    capacity integer,
    availability boolean DEFAULT true,
    CONSTRAINT rooms_capacity_check CHECK ((capacity > 0))
);


ALTER TABLE public.rooms OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 17841)
-- Name: test; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.test (
    id integer NOT NULL,
    name character varying(100),
    description character varying(255)
);


ALTER TABLE public.test OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 18289)
-- Name: test_report; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.test_report (
    test_id integer NOT NULL,
    p_id integer,
    test_type character varying(100) NOT NULL,
    report_date date NOT NULL,
    result character varying(255)
);


ALTER TABLE public.test_report OWNER TO postgres;

--
-- TOC entry 4978 (class 0 OID 18274)
-- Dependencies: 225
-- Data for Name: assigned; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.assigned (doctor_id, r_id) FROM stdin;
1	1
2	2
3	3
4	4
5	5
6	6
7	7
8	8
9	9
10	10
\.


--
-- TOC entry 4976 (class 0 OID 18237)
-- Dependencies: 223
-- Data for Name: bills; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bills (b_id, p_id, bill_date, amount, status) FROM stdin;
1	1	2025-03-01	5000.00	Paid
3	3	2025-03-10	7000.00	Unpaid
4	4	2025-03-12	4500.00	Paid
5	5	2025-03-14	6500.00	Unpaid
6	6	2025-03-15	3200.00	Paid
8	8	2025-03-18	2900.00	Paid
9	9	2025-03-20	5000.00	Unpaid
11	11	2025-03-24	6100.00	Paid
16	7	2025-03-27	5100.00	Paid
18	9	2025-03-29	6000.00	Paid
2	2	2025-03-05	3300.00	Pending
7	7	2025-03-17	8140.00	Pending
10	10	2025-03-22	3850.00	Pending
13	3	2025-03-26	5720.00	Pending
15	6	2025-03-26	5280.00	Pending
17	8	2025-03-28	5720.00	Pending
\.


--
-- TOC entry 4977 (class 0 OID 18259)
-- Dependencies: 224
-- Data for Name: consults; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.consults (p_id, doctor_id) FROM stdin;
1	1
2	2
3	3
4	4
5	5
6	6
7	7
8	8
9	9
10	10
11	11
1	13
2	14
3	15
\.


--
-- TOC entry 4974 (class 0 OID 18222)
-- Dependencies: 221
-- Data for Name: doctors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.doctors (doctor_id, name, qualification, specialization, experience, contact) FROM stdin;
1	Dr. Suresh Kumar	MBBS, MD	Cardiologist	15	9998887771
2	Dr. Anjali Singh	MBBS, MS	Neurologist	10	9998887772
3	Dr. Rohan Das	BDS, MDS	Dentist	8	9998887773
4	Dr. Preeti Sharma	MBBS, MD	Dermatologist	12	9998887774
5	Dr. Aman Verma	MBBS, MS	Orthopedic	9	9998887775
6	Dr. Kavya Iyer	BAMS	Ayurvedic	14	9998887776
7	Dr. Varun Malhotra	MBBS, MD	General Physician	7	9998887777
8	Dr. Snehal Patil	MBBS, MS	ENT Specialist	11	9998887778
9	Dr. Rajan Kapoor	BHMS	Homeopathy	16	9998887779
10	Dr. Nisha Sharma	MBBS, MD	Pediatrician	13	9998887780
11	Dr. Arjun Mehta	MBBS	General Surgeon	5	9998887781
12	Dr. Kiran Joshi	MBBS, MS	Ophthalmologist	9	9998887782
13	Dr. Rohit Nair	MBBS, MD	Psychiatrist	8	9998887783
14	Dr. Meera Desai	MBBS, MS	Gynecologist	10	9998887784
15	Dr. Anurag Tiwari	MBBS	Anesthesiologist	6	9998887785
16	Dr. Alok Sharma	MBBS, MD	Oncologist	12	9998887786
\.


--
-- TOC entry 4972 (class 0 OID 18146)
-- Dependencies: 219
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (patient_id, physician_id, instruction_code, date) FROM stdin;
1	2	1001	2023-01-12
2	1	1002	2023-02-18
3	3	1003	2023-03-22
4	4	1004	2023-04-28
5	5	1005	2023-06-01
6	6	1006	2023-06-08
7	7	1007	2023-07-15
8	8	1008	2023-08-20
9	9	1009	2023-09-25
10	10	1010	2023-10-30
11	11	1011	2023-11-05
12	12	1012	2023-12-10
1	2	1005	2023-01-20
2	1	1006	2023-02-25
3	3	1007	2023-03-30
\.


--
-- TOC entry 4973 (class 0 OID 18213)
-- Dependencies: 220
-- Data for Name: patient; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.patient (p_id, name, age, dob, gender, address, contact) FROM stdin;
1	Amit Sharma	45	1980-07-12	Male	123 Green Street, Mumbai	9876543210
3	Rahul Gupta	27	1997-03-15	Male	789 Red Lane, Bangalore	9876543212
4	Neha Verma	50	1975-12-01	Female	101 Yellow Street, Chennai	9876543213
5	Vikas Singh	35	1989-06-18	Male	222 White Avenue, Pune	9876543214
6	Sneha Kapoor	40	1985-09-30	Female	333 Grey Street, Kolkata	9876543215
7	Rajesh Patil	29	1994-11-25	Male	555 Orange Road, Hyderabad	9876543216
8	Ananya Nair	32	1992-04-10	Female	777 Brown Lane, Ahmedabad	9876543217
9	Mohit Reddy	28	1996-07-07	Male	999 Purple Street, Jaipur	9876543218
10	Kavita Joshi	55	1970-03-20	Female	111 Pink Road, Chandigarh	9876543219
11	Harsh Kumar	41	1983-12-15	Male	666 Black Street, Lucknow	9876543220
2	Priya Mehta	30	1995-05-22	Female	456 Blue Road, Delhi	8010725251
13	Sonia Kapoor	38	1987-06-21	Female	123 Lotus Road, Mumbai	9876543230
12	Pooja Deshmukh	26	1998-08-05	Female	888 Cyan Avenue, Bhopal	9876543221
\.


--
-- TOC entry 4971 (class 0 OID 18074)
-- Dependencies: 218
-- Data for Name: room; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.room (number, capacity, fee) FROM stdin;
101	2	2500.00
102	1	3500.00
103	2	2500.00
104	3	1800.00
105	1	4000.00
106	2	2800.00
107	1	3800.00
108	4	1500.00
109	2	2700.00
110	1	4200.00
\.


--
-- TOC entry 4975 (class 0 OID 18230)
-- Dependencies: 222
-- Data for Name: rooms; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rooms (r_id, type, capacity, availability) FROM stdin;
1	ICU	2	t
2	General Ward	10	t
3	Private Room	1	f
4	Semi-Private Room	2	t
5	Deluxe Room	1	t
6	VIP Suite	1	f
7	Maternity Ward	5	t
8	Pediatric Ward	6	t
9	Psychiatric Ward	4	f
10	Isolation Room	1	t
11	General Ward	15	t
\.


--
-- TOC entry 4970 (class 0 OID 17841)
-- Dependencies: 217
-- Data for Name: test; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.test (id, name, description) FROM stdin;
4	Bob Brown	\N
\.


--
-- TOC entry 4979 (class 0 OID 18289)
-- Dependencies: 226
-- Data for Name: test_report; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.test_report (test_id, p_id, test_type, report_date, result) FROM stdin;
1	1	Blood Test	2025-03-02	Normal
2	2	MRI Scan	2025-03-06	Minor Injury Detected
3	3	X-Ray	2025-03-11	Fracture in Left Arm
4	4	CT Scan	2025-03-13	No Issues
5	5	Blood Test	2025-03-15	High Cholesterol
6	6	ECG	2025-03-16	Mild Arrhythmia
7	7	Ultrasound	2025-03-18	Normal
8	8	Liver Function Test	2025-03-19	Slight Abnormality
9	9	Kidney Function Test	2025-03-21	Normal
10	10	X-Ray	2025-03-23	No Issues
12	11	Liver Function Test	2025-03-30	Abnormal
13	11	Liver Function Test	2025-03-30	Abnormal
\.


--
-- TOC entry 4813 (class 2606 OID 18278)
-- Name: assigned assigned_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assigned
    ADD CONSTRAINT assigned_pkey PRIMARY KEY (doctor_id, r_id);


--
-- TOC entry 4809 (class 2606 OID 18243)
-- Name: bills bills_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bills
    ADD CONSTRAINT bills_pkey PRIMARY KEY (b_id);


--
-- TOC entry 4811 (class 2606 OID 18263)
-- Name: consults consults_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.consults
    ADD CONSTRAINT consults_pkey PRIMARY KEY (p_id, doctor_id);


--
-- TOC entry 4801 (class 2606 OID 18229)
-- Name: doctors doctors_contact_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doctors
    ADD CONSTRAINT doctors_contact_key UNIQUE (contact);


--
-- TOC entry 4803 (class 2606 OID 18227)
-- Name: doctors doctors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doctors
    ADD CONSTRAINT doctors_pkey PRIMARY KEY (doctor_id);


--
-- TOC entry 4793 (class 2606 OID 18150)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (patient_id, physician_id, instruction_code);


--
-- TOC entry 4797 (class 2606 OID 18221)
-- Name: patient patient_contact_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patient
    ADD CONSTRAINT patient_contact_key UNIQUE (contact);


--
-- TOC entry 4799 (class 2606 OID 18219)
-- Name: patient patient_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patient
    ADD CONSTRAINT patient_pkey PRIMARY KEY (p_id);


--
-- TOC entry 4791 (class 2606 OID 18078)
-- Name: room room_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.room
    ADD CONSTRAINT room_pkey PRIMARY KEY (number);


--
-- TOC entry 4807 (class 2606 OID 18236)
-- Name: rooms rooms_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rooms
    ADD CONSTRAINT rooms_pkey PRIMARY KEY (r_id);


--
-- TOC entry 4789 (class 2606 OID 17845)
-- Name: test test_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test
    ADD CONSTRAINT test_pkey PRIMARY KEY (id);


--
-- TOC entry 4815 (class 2606 OID 18293)
-- Name: test_report test_report_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_report
    ADD CONSTRAINT test_report_pkey PRIMARY KEY (test_id);


--
-- TOC entry 4805 (class 2606 OID 18312)
-- Name: doctors unq_doctor_name; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doctors
    ADD CONSTRAINT unq_doctor_name UNIQUE (name);


--
-- TOC entry 4794 (class 1259 OID 18330)
-- Name: idx_patient_age_gender; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_patient_age_gender ON public.patient USING btree (age, gender);


--
-- TOC entry 4795 (class 1259 OID 18328)
-- Name: idx_patient_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_patient_name ON public.patient USING btree (name);


--
-- TOC entry 4821 (class 2606 OID 18279)
-- Name: assigned assigned_doctor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assigned
    ADD CONSTRAINT assigned_doctor_id_fkey FOREIGN KEY (doctor_id) REFERENCES public.doctors(doctor_id) ON DELETE CASCADE;


--
-- TOC entry 4822 (class 2606 OID 18284)
-- Name: assigned assigned_r_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assigned
    ADD CONSTRAINT assigned_r_id_fkey FOREIGN KEY (r_id) REFERENCES public.rooms(r_id) ON DELETE CASCADE;


--
-- TOC entry 4816 (class 2606 OID 18244)
-- Name: bills bills_p_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bills
    ADD CONSTRAINT bills_p_id_fkey FOREIGN KEY (p_id) REFERENCES public.patient(p_id) ON DELETE CASCADE;


--
-- TOC entry 4817 (class 2606 OID 18269)
-- Name: consults consults_doctor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.consults
    ADD CONSTRAINT consults_doctor_id_fkey FOREIGN KEY (doctor_id) REFERENCES public.doctors(doctor_id) ON DELETE CASCADE;


--
-- TOC entry 4818 (class 2606 OID 18264)
-- Name: consults consults_p_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.consults
    ADD CONSTRAINT consults_p_id_fkey FOREIGN KEY (p_id) REFERENCES public.patient(p_id) ON DELETE CASCADE;


--
-- TOC entry 4819 (class 2606 OID 18306)
-- Name: consults fk_consult_patient; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.consults
    ADD CONSTRAINT fk_consult_patient FOREIGN KEY (p_id) REFERENCES public.patient(p_id) ON DELETE CASCADE;


--
-- TOC entry 4820 (class 2606 OID 18337)
-- Name: consults fk_consults_patient; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.consults
    ADD CONSTRAINT fk_consults_patient FOREIGN KEY (p_id) REFERENCES public.patient(p_id) ON DELETE CASCADE;


--
-- TOC entry 4823 (class 2606 OID 18294)
-- Name: test_report test_report_p_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.test_report
    ADD CONSTRAINT test_report_p_id_fkey FOREIGN KEY (p_id) REFERENCES public.patient(p_id) ON DELETE CASCADE;


--
-- TOC entry 4985 (class 0 OID 0)
-- Dependencies: 223
-- Name: TABLE bills; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.bills TO billing_user;


--
-- TOC entry 4986 (class 0 OID 0)
-- Dependencies: 224
-- Name: TABLE consults; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT ON TABLE public.consults TO doctor_user;


--
-- TOC entry 4987 (class 0 OID 0)
-- Dependencies: 220
-- Name: TABLE patient; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT ON TABLE public.patient TO doctor_user;
GRANT ALL ON TABLE public.patient TO admin_user;
GRANT SELECT ON TABLE public.patient TO hms_doctor;


-- Completed on 2026-06-26 19:40:02

--
-- PostgreSQL database dump complete
--

