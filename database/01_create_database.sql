-- =========================================
-- LIBRARY MANAGEMENT SYSTEM
-- DATABASE AND TABLE CREATION
-- =========================================

-- Create database
CREATE DATABASE IF NOT EXISTS library_management;

-- Select database
USE library_management;


-- =========================================
-- TABLE 1: BOOKS
-- =========================================

CREATE TABLE IF NOT EXISTS books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    total_copies INT NOT NULL,
    available_copies INT NOT NULL,

    CHECK (total_copies >= 0),
    CHECK (available_copies >= 0),
    CHECK (available_copies <= total_copies)
);


-- =========================================
-- TABLE 2: LIBRARY USERS
-- =========================================

CREATE TABLE IF NOT EXISTS library_users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    registration_date DATE NOT NULL
);


-- =========================================
-- TABLE 3: TRANSACTIONS
-- =========================================

CREATE TABLE IF NOT EXISTS transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    user_id INT NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    status ENUM('ISSUED', 'RETURNED') DEFAULT 'ISSUED',

    FOREIGN KEY (book_id)
        REFERENCES books(book_id),

    FOREIGN KEY (user_id)
        REFERENCES library_users(user_id),

    CHECK (due_date >= issue_date),
    CHECK (return_date IS NULL OR return_date >= issue_date)
);


-- =========================================
-- VERIFY TABLES
-- =========================================

SHOW TABLES;
