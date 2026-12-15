-- CREATE DATABASE
CREATE DATABASE hospital_db;

-- USE DATABASE
USE hospital_db;


-- 1. CREATE DEPARTMENT TABLE
CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);


-- 2. CREATE DOCTOR TABLE
CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    department_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    specialty VARCHAR(100) NOT NULL,

    CONSTRAINT fk_doctor_department
    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);


-- 3. CREATE PATIENT TABLE
CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone VARCHAR(15) NOT NULL
);


-- 4. CREATE MEDICATION TABLE
CREATE TABLE medication (
    medication_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);


-- 5. CREATE APPOINTMENT TABLE
CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    scheduled_at DATETIME NOT NULL,
    status VARCHAR(30) NOT NULL,

    CONSTRAINT fk_appointment_patient
    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),

    CONSTRAINT fk_appointment_doctor
    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id)
);


-- 6. CREATE PRESCRIPTION TABLE
CREATE TABLE prescription (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    medication_id INT NOT NULL,
    dosage VARCHAR(100) NOT NULL,
    prescribed_on DATE NOT NULL,

    CONSTRAINT fk_prescription_patient
    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),

    CONSTRAINT fk_prescription_medication
    FOREIGN KEY (medication_id)
    REFERENCES medication(medication_id)
);


-- DISPLAY ALL TABLES
SHOW TABLES;


-- DISPLAY TABLE STRUCTURES
DESC department;
DESC doctor;
DESC patient;
DESC medication;
DESC appointment;
DESC prescription;
