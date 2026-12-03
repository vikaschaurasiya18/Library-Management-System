# Library Management System

## Project Overview

The Library Management System is a database management project developed using MySQL. It is designed to manage books, library users, and book transactions efficiently.

The system allows users to maintain book records, manage library members, issue and return books, and track book availability.

## Technologies Used

- MySQL
- MySQL Workbench
- SQL

## Features

- Manage book records.
- Maintain library user details.
- Store book issuing and returning transactions.
- Track available and issued book copies.
- Prevent issuing books when no copies are available.
- Calculate book due dates.
- Identify overdue books.
- View borrowing history of users.
- Generate library tracking reports.

## Database Structure

The project uses a relational database named `library_management` containing three main tables.

### 1. Books

Stores information about books available in the library.

| Column | Description |
|---|---|
| book_id | Unique ID of each book |
| title | Name of the book |
| author | Author of the book |
| isbn | Unique ISBN number |
| total_copies | Total copies available in the library |
| available_copies | Copies currently available |

### 2. Library Users

Stores information about registered library users.

| Column | Description |
|-------------------|------------------------|
| user_id           | Unique ID of each user |
| name              | User's name            |
| email             | User's email address   |
| phone             | User's phone number    |
| registration_date | Date of registration   |

### 3. Transactions

Stores book issuing and returning details.

| Column     | Description |
|----------------|--------------------------------------|
| transaction_id | Unique transaction ID                |
| book_id        | Reference to the books table         |
| user_id        | Reference to the library_users table |
| issue_date     | Date the book was issued             |
| due_date       | Expected return date                 |
| return_date    | Actual return date                   |
| status         | Current transaction status           |

## SQL Concepts Implemented

- Database and table creation
- Primary keys and foreign keys
- Unique and NOT NULL constraints
- CHECK constraints
- INSERT, SELECT, UPDATE and DELETE operations
- JOIN operations
- Aggregate functions such as COUNT()
- GROUP BY and ORDER BY
- Stored procedures
- Transactions and rollback
- Book availability management

## Project Folder Structure

```text
Library-Management-System/
│
├── database/
│   ├── 01_create_database.sql
│   ├── 02_insert_sample_data.sql
│   ├── 03_crud_operations.sql
│   ├── 04_issue_return_books.sql
│   └── 05_tracking_reports.sql
│
└── README.md
```

## How to Run the Project

1. Open MySQL Workbench and connect to your MySQL server.
2. Open the SQL files from the `database` folder.
3. Execute the files in the following order:

   - `01_create_database.sql`
   - `02_insert_sample_data.sql`
   - `03_crud_operations.sql`
   - `04_issue_return_books.sql`
   - `05_tracking_reports.sql`

4. Use the SQL queries to manage books, users, and transactions.

**Note:** Run the scripts in order on a fresh database. The CRUD file includes a temporary test book that it inserts, updates, and deletes.

## Project Objective

The objective of this project is to understand relational database design and implement practical SQL operations for managing a library system.

This project demonstrates the use of MySQL concepts such as table relationships, constraints, stored procedures, transactions, and reporting queries.
