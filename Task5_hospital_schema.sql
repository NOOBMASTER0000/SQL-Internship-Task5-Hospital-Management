-- Task 5: SQL Joins (Inner, Left, Right, Full)
-- Database: HospitalDB
-- Objective: Combine data from multiple tables using different JOIN types

USE HospitalDB;

-- ----------------------------------------------------------
-- 1. INNER JOIN
-- Returns only matching records from both tables
-- ----------------------------------------------------------

SELECT 
    Doctors.DoctorName,
    Doctors.Specialty,
    Departments.DeptName,
    Departments.Location
FROM Doctors
INNER JOIN Departments
ON Doctors.DepartmentID = Departments.DepartmentID;

-- ----------------------------------------------------------
-- 2. LEFT JOIN
-- Returns all records from Doctors, even if they don't have a department
-- ----------------------------------------------------------

SELECT 
    Doctors.DoctorName,
    Doctors.Specialty,
    Departments.DeptName,
    Departments.Location
FROM Doctors
LEFT JOIN Departments
ON Doctors.DepartmentID = Departments.DepartmentID;

-- ----------------------------------------------------------
-- 3. RIGHT JOIN
-- Returns all departments, even if no doctor is assigned
-- ----------------------------------------------------------

SELECT 
    Doctors.DoctorName,
    Doctors.Specialty,
    Departments.DeptName,
    Departments.Location
FROM Doctors
RIGHT JOIN Departments
ON Doctors.DepartmentID = Departments.DepartmentID;

-- ----------------------------------------------------------
-- 4. FULL OUTER JOIN
-- Returns all doctors and departments, showing NULL where no match exists
-- (Note: FULL OUTER JOIN not supported in MySQL; use UNION of LEFT and RIGHT joins)
-- ----------------------------------------------------------

SELECT 
    Doctors.DoctorName,
    Doctors.Specialty,
    Departments.DeptName,
    Departments.Location
FROM Doctors
LEFT JOIN Departments
ON Doctors.DepartmentID = Departments.DepartmentID

UNION

SELECT 
    Doctors.DoctorName,
    Doctors.Specialty,
    Departments.DeptName,
    Departments.Location
FROM Doctors
RIGHT JOIN Departments
ON Doctors.DepartmentID = Departments.DepartmentID;

-- ----------------------------------------------------------
-- 5. Additional Join Example (Doctors and Bills)
-- Show doctor names along with billed amount and payment status
-- ----------------------------------------------------------

SELECT 
    Doctors.DoctorName,
    Doctors.Specialty,
    Bills.BillID,
    Bills.BillDate,
    Bills.Amount,
    Bills.PaymentStatus
FROM Bills
INNER JOIN Appointments
ON Bills.AppointmentID = Appointments.AppointmentID
INNER JOIN Doctors
ON Appointments.DoctorID = Doctors.DoctorID;

-- ----------------------------------------------------------
-- 6. LEFT JOIN Example (Patients and Bills)
-- Displays all patients and their billing details (if available)
-- ----------------------------------------------------------

SELECT 
    Patients.PatientName,
    Patients.Gender,
    Patients.Address,
    Bills.Amount,
    Bills.PaymentStatus
FROM Patients
LEFT JOIN Bills
ON Patients.PatientID = Bills.BillID;

