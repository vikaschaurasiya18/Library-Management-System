
USE library_management;

-- =========================================
-- INSERT SAMPLE BOOKS
-- =========================================

INSERT IGNORE INTO books
(title, author, isbn, total_copies, available_copies)
VALUES
('Java Programming', 'James Gosling', 'ISBN001', 5, 5),
('Database Management', 'Raghu Ramakrishnan', 'ISBN002', 4, 4),
('Clean Code', 'Robert C. Martin', 'ISBN003', 3, 3),
('The Complete Reference C++', 'Herbert Schildt', 'ISBN004', 6, 6),
('Python Crash Course', 'Eric Matthes', 'ISBN005', 5, 5),
('Head First Java', 'Kathy Sierra', 'ISBN006', 4, 4),
('Effective Java', 'Joshua Bloch', 'ISBN007', 3, 3),
('Let Us C', 'Yashavant Kanetkar', 'ISBN008', 5, 5),
('Data Structures Using C', 'Reema Thareja', 'ISBN009', 4, 4),
('Operating System Concepts', 'Abraham Silberschatz', 'ISBN010', 3, 3),
('Computer Networks', 'Andrew Tanenbaum', 'ISBN011', 4, 4),
('Artificial Intelligence', 'Stuart Russell', 'ISBN012', 5, 5),
('Introduction to Algorithms', 'Thomas Cormen', 'ISBN013', 3, 3),
('HTML and CSS', 'Jon Duckett', 'ISBN014', 5, 5),
('JavaScript and JQuery', 'Jon Duckett', 'ISBN015', 4, 4),
('Learning React', 'Alex Banks', 'ISBN016', 3, 3),
('Node.js Design Patterns', 'Mario Casciaro', 'ISBN017', 4, 4),
('MongoDB in Action', 'Kyle Banker', 'ISBN018', 5, 5),
('MySQL Cookbook', 'Paul DuBois', 'ISBN019', 3, 3),
('Spring Boot in Action', 'Craig Walls', 'ISBN020', 4, 4);


-- =========================================
-- VERIFY BOOK DATA
-- =========================================

SELECT * FROM books;


-- =========================================
-- INSERT SAMPLE LIBRARY USERS
-- =========================================

INSERT IGNORE INTO library_users
(name, email, phone, registration_date)
VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876500001', '2026-01-01'),
('Amit Kumar', 'amit@gmail.com', '9876500002', '2026-01-02'),
('Priya Singh', 'priya@gmail.com', '9876500003', '2026-01-03'),
('Neha Verma', 'neha@gmail.com', '9876500004', '2026-01-04'),
('Rohit Das', 'rohit@gmail.com', '9876500005', '2026-01-05'),
('Anjali Gupta', 'anjali@gmail.com', '9876500006', '2026-01-06'),
('Vikram Patel', 'vikram@gmail.com', '9876500007', '2026-01-07'),
('Sneha Roy', 'sneha@gmail.com', '9876500008', '2026-01-08'),
('Karan Mehta', 'karan@gmail.com', '9876500009', '2026-01-09'),
('Pooja Mishra', 'pooja@gmail.com', '9876500010', '2026-01-10'),
('Arjun Reddy', 'arjun@gmail.com', '9876500011', '2026-01-11'),
('Simran Kaur', 'simran@gmail.com', '9876500012', '2026-01-12'),
('Aditya Jain', 'aditya@gmail.com', '9876500013', '2026-01-13'),
('Kavya Nair', 'kavya@gmail.com', '9876500014', '2026-01-14'),
('Manish Yadav', 'manish@gmail.com', '9876500015', '2026-01-15'),
('Riya Kapoor', 'riya@gmail.com', '9876500016', '2026-01-16'),
('Sahil Khan', 'sahil@gmail.com', '9876500017', '2026-01-17'),
('Divya Menon', 'divya@gmail.com', '9876500018', '2026-01-18'),
('Varun Joshi', 'varun@gmail.com', '9876500019', '2026-01-19'),
('Meera Iyer', 'meera@gmail.com', '9876500020', '2026-01-20');


-- =========================================
-- VERIFY USER DATA
-- =========================================

SELECT * FROM library_users;
