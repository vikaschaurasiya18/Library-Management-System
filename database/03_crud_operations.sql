
USE library_management;

-- =========================================
-- CRUD OPERATIONS
-- =========================================


-- =========================================
-- 1. CREATE: INSERT NEW BOOK
-- =========================================

INSERT INTO books
(title, author, isbn, total_copies, available_copies)
VALUES
('SQL Practice Book', 'John Smith', 'CRUDTEST001', 2, 2);


-- =========================================
-- 2. READ: DISPLAY ALL BOOKS
-- =========================================

SELECT * FROM books;


-- Display a particular book using ID
SELECT *
FROM books
WHERE book_id = 1;


-- Search books by title
SELECT *
FROM books
WHERE title LIKE '%Java%';


-- Display books with more than 3 available copies
SELECT *
FROM books
WHERE available_copies > 3;


-- =========================================
-- 3. UPDATE: MODIFY BOOK DETAILS
-- =========================================

UPDATE books
SET title = 'SQL Practice Book - Updated'
WHERE isbn = 'CRUDTEST001';


-- Verify updated book
SELECT *
FROM books
WHERE isbn = 'CRUDTEST001';


-- =========================================
-- 4. DELETE: REMOVE A BOOK
-- =========================================

DELETE FROM books
WHERE isbn = 'CRUDTEST001';


-- Verify deletion
SELECT *
FROM books
WHERE isbn = 'CRUDTEST001';


-- =========================================
-- ADDITIONAL USER READ OPERATIONS
-- =========================================

-- Display all library users
SELECT * FROM library_users;


-- Search user by email
SELECT *
FROM library_users
WHERE email = 'rahul@gmail.com';


-- =========================================
-- TRANSACTION HISTORY
-- =========================================

SELECT * FROM transactions;
