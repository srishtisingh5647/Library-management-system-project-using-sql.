-- MINI PROJECT: LIBRARY MANAGEMENT SYSTEM

-- 1. Create Database
CREATE DATABASE library_db;
USE library_db;

-- 2. Create Tables
CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(100),
    category VARCHAR(50),
    available_copies INT
);

CREATE TABLE members (
    member_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    join_date DATE
);

CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    book_id INT,
    member_id INT,
    issue_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- 3. Insert Data
INSERT INTO books VALUES
(1, 'Harry Potter', 'J.K. Rowling', 'Fantasy', 5),
(2, 'Atomic Habits', 'James Clear', 'Self Help', 3),
(3, 'Clean Code', 'Robert C. Martin', 'Programming', 2);

INSERT INTO members VALUES
(1, 'Alice', 'alice@gmail.com', '2024-01-10'),
(2, 'Bob', 'bob@gmail.com', '2024-02-15');

INSERT INTO loans VALUES
(1, 1, 1, '2024-03-01', NULL),
(2, 3, 2, '2024-03-05', '2024-03-20');

-- 4. Queries

-- a) Show all available books
SELECT * FROM books
WHERE available_copies > 0;

-- b) Books borrowed by members
SELECT m.name, b.title, l.issue_date, l.return_date
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b ON l.book_id = b.book_id;

-- c) Currently borrowed books
SELECT m.name, b.title
FROM loans l
JOIN members m ON l.member_id = m.member_id
JOIN books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL;

-- d) Total books borrowed by each member
SELECT m.name, COUNT(l.loan_id) AS total_books
FROM members m
LEFT JOIN loans l ON m.member_id = l.member_id
GROUP BY m.name;

-- e) Update return date
UPDATE loans
SET return_date = '2024-03-25'
WHERE loan_id = 1;

-- f) Delete a member
DELETE FROM members
WHERE member_id = 2;

-- g) Drop tables (optional)
-- DROP TABLE loans;
-- DROP TABLE members;
-- DROP TABLE books;
