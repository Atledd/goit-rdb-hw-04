CREATE DATABASE LibraryManagement;

USE LibraryManagement;

CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(100)
);

CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(100)
);

CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    publication_year YEAR,
    author_id INT,
    genre_id INT,
    FOREIGN KEY (author_id) REFERENCES authors(author_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE borrowed_books (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    user_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO authors (author_name)
VALUES ('George Orwell'), ('J.K. Rowling');

INSERT INTO genres (genre_name)
VALUES ('Dystopian'), ('Fantasy');

INSERT INTO books (title, publication_year, author_id, genre_id)
VALUES
('1984', 1949, 1, 1),
('Harry Potter', 1997, 2, 2);

INSERT INTO users (username, email)
VALUES
('alex', 'alex@email.com'),
('maria', 'maria@email.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date)
VALUES
(1, 1, '2024-01-10', '2024-01-20'),
(2, 2, '2024-02-01', '2024-02-15');

USE mydb;

SELECT *
FROM order_details
INNER JOIN orders 
    ON order_details.order_id = orders.id
INNER JOIN customers 
    ON orders.customer_id = customers.id
INNER JOIN products 
    ON order_details.product_id = products.id
INNER JOIN categories 
    ON products.category_id = categories.id
INNER JOIN employees 
    ON orders.employee_id = employees.employee_id
INNER JOIN shippers 
    ON orders.shipper_id = shippers.id
INNER JOIN suppliers 
    ON products.supplier_id = suppliers.id;

SELECT COUNT(*)
FROM order_details
INNER JOIN orders 
    ON order_details.order_id = orders.id
INNER JOIN customers 
    ON orders.customer_id = customers.id
INNER JOIN products 
    ON order_details.product_id = products.id
INNER JOIN categories 
    ON products.category_id = categories.id
INNER JOIN employees 
    ON orders.employee_id = employees.employee_id
INNER JOIN shippers 
    ON orders.shipper_id = shippers.id
INNER JOIN suppliers 
    ON products.supplier_id = suppliers.id;

SELECT *
FROM order_details
INNER JOIN orders 
    ON order_details.order_id = orders.id
INNER JOIN customers 
    ON orders.customer_id = customers.id
INNER JOIN products 
    ON order_details.product_id = products.id
INNER JOIN categories 
    ON products.category_id = categories.id
INNER JOIN employees 
    ON orders.employee_id = employees.employee_id
INNER JOIN shippers 
    ON orders.shipper_id = shippers.id
INNER JOIN suppliers 
    ON products.supplier_id = suppliers.id
WHERE employees.employee_id > 3 
AND employees.employee_id <= 10;

SELECT 
categories.name,
COUNT(*) AS row_count,
AVG(order_details.quantity) AS avg_quantity
FROM order_details
INNER JOIN orders 
    ON order_details.order_id = orders.id
INNER JOIN products 
    ON order_details.product_id = products.id
INNER JOIN categories 
    ON products.category_id = categories.id
INNER JOIN employees 
    ON orders.employee_id = employees.employee_id
WHERE employees.employee_id > 3 
AND employees.employee_id <= 10
GROUP BY categories.name;

SELECT 
categories.name,
COUNT(*) AS row_count,
AVG(order_details.quantity) AS avg_quantity
FROM order_details
INNER JOIN orders 
    ON order_details.order_id = orders.id
INNER JOIN products 
    ON order_details.product_id = products.id
INNER JOIN categories 
    ON products.category_id = categories.id
INNER JOIN employees 
    ON orders.employee_id = employees.employee_id
WHERE employees.employee_id > 3 
AND employees.employee_id <= 10
GROUP BY categories.name
HAVING avg_quantity > 21
ORDER BY row_count DESC
LIMIT 4 OFFSET 1;
