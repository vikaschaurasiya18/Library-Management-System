
USE library_management;

-- =========================================
-- LIBRARY TRACKING AND REPORTS
-- =========================================

-- 1. DISPLAY ALL ISSUED BOOKS
SELECT
    t.transaction_id,
    b.title AS book_title,
    u.name AS user_name,
    t.issue_date,
    t.due_date,
    t.status
FROM transactions t
JOIN books b ON t.book_id = b.book_id
JOIN library_users u ON t.user_id = u.user_id
WHERE t.status = 'ISSUED';


-- 2. DISPLAY ALL RETURNED BOOKS
SELECT
    t.transaction_id,
    b.title AS book_title,
    u.name AS user_name,
    t.issue_date,
    t.return_date,
    t.status
FROM transactions t
JOIN books b ON t.book_id = b.book_id
JOIN library_users u ON t.user_id = u.user_id
WHERE t.status = 'RETURNED';


-- 3. DISPLAY OVERDUE BOOKS
SELECT
    t.transaction_id,
    b.title AS book_title,
    u.name AS user_name,
    u.phone,
    t.issue_date,
    t.due_date
FROM transactions t
JOIN books b ON t.book_id = b.book_id
JOIN library_users u ON t.user_id = u.user_id
WHERE t.status = 'ISSUED'
AND t.due_date < CURDATE();


-- 4. DISPLAY BOOK AVAILABILITY
SELECT
    book_id,
    title,
    total_copies,
    available_copies,
    (total_copies - available_copies) AS issued_copies
FROM books;


-- 5. DISPLAY BORROWING HISTORY OF EACH USER
SELECT
    u.user_id,
    u.name AS user_name,
    b.title AS book_title,
    t.issue_date,
    t.due_date,
    t.return_date,
    t.status
FROM transactions t
JOIN books b ON t.book_id = b.book_id
JOIN library_users u ON t.user_id = u.user_id
ORDER BY u.user_id, t.issue_date DESC;


-- 6. COUNT TOTAL BOOKS BORROWED BY EACH USER
SELECT
    u.user_id,
    u.name AS user_name,
    COUNT(t.transaction_id) AS total_books_borrowed
FROM library_users u
LEFT JOIN transactions t ON u.user_id = t.user_id
GROUP BY u.user_id, u.name;


-- 7. COUNT HOW MANY TIMES EACH BOOK HAS BEEN BORROWED
SELECT
    b.book_id,
    b.title,
    COUNT(t.transaction_id) AS total_times_borrowed
FROM books b
LEFT JOIN transactions t ON b.book_id = t.book_id
GROUP BY b.book_id, b.title
ORDER BY total_times_borrowed DESC;


-- 8. DISPLAY CURRENTLY ISSUED BOOK COUNT
SELECT
    COUNT(*) AS currently_issued_books
FROM transactions
WHERE status = 'ISSUED';
