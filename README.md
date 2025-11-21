# Student Database Management and API Project

## 📘 Project Overview

This project is split into two parts:

Question 1: Database Management System (Library Management)
A MySQL-based relational database that models a simple library system including books, authors, members, and loans.

 Question 2: CRUD API (Contact Book)
A RESTful API built using FastAPI (or Node.js) to manage contact information with full CRUD functionality and MySQL integration.


 
 For Question 1:
1. Open MySQL Workbench or CLI
2. Run the `library_management.sql` file in the `question1_database/` directory

For Question 2:
1. Navigate to `question2_api/`
2. Install dependencies:
   - **Python**: `pip install -r requirements.txt`
   - **Node.js**: `npm install`
3. Start the server:
   - **Python**: `uvicorn main:app --reload`
   - **Node.js**: `node app.js`
4. Import `contact_book.sql` to your MySQL server before running the API

--- 📊 ERD Diagram

![ERD](question1_database/erd.png)
