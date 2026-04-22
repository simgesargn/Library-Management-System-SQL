CREATE TABLE students(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    surname VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    register_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE staff(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    surname VARCHAR(100) NOT NULL,
    position VARCHAR(100),
    email VARCHAR(100) UNIQUE
);

CREATE TABLE categories(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE authors(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE publishers(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE books(
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    category_id INTEGER,
    publisher_id INTEGER,
    published_year INT,
    available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (category_id) REFERENCES categories(id),
    FOREIGN KEY (publisher_id) REFERENCES publishers(id)
);

CREATE TABLE book_authors(
    id SERIAL PRIMARY KEY,
    book_id INTEGER,
    author_id INTEGER,
    FOREIGN KEY (book_id) REFERENCES books(id),
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE loans(
    id SERIAL PRIMARY KEY,
    student_id INTEGER NOT NULL,
    book_id INTEGER NOT NULL,
    loan_date DATE DEFAULT CURRENT_DATE,
    return_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (book_id) REFERENCES books(id)
);

CREATE TABLE fines(
    id SERIAL PRIMARY KEY,
    student_id INTEGER,
    amount DECIMAL(6,2),
    reason VARCHAR(200),
    FOREIGN KEY (student_id) REFERENCES students(id)
);

---

ALTER TABLE students ADD COLUMN gsm VARCHAR(20);
ALTER TABLE students ALTER COLUMN gsm SET NOT NULL;

---STUDENTS---
INSERT INTO students(name,surname,email,gsm) VALUES ('Simge','Sargin','simge@mail.com','+90531');
INSERT INTO students(name,surname,email,gsm) VALUES ('Beyza','Kisa','beyza@mail.com','+90532');
INSERT INTO students(name,surname,email,gsm) VALUES ('Irem','Kosova','irem@mail.com','+90533');
INSERT INTO students(name,surname,email,gsm) VALUES ('Birsen','Bulut','birsen@mail.com','+90534');
INSERT INTO students(name,surname,email,gsm) VALUES ('Fatih','Kocak','fatih@mail.com','+90535');

---STAFF---
INSERT INTO staff(name,surname,position,email) VALUES ('Ahmet','Yilmaz','Librarian','a@mail.com');
INSERT INTO staff(name,surname,position,email) VALUES ('Ayse','Demir','Assistant','b@mail.com');
INSERT INTO staff(name,surname,position,email) VALUES ('Mehmet','Kaya','Manager','c@mail.com');
INSERT INTO staff(name,surname,position,email) VALUES ('Elif','Celik','Staff','d@mail.com');
INSERT INTO staff(name,surname,position,email) VALUES ('Can','Acar','Staff','e@mail.com');

---CATEGORIES---
INSERT INTO categories(name) VALUES ('Novel');
INSERT INTO categories(name) VALUES ('Dystopia');
INSERT INTO categories(name) VALUES ('Classic');
INSERT INTO categories(name) VALUES ('Children');
INSERT INTO categories(name) VALUES ('Science');

---AUTHORS---
INSERT INTO authors(name) VALUES ('Charles Dickens');
INSERT INTO authors(name) VALUES ('Victor Hugo');
INSERT INTO authors(name) VALUES ('Roald Dahl');
INSERT INTO authors(name) VALUES ('George Orwell');
INSERT INTO authors(name) VALUES ('Antoine de Saint-Exupery');

---PUBLISHERS---
INSERT INTO publishers(name) VALUES ('Penguin');
INSERT INTO publishers(name) VALUES ('Can Yayinlari');
INSERT INTO publishers(name) VALUES ('Is Bankasi');
INSERT INTO publishers(name) VALUES ('Yapi Kredi');
INSERT INTO publishers(name) VALUES ('Dogan Kitap');

---BOOKS---
INSERT INTO books(title,category_id,publisher_id) VALUES ('Buyuk Umutlar',1,1);
INSERT INTO books(title,category_id,publisher_id) VALUES ('Sefiller',1,2);
INSERT INTO books(title,category_id,publisher_id) VALUES ('Charlie and the Chocolate Factory',4,3);
INSERT INTO books(title,category_id,publisher_id) VALUES ('1984',2,1);
INSERT INTO books(title,category_id,publisher_id) VALUES ('Kucuk Prens',3,4);

---BOOKAUTHORS---
INSERT INTO book_authors(book_id,author_id) VALUES (1,1);
INSERT INTO book_authors(book_id,author_id) VALUES (2,2);
INSERT INTO book_authors(book_id,author_id) VALUES (3,3);
INSERT INTO book_authors(book_id,author_id) VALUES (4,4);
INSERT INTO book_authors(book_id,author_id) VALUES (5,5);


---LOANS---
INSERT INTO loans(student_id,book_id) VALUES (1,1);
INSERT INTO loans(student_id,book_id) VALUES (2,2);
INSERT INTO loans(student_id,book_id) VALUES (3,3);
INSERT INTO loans(student_id,book_id) VALUES (4,4);
INSERT INTO loans(student_id,book_id) VALUES (5,5);


---FINES---
INSERT INTO fines(student_id,amount,reason) VALUES (1,10,'Late');
INSERT INTO fines(student_id,amount,reason) VALUES (2,5,'Damage');
INSERT INTO fines(student_id,amount,reason) VALUES (3,7,'Late');
INSERT INTO fines(student_id,amount,reason) VALUES (4,3,'Lost');
INSERT INTO fines(student_id,amount,reason) VALUES (5,12,'Late');


-- UPDATE --
UPDATE students SET surname = 'Updated' WHERE id = 1;
-- DELETE --
DELETE FROM loans WHERE student_id = 5;
DELETE FROM students WHERE id = 5;
-- SELECT --
SELECT * FROM students;
-- ORDER --
SELECT * FROM students ORDER BY name ASC;
-- LIKE --
SELECT * FROM students WHERE name LIKE 'S%';

---
UPDATE staff SET position = 'Senior Librarian' WHERE id = 1;
DELETE FROM staff WHERE id = 5;
SELECT * FROM staff;
SELECT * FROM staff ORDER BY name DESC;
SELECT * FROM staff WHERE name LIKE 'A%';

---
UPDATE categories SET name = 'Updated Category' WHERE id = 1;
DELETE FROM categories WHERE id = 5;
SELECT * FROM categories;
SELECT * FROM categories ORDER BY name ASC;
SELECT * FROM categories WHERE name LIKE '%a';

---
UPDATE authors SET name = 'Updated Author' WHERE id = 1;
DELETE FROM authors WHERE id = 5;
SELECT * FROM authors;
SELECT * FROM authors ORDER BY name DESC;
SELECT * FROM authors WHERE name LIKE 'C%';

---
UPDATE publishers SET name = 'Updated Publisher' WHERE id = 1;
DELETE FROM publishers WHERE id = 5;
SELECT * FROM publishers;
SELECT * FROM publishers ORDER BY name ASC;
SELECT * FROM publishers WHERE name LIKE '%i';

---
UPDATE books SET available = FALSE WHERE id = 1;
DELETE FROM books WHERE id = 5;
SELECT * FROM books;
SELECT * FROM books ORDER BY title ASC;
SELECT * FROM books WHERE title LIKE '%a%';

---
UPDATE book_authors SET author_id = 2 WHERE id = 1;
DELETE FROM book_authors WHERE id = 5;
SELECT * FROM book_authors;
SELECT * FROM book_authors ORDER BY book_id ASC;
SELECT * FROM book_authors WHERE author_id = 2;

---
UPDATE loans SET return_date = CURRENT_DATE WHERE id = 1;
DELETE FROM loans WHERE id = 5;
SELECT * FROM loans;
SELECT * FROM loans ORDER BY loan_date DESC;
SELECT * FROM loans WHERE student_id = 1;

---
UPDATE fines SET amount = 15 WHERE id = 1;
DELETE FROM fines WHERE id = 5;
SELECT * FROM fines;
SELECT * FROM fines ORDER BY amount ASC;
SELECT * FROM fines WHERE amount > 5;

-----------------------------------
SELECT s.name, s.surname, b.title
FROM loans l
JOIN students s ON l.student_id = s.id
JOIN books b ON l.book_id = b.id;

-----------------------------------
SELECT s.name, f.amount, f.reason
FROM fines f
JOIN students s ON f.student_id = s.id;
