# Polyclinic Database (MySQL / MariaDB)

A relational database schema designed for managing basic clinic workflows: doctors, patients, departments, cabinets, diagnoses, and appointments. 

### Database Structure
The schema follows normalization principles and uses `InnoDB` with proper foreign keys and constraints:
* **Department & Cabinet** — clinic departments and room locations by floor.
* **Doctor** — doctor profiles, specialties, schedules, and assigned rooms (1:1 relationship).
* **Patient** — patient records and contact info.
* **Diagnosis** — reference table for medical diagnosis codes.
* **Appointment** — links patients, doctors, visit timestamps, and optional diagnoses.

### Quick Start
Create a database and import the `polyclinic_db.sql` dump (includes sample data for testing queries):
```bash
mysql -u your_user -p your_database < polyclinic_db.sql
