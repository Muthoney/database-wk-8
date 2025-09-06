-- answers.sql
-- Student Records Database
-- Author: [Your Name]
-- Date: [Date]

--------------------------------------------------------
-- Create Database
--------------------------------------------------------
CREATE DATABASE StudentRecordsDB;

-- Use the new database
USE StudentRecordsDB;

--------------------------------------------------------
-- Create Tables
--------------------------------------------------------

-- Students Table
CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    DateOfBirth DATE NOT NULL
);

-- Courses Table
CREATE TABLE Courses (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Credits INT NOT NULL
);

-- Enrollments Table (Many-to-Many relationship between Students and Courses)
CREATE TABLE Enrollments (
    EnrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL DEFAULT (CURRENT_DATE),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    UNIQUE(StudentID, CourseID) -- prevents duplicate enrollments
);

-- Instructors Table
CREATE TABLE Instructors (
    InstructorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

-- Assignments Table (One-to-Many: each course can have multiple instructors)
CREATE TABLE CourseAssignments (
    AssignmentID INT AUTO_INCREMENT PRIMARY KEY,
    CourseID INT NOT NULL,
    InstructorID INT NOT NULL,
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    FOREIGN KEY (InstructorID) REFERENCES Instructors(InstructorID),
    UNIQUE(CourseID, InstructorID) -- ensures no duplicate assignment
);

--------------------------------------------------------
-- Example Data Inserts (Optional for Testing)
--------------------------------------------------------

INSERT INTO Students (FirstName, LastName, Email, DateOfBirth) VALUES
('John', 'Doe', 'john.doe@email.com', '2000-05-15'),
('Jane', 'Smith', 'jane.smith@email.com', '2001-08-20'),
('Emily', 'Clark', 'emily.clark@email.com', '1999-12-01');

INSERT INTO Courses (CourseName, Credits) VALUES
('Database Systems', 3),
('Web Development', 4),
('Computer Networks', 3);

INSERT INTO Instructors (FirstName, LastName, Email) VALUES
('Alice', 'Johnson', 'alice.johnson@email.com'),
('Bob', 'Williams', 'bob.williams@email.com');

INSERT INTO Enrollments (StudentID, CourseID) VALUES
(1, 1),
(1, 2),
(2, 1),
(3, 3);

INSERT INTO CourseAssignments (CourseID, InstructorID) VALUES
(1, 1),
(2, 2),
(3, 1);

--------------------------------------------------------
-- End of Script
--------------------------------------------------------
