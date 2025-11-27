CREATE DATABASE emp_db;

USE emp_db;

CREATE TABLE emp (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    surname VARCHAR(50)
);

INSERT INTO emp (id, name, surname) VALUES (1, 'Purvi', 'Solanki');
INSERT INTO emp (id, name, surname) VALUES (2, 'Tanishka', 'Singh');
INSERT INTO emp (id, name, surname) VALUES (3, 'Nimish', 'Somani');
INSERT INTO emp (id, name, surname) VALUES (4, 'Aditya', 'Solunke');

CREATE DATABASE add_db;
USE add_db;

CREATE TABLE address (
    email VARCHAR(100) PRIMARY KEY,
    city VARCHAR(50),
    state VARCHAR(50)
);

-- ALTER TABLE
ALTER TABLE address
ADD COLUMN id INT;

INSERT INTO address (id, email, city, state) 
VALUES 
(1, 'purvi@gmail.com', 'pune', 'maharashra'),
(3, 'nimish@gmail.com', 'chennai', 'tamil nadu'),
(4, 'aditya@gmail.com', 'banglore', 'karnataka');

-- LEFT JOIN
SELECT e.id, e.name, e.surname, a.email, a.city, a.state
FROM emp_db.emp e
INNER JOIN add_db.address a 
ON e.id = a.id;

SELECT e.id, e.name, e.surname, a.email, a.city, a.state
FROM emp_db.emp e
LEFT JOIN add_db.address a 
ON e.id = a.id;

-- RIGHT JOIN
SELECT e.id, e.name, e.surname, a.email, a.city, a.state
FROM emp_db.emp e
RIGHT JOIN add_db.address a 
ON e.id = a.id;

-- UNION JOIN
SELECT e.id, e.name, e.surname, a.email, a.city, a.state
FROM emp_db.emp e
LEFT JOIN add_db.address a ON e.id = a.id
UNION
SELECT e.id, e.name, e.surname, a.email, a.city, a.state
FROM emp_db.emp e
RIGHT JOIN add_db.address a ON e.id = a.id;

-- CROSS JOIN
SELECT e.id, e.name, e.surname, a.email, a.city, a.state
FROM emp_db.emp e
CROSS JOIN add_db.address a;

UPDATE emp_db.emp
SET surname = 'Sharma'
WHERE id = 2;

SELECT * FROM emp_db.emp;


