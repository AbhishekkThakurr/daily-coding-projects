-- Hospital Patients & Appointments Analysis
-- A self-contained practice script: three small tables (patients, doctors,
-- appointments) plus queries that answer real hospital questions.
--
-- Run it in MySQL:
--   mysql -u root -p < hospital-patients.sql
-- Or in SQLite (this file uses only standard SQL, so it works there too):
--   sqlite3 :memory: < hospital-patients.sql
--
-- Expected results are shown in comments under each query.

DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS doctors;
DROP TABLE IF EXISTS patients;

CREATE TABLE patients (
    patient_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    city TEXT NOT NULL,
    age INTEGER NOT NULL
);

CREATE TABLE doctors (
    doctor_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    specialization TEXT NOT NULL
);

CREATE TABLE appointments (
    appointment_id INTEGER PRIMARY KEY,
    patient_id INTEGER NOT NULL,
    doctor_id INTEGER NOT NULL,
    visit_date TEXT NOT NULL,
    fee INTEGER NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES patients (patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors (doctor_id)
);

INSERT INTO patients (patient_id, name, city, age) VALUES
    (1, 'Aarav', 'Panipat', 21),
    (2, 'Ishita', 'Delhi', 24),
    (3, 'Priya', 'Rohtak', 30),
    (4, 'Rahul', 'Karnal', 45),
    (5, 'Sana', 'Delhi', 38);

INSERT INTO doctors (doctor_id, name, specialization) VALUES
    (1, 'Dr. Sharma', 'Cardiology'),
    (2, 'Dr. Verma', 'Dermatology'),
    (3, 'Dr. Gupta', 'Orthopedics'),
    (4, 'Dr. Singh', 'Neurology');

INSERT INTO appointments (appointment_id, patient_id, doctor_id, visit_date, fee) VALUES
    (1, 1, 2, '2026-11-10', 800),
    (2, 2, 1, '2026-11-11', 1500),
    (3, 3, 3, '2026-11-12', 1200),
    (4, 1, 2, '2026-11-15', 800),
    (5, 4, 1, '2026-11-16', 1500),
    (6, 2, 1, '2026-11-18', 1500),
    (7, 5, 3, '2026-11-20', 1200);

-- Q1: Total fee collected from all appointments.
SELECT SUM(fee) AS total_fee_collected
FROM appointments;
-- Expected: 8500

-- Q2: Total fee paid by each patient, biggest payer first.
-- Patients with no appointment do not appear.
SELECT p.name, SUM(a.fee) AS total_paid
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
GROUP BY p.name
ORDER BY total_paid DESC, p.name;
-- Expected (biggest payer first):
-- Ishita | 3000
-- Aarav  | 1600
-- Rahul  | 1500
-- Priya  | 1200
-- Sana   | 1200

-- Q3: Doctors who have no appointments yet (LEFT JOIN finds the missing rows).
SELECT d.doctor_id, d.name, d.specialization
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
WHERE a.appointment_id IS NULL;
-- Expected:
-- 4 | Dr. Singh | Neurology

-- Q4: Patients who visited more than once (HAVING filters after GROUP BY).
SELECT p.name, COUNT(*) AS visits
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
GROUP BY p.name
HAVING COUNT(*) > 1
ORDER BY visits DESC, p.name;
-- Expected:
-- Aarav  | 2
-- Ishita | 2

-- Q5: Every appointment with patient and doctor names, labelled
-- HIGH FEE (1500 or more) or STANDARD FEE.
SELECT a.appointment_id, p.name AS patient, d.name AS doctor,
       a.visit_date, a.fee,
       CASE WHEN a.fee >= 1500 THEN 'HIGH FEE' ELSE 'STANDARD FEE' END AS fee_label
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
ORDER BY a.appointment_id;
-- Expected:
-- 1 | Aarav  | Dr. Verma  | 2026-11-10 | 800  | STANDARD FEE
-- 2 | Ishita | Dr. Sharma | 2026-11-11 | 1500 | HIGH FEE
-- 3 | Priya  | Dr. Gupta  | 2026-11-12 | 1200 | STANDARD FEE
-- 4 | Aarav  | Dr. Verma  | 2026-11-15 | 800  | STANDARD FEE
-- 5 | Rahul  | Dr. Sharma | 2026-11-16 | 1500 | HIGH FEE
-- 6 | Ishita | Dr. Sharma | 2026-11-18 | 1500 | HIGH FEE
-- 7 | Sana   | Dr. Gupta  | 2026-11-20 | 1200 | STANDARD FEE

-- Q6: How many appointments each specialization handled.
SELECT d.specialization, COUNT(*) AS appointments_handled
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.specialization
ORDER BY appointments_handled DESC, d.specialization;
-- Expected:
-- Cardiology   | 3
-- Dermatology  | 2
-- Orthopedics  | 2
