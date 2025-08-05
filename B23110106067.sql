-- 1. Create database
CREATE DATABASE library_db;

-- Connect to the database (in psql or via your DBMS tool)
\c library_db;

-- 2. Create the books table
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    year_published INT,
    isAvailable BOOLEAN,
    price NUMERIC(10, 2),
    publication VARCHAR(255)
);

-- 3. Insert 15 sample books
INSERT INTO books (title, author, year_published, isAvailable, price, publication) VALUES
('The Great Book', 'John Smith', 2001, TRUE, 499.99, 'XYZ'),
('1984', 'George Orwell', 1949, TRUE, 199.99, 'ABC'),
('Brave New World', 'Aldous Huxley', 1932, FALSE, 299.00, 'XYZ'),
('The Catcher in the Rye', 'J.D. Salinger', 1951, TRUE, 399.99, 'LMN'),
('To Kill a Mockingbird', 'Harper Lee', 1960, TRUE, 289.50, 'XYZ'),
('The Book Thief', 'Markus Zusak', 2005, FALSE, 599.00, 'Random House'),
('The Road', 'Cormac McCarthy', 2006, TRUE, 350.00, 'XYZ'),
('The Fault in Our Stars', 'John Green', 2012, TRUE, 450.00, 'Penguin'),
('The Hunger Games', 'Suzanne Collins', 2008, TRUE, 250.75, 'Scholastic'),
('A Game of Thrones', 'George R.R. Martin', 1996, FALSE, 800.00, 'Bantam'),
('Harry Potter and the Sorcerer''s Stone', 'J.K. Rowling', 1997, TRUE, 650.00, 'Bloomsbury'),
('The Alchemist', 'Paulo Coelho', 1988, TRUE, 300.00, 'HarperOne'),
('Life of Pi', 'Yann Martel', 2001, TRUE, 275.00, 'Canongate'),
('The Girl with the Dragon Tattoo', 'Stieg Larsson', 2005, TRUE, 525.25, 'Norstedts'),
('The Kite Runner', 'Khaled Hosseini', 2003, TRUE, 480.00, 'Riverhead');

-- 4. Select all books published after 2000
SELECT * FROM books
WHERE year_published > 2000;

-- 5. Select books with price < 599.00, ordered by price DESC
SELECT * FROM books
WHERE price < 599.00
ORDER BY price DESC;

-- 6. Select top 3 most expensive books
SELECT * FROM books
ORDER BY price DESC
LIMIT 3;

-- 7. Select 2 books skipping first 2, ordered by year_published DESC
SELECT * FROM books
ORDER BY year_published DESC
OFFSET 2 LIMIT 2;

-- 8. Select all books of publication "XYZ" ordered alphabetically by title
SELECT * FROM books
WHERE publication = 'XYZ'
ORDER BY title ASC;
