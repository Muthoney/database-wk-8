Student Records Database (MySQL)
Overview
This project is a simple **Relational Database Management System (RDBMS)** built using **MySQL**.  
It demonstrates how to design and implement a database with tables, constraints, and relationships**.  

The system is modeled around a **Student Records System**, which manages students, courses, enrollments, and instructors.  

---

 Database Schema
The database consists of the following tables:

1. Students
   - Stores student information such as name, email, and date of birth.
   - `StudentID` is the primary key.

2. Courses
   - Stores course details like course name and credits.
   - `CourseID` is the primary key.

3. Enrollments
   - Connects students to courses (Many-to-Many relationship).
   - Each record links one student to one course.
   - Has foreign keys referencing `Students` and `Courses`.

4. Instructors
   - Stores instructor details.
   - `InstructorID` is the primary key.

5. **CourseAssignments**
   - Assigns instructors to courses (One-to-Many relationship).
   - Ensures no duplicate assignment for the same course and instructor.

---

 Key Features
- Uses **Primary Keys** to uniquely identify records.
- Uses **Foreign Keys** to enforce relationships between tables.
- **NOT NULL** ensures required fields are always filled.
- **UNIQUE** ensures no duplicate values for certain attributes (e.g., emails).
- Demonstrates **One-to-Many** and **Many-to-Many** relationships.

---

Setup Instructions
1. Open MySQL Workbench (or your preferred SQL client).
2. Create a new database by running the script:
   ```sql
   CREATE DATABASE StudentRecordsDB;
   USE StudentRecordsDB;
