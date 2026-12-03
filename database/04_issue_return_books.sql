USE library_management;

-- Remove old procedures if they already exist
DROP PROCEDURE IF EXISTS issue_book;
DROP PROCEDURE IF EXISTS return_book;


-- =========================================
-- PROCEDURE 1: ISSUE BOOK
-- =========================================

DELIMITER $$

CREATE PROCEDURE issue_book(
    IN p_book_id INT,
    IN p_user_id INT
)
BEGIN
    DECLARE v_available INT;
    DECLARE v_user_count INT;
    DECLARE v_book_count INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Check whether the user exists
    SELECT COUNT(*)
    INTO v_user_count
    FROM library_users
    WHERE user_id = p_user_id;

    IF v_user_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User does not exist';
    END IF;

    -- Check whether the book exists
    SELECT COUNT(*)
    INTO v_book_count
    FROM books
    WHERE book_id = p_book_id;

    IF v_book_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Book does not exist';
    END IF;

    -- Check availability and lock the book row
    SELECT available_copies
    INTO v_available
    FROM books
    WHERE book_id = p_book_id
    FOR UPDATE;

    IF v_available <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Book is not available';
    END IF;

    -- Create the transaction record
    INSERT INTO transactions
    (book_id, user_id, issue_date, due_date, status)
    VALUES
    (
        p_book_id,
        p_user_id,
        CURDATE(),
        DATE_ADD(CURDATE(), INTERVAL 14 DAY),
        'ISSUED'
    );

    -- Reduce available copies by one
    UPDATE books
    SET available_copies = available_copies - 1
    WHERE book_id = p_book_id;

    COMMIT;

    SELECT LAST_INSERT_ID() AS transaction_id,
           'Book issued successfully' AS message;

END $$

DELIMITER ;


-- =========================================
-- PROCEDURE 2: RETURN BOOK
-- =========================================

DELIMITER $$

CREATE PROCEDURE return_book(
    IN p_transaction_id INT
)
BEGIN
    DECLARE v_book_id INT;
    DECLARE v_status VARCHAR(10);
    DECLARE v_transaction_count INT;
    DECLARE v_available INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Check whether the transaction exists
    SELECT COUNT(*)
    INTO v_transaction_count
    FROM transactions
    WHERE transaction_id = p_transaction_id;

    IF v_transaction_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Transaction does not exist';
    END IF;

    -- Get book ID and transaction status
    SELECT book_id, status
    INTO v_book_id, v_status
    FROM transactions
    WHERE transaction_id = p_transaction_id
    FOR UPDATE;

    -- Check whether the book is currently issued
    IF v_status <> 'ISSUED' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Book has already been returned';
    END IF;

    -- Lock the corresponding book row
    SELECT available_copies
    INTO v_available
    FROM books
    WHERE book_id = v_book_id
    FOR UPDATE;

    -- Update transaction details
    UPDATE transactions
    SET return_date = CURDATE(),
        status = 'RETURNED'
    WHERE transaction_id = p_transaction_id;

    -- Increase available copies
    UPDATE books
    SET available_copies = available_copies + 1
    WHERE book_id = v_book_id;

    COMMIT;

    SELECT 'Book returned successfully' AS message;

END $$

DELIMITER ;


-- =========================================
-- TESTING QUERIES
-- =========================================

-- CALL issue_book(1, 1);
-- CALL return_book(1);


-- =========================================
-- VERIFICATION QUERIES
-- =========================================

SELECT * FROM books;

SELECT * FROM library_users;

SELECT * FROM transactions;

-- SELECT * FROM books WHERE book_id = 1;
-- SELECT * FROM transactions WHERE transaction_id = 1;
