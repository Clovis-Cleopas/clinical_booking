-- Create the database for the Clinic Booking System
CREATE DATABASE ClinicBookingSystem;
USE ClinicBookingSystem;

-- Create the Patients table to store patient information
CREATE TABLE Patients (
    PatientID INT AUTO_INCREMENT,
    MedicalID VARCHAR(20) UNIQUE NOT NULL, -- Unique medical ID for each patient
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15),
    DateOfBirth DATE NOT NULL,
    PRIMARY KEY (PatientID)
);

-- Create the Departments table to store clinic department information
CREATE TABLE Departments (
    DepartmentID INT AUTO_INCREMENT,
    DepartmentName VARCHAR(50) NOT NULL,
    Description TEXT,
    PRIMARY KEY (DepartmentID)
);

-- Create the Doctors table to store doctor information
CREATE TABLE Doctors (
    DoctorID INT AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15),
    Specialization VARCHAR(100) NOT NULL,
    PRIMARY KEY (DoctorID)
);

-- Create the Doctor_Departments table to manage Many-to-Many relationship between Doctors and Departments
CREATE TABLE Doctor_Departments (
    DoctorID INT,
    DepartmentID INT,
    PRIMARY KEY (DoctorID, DepartmentID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE CASCADE,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID) ON DELETE CASCADE
);

-- Create the Appointments table to store appointment details
CREATE TABLE Appointments (
    AppointmentID INT AUTO_INCREMENT,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    AppointmentDate DATETIME NOT NULL,
    Status ENUM('Scheduled', 'Completed', 'Cancelled') NOT NULL DEFAULT 'Scheduled',
    Notes TEXT,
    PRIMARY KEY (AppointmentID),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE CASCADE,
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE CASCADE
);

-- Create a trigger to ensure AppointmentDate is not in the past
DELIMITER //
CREATE TRIGGER BeforeAppointmentInsert
BEFORE INSERT ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.AppointmentDate < CURRENT_TIMESTAMP THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Appointment date cannot be in the past';
    END IF;
END //
DELIMITER ;

-- Insert sample data into Patients
INSERT INTO Patients (MedicalID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
    ('MED123', 'John', 'Doe', 'john.doe@email.com', '555-0101', '1985-06-15'),
    ('MED124', 'Jane', 'Smith', 'jane.smith@email.com', '555-0102', '1990-03-22'),
    ('MED125', 'Emily', 'Clark', 'emily.clark@email.com', '555-0103', '1978-11-30');

-- Insert sample data into Departments
INSERT INTO Departments (DepartmentName, Description)
VALUES
    ('Cardiology', 'Heart-related treatments'),
    ('Pediatrics', 'Care for children'),
    ('Orthopedics', 'Bone and joint treatments');

-- Insert sample data into Doctors
INSERT INTO Doctors (FirstName, LastName, Email, Phone, Specialization)
VALUES
    ('Alice', 'Brown', 'alice.brown@email.com', '555-0201', 'Cardiologist'),
    ('Bob', 'Wilson', 'bob.wilson@email.com', '555-0202', 'Pediatrician'),
    ('Carol', 'Davis', 'carol.davis@email.com', '555-0203', 'Orthopedic Surgeon');

-- Insert sample data into Doctor_DepartmentsAppointmentIDAppointmentIDPatientID
INSERT INTO Doctor_Departments (DoctorID, DepartmentID)
VALUES
    (1, 1), -- Alice Brown in Cardiology
    (2, 2), -- Bob Wilson in Pediatrics
    (3, 3), -- Carol Davis in Orthopedics
    (1, 3); -- Alice Brown also in Orthopedics (Many-to-Many example)

-- Insert sample data into Appointments
INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Status, Notes)
VALUES
    (1, 1, '2025-10-01 10:00:00', 'Scheduled', 'Heart checkup'),
    (2, 2, '2025-10-02 14:00:00', 'Scheduled', 'Child vaccination'),
    (3, 3, '2025-10-03 09:00:00', 'Scheduled', 'Knee consultation');