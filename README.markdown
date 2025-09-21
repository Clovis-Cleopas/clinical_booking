# Clinic Booking System Database

## Overview
The **Clinic Booking System Database** is a relational database designed to manage clinic operations, including patient information, doctor details, department assignments, and appointment scheduling. Built using MySQL, the database adheres to normalization principles and incorporates proper constraints to ensure data integrity and efficient storage. This project was developed as part of a database design assignment to demonstrate proficiency in creating well-structured relational schemas with appropriate relationships and constraints.

## Features
- **Tables**: Includes `Patients`, `Doctors`, `Departments`, `Doctor_Departments`, and `Appointments` tables.
- **Relationships**:
  - **One-to-Many**: Patients and doctors can have multiple appointments; departments can have multiple doctors.
  - **Many-to-Many**: Doctors can work in multiple departments, managed via the `Doctor_Departments` table.
  - **One-to-One**: Each patient has a unique medical ID.
- **Constraints**:
  - Primary keys for unique record identification.
  - Foreign keys with `ON DELETE CASCADE` for referential integrity.
  - `NOT NULL` and `UNIQUE` constraints for mandatory and unique fields.
  - A trigger to prevent scheduling appointments in the past.
- **Sample Data**: Includes sample records for testing and demonstration purposes.

## Prerequisites
To set up and run this database, you need:
- **MySQL**: Version 5.7 or later (tested with MySQL 8.0).
- **MySQL Workbench** or another SQL client (e.g., DBeaver, phpMyAdmin).
- A code editor (e.g., Visual Studio Code) for viewing or editing the `.sql` file.
- Basic knowledge of SQL and database management.

## Installation
1. **Clone or Download the Repository**:
   - Clone the repository from GitHub:
     ```bash
     git clone https://github.com/your-username/clinic-booking-system.git
     ```
   - Alternatively, download the `clinic_booking_system.sql` file and this README.

2. **Set Up MySQL**:
   - Ensure MySQL is installed and running on your system.
   - Open MySQL Workbench or your preferred SQL client and connect to your MySQL server.

3. **Run the SQL Script**:
   - Open the `clinic_booking_system.sql` file in MySQL Workbench.
   - Execute the entire script to:
     - Create the `ClinicBookingSystem` database.
     - Create all tables with constraints and relationships.
     - Insert sample data for testing.
   - Alternatively, run the script via the MySQL command line:
     ```bash
     mysql -u your-username -p < clinic_booking_system.sql
     ```

## Database Structure
The database consists of the following tables:

| Table                | Description                                                                 | Key Columns                              |
|----------------------|-----------------------------------------------------------------------------|------------------------------------------|
| `Patients`           | Stores patient details (e.g., name, email, medical ID).                     | `PatientID` (PK), `MedicalID` (UNIQUE)   |
| `Departments`        | Stores clinic department information (e.g., Cardiology).                    | `DepartmentID` (PK)                      |
| `Doctors`            | Stores doctor details (e.g., name, specialization).                         | `DoctorID` (PK), `Email` (UNIQUE)        |
| `Doctor_Departments` | Manages Many-to-Many relationship between doctors and departments.          | `DoctorID`, `DepartmentID` (Composite PK)|
| `Appointments`       | Stores appointment details (e.g., date, status, patient, doctor).           | `AppointmentID` (PK)                     |

### Relationships
- **One-to-Many**:
  - `Patients` to `Appointments`: A patient can have multiple appointments.
  - `Doctors` to `Appointments`: A doctor can have multiple appointments.
  - `Departments` to `Doctor_Departments`: A department can have multiple doctors.
- **Many-to-Many**:
  - `Doctors` to `Departments`: Managed via the `Doctor_Departments` table.
- **One-to-One**:
  - Each patient has a unique `MedicalID`.

### Constraints
- **Primary Keys**: Ensure unique identification of records.
- **Foreign Keys**: Enforce referential integrity with `ON DELETE CASCADE`.
- **NOT NULL**: Applied to mandatory fields (e.g., `FirstName`, `Email`).
- **UNIQUE**: Ensures unique values for fields like `MedicalID` and `Email`.
- **Trigger**: A `BEFORE INSERT` trigger on `Appointments` prevents scheduling appointments with past dates.

## Usage
1. **Query the Database**:
   - After running the script, you can query the database using SQL. Example queries:
     ```sql
     -- List all appointments with patient and doctor names
     SELECT a.AppointmentID, p.FirstName AS PatientFirstName, p.LastName AS PatientLastName,
            d.FirstName AS DoctorFirstName, d.LastName AS DoctorLastName, a.AppointmentDate, a.Status
     FROM Appointments a
     JOIN Patients p ON a.PatientID = p.PatientID
     JOIN Doctors d ON a.DoctorID = d.DoctorID;
     ```

     ```sql
     -- List doctors and their departments
     SELECT d.FirstName, d.LastName, dep.DepartmentName
     FROM Doctors d
     JOIN Doctor_Departments dd ON d.DoctorID = dd.DoctorID
     JOIN Departments dep ON dd.DepartmentID = dep.DepartmentID;
     ```

2. **Test the Trigger**:
   - Try inserting an appointment with a past date to verify the trigger:
     ```sql
     INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Status, Notes)
     VALUES (1, 1, '2023-01-01 10:00:00', 'Scheduled', 'Test past date');
     ```
     This will fail with the error: "Appointment date cannot be in the past".

3. **Extend the Database**:
   - Add more tables (e.g., for billing or prescriptions) by modifying the `.sql` file.
   - Update constraints or add new triggers as needed.

## Notes
- **MySQL Version Compatibility**: The script is compatible with MySQL 5.7 and later. The `CHECK` constraint was replaced with a trigger due to limitations in older MySQL versions (pre-8.0.19) regarding `CURRENT_TIMESTAMP` in `CHECK` constraints.
- **Extensibility**: The schema can be extended to include additional features like billing, medical records, or staff management.
- **Sample Data**: The provided sample data is minimal but sufficient to test relationships and constraints.

