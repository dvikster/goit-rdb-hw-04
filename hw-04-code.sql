-- 1a. Створення схеми “LibraryManagement”
CREATE SCHEMA IF NOT EXISTS `LibraryManagement`;
USE `LibraryManagement`;

-- 1b. Таблиця "authors":
CREATE TABLE IF NOT EXISTS `authors`(
author_id INT AUTO_INCREMENT PRIMARY KEY,
author_name VARCHAR(50) NOT NULL
);

-- 1c. Таблиця "genres":
CREATE TABLE IF NOT EXISTS `genres`(
genre_id INT AUTO_INCREMENT PRIMARY KEY,
genre_name VARCHAR(50) NOT NULL
);

-- 1d. Таблиця "books":
CREATE TABLE IF NOT EXISTS `books`(
book_id INT AUTO_INCREMENT PRIMARY KEY,
title VARCHAR(50) NOT NULL,
publication_year YEAR,
author_id INT NOT NULL,
genre_id INT NOT NULL,
FOREIGN KEY (author_id) REFERENCES authors(author_id),
FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

-- 1e. Таблиця "users":
CREATE TABLE IF NOT EXISTS `users`(
user_id INT AUTO_INCREMENT PRIMARY KEY,
username VARCHAR(50) NOT NULL,
email VARCHAR(50) NOT NULL
);

-- 1f. Таблиця "borrowed_books":
CREATE TABLE IF NOT EXISTS `borrowed_books`(
borrow_id INT AUTO_INCREMENT PRIMARY KEY,
book_id INT NOT NULL,
user_id INT NOT NULL,
borrow_date DATE,
return_date DATE,
FOREIGN KEY (book_id) REFERENCES books(book_id),
FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 2. Заповніть таблиці простими видуманими тестовими даними. Достатньо одного-двох рядків у кожну таблицю.
-- Таблиця authors
INSERT INTO authors (author_name) VALUES ('Сергій Плохій'), ('Тімоті Снайдер');

-- Таблиця genres 
INSERT INTO genres (genre_name) VALUES ('Історія'), ('Історіографія');

-- Таблиця books
INSERT INTO books (title, publication_year, author_id, genre_id) VALUES 
('Брама Європи: Історія України', 2015, 1, 1),
('Криваві землі: Європа між Гітлером і Сталіним', 2010, 2, 2);

-- Таблиця users
INSERT INTO users (username, email) VALUES
('oksana_k', 'oksana@example.com'),
('andriy_p', 'andriy@example.com');

-- Таблиця borrowed_books
INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES
(1, 1, '2025-09-10', '2025-10-10'),  
(2, 2, '2025-09-12', '2025-10-12');


-- 3.  Напишіть запит за допомогою операторів FROM та INNER JOIN, що об’єднує всі таблиці даних, які ми завантажили з файлів: 
-- order_details, orders, customers, products, categories, employees, shippers, suppliers. 
USE hw3;
SELECT *
FROM order_details AS order_details_tbl
INNER JOIN orders     AS orders_tbl     ON order_details_tbl.order_id   = orders_tbl.id
INNER JOIN products   AS products_tbl   ON order_details_tbl.product_id = products_tbl.id
INNER JOIN customers  AS customers_tbl  ON orders_tbl.customer_id       = customers_tbl.id
INNER JOIN categories AS categories_tbl ON products_tbl.category_id     = categories_tbl.id
INNER JOIN suppliers  AS suppliers_tbl  ON products_tbl.supplier_id     = suppliers_tbl.id
INNER JOIN shippers   AS shippers_tbl   ON orders_tbl.shipper_id        = shippers_tbl.id
INNER JOIN employees  AS employees_tbl  ON orders_tbl.employee_id       = employees_tbl.employee_id;

-- 4.1. Визначте, скільки рядків ви отримали (за допомогою оператора COUNT).
SELECT COUNT(*) AS total_rows
FROM order_details AS order_details_tbl
INNER JOIN orders     AS orders_tbl     ON order_details_tbl.order_id = orders_tbl.id
INNER JOIN products   AS products_tbl   ON order_details_tbl.product_id = products_tbl.id
INNER JOIN customers  AS customers_tbl  ON orders_tbl.customer_id = customers_tbl.id
INNER JOIN categories AS categories_tbl ON products_tbl.category_id = categories_tbl.id
INNER JOIN suppliers  AS suppliers_tbl  ON products_tbl.supplier_id = suppliers_tbl.id
INNER JOIN shippers   AS shippers_tbl   ON orders_tbl.shipper_id = shippers_tbl.id
INNER JOIN employees  AS employees_tbl  ON orders_tbl.employee_id = employees_tbl.employee_id;


-- 4.2 Змініть декілька операторів INNER на LEFT чи RIGHT. Визначте, що відбувається з кількістю рядків.
SELECT COUNT(*) AS total_rows
FROM order_details AS order_details_tbl
LEFT JOIN orders     AS orders_tbl     ON order_details_tbl.order_id = orders_tbl.id
LEFT JOIN products   AS products_tbl   ON order_details_tbl.product_id = products_tbl.id
RIGHT JOIN customers AS customers_tbl  ON orders_tbl.customer_id = customers_tbl.id;

-- 4.3 На основі запита з пункта 3 виконайте наступне: оберіть тільки ті рядки, де employee_id > 3 та ≤ 10.
SELECT *
FROM order_details AS order_details_tbl
INNER JOIN orders     AS orders_tbl     ON order_details_tbl.order_id = orders_tbl.id
INNER JOIN products   AS products_tbl   ON order_details_tbl.product_id = products_tbl.id
INNER JOIN customers  AS customers_tbl  ON orders_tbl.customer_id = customers_tbl.id
INNER JOIN categories AS categories_tbl ON products_tbl.category_id = categories_tbl.id
INNER JOIN suppliers  AS suppliers_tbl  ON products_tbl.supplier_id = suppliers_tbl.id
INNER JOIN shippers   AS shippers_tbl   ON orders_tbl.shipper_id = shippers_tbl.id
INNER JOIN employees  AS employees_tbl  ON orders_tbl.employee_id = employees_tbl.employee_id
WHERE orders_tbl.employee_id > 3 AND orders_tbl.employee_id <= 10;

-- 4.4 Згрупуйте за іменем категорії, порахуйте кількість рядків у групі, середню кількість товару 
-- (кількість товару знаходиться в order_details.quantity)
SELECT 
  categories_tbl.name AS category_name, 
  COUNT(*) AS rows_in_group,
  AVG(order_details_tbl.quantity) AS avg_quantity
FROM order_details AS order_details_tbl
INNER JOIN orders     AS orders_tbl     ON order_details_tbl.order_id   = orders_tbl.id
INNER JOIN products   AS products_tbl   ON order_details_tbl.product_id = products_tbl.id
INNER JOIN customers  AS customers_tbl  ON orders_tbl.customer_id       = customers_tbl.id
INNER JOIN categories AS categories_tbl ON products_tbl.category_id     = categories_tbl.id
INNER JOIN suppliers  AS suppliers_tbl  ON products_tbl.supplier_id     = suppliers_tbl.id
INNER JOIN shippers   AS shippers_tbl   ON orders_tbl.shipper_id        = shippers_tbl.id
INNER JOIN employees  AS employees_tbl  ON orders_tbl.employee_id       = employees_tbl.employee_id
WHERE employees_tbl.employee_id > 3 AND employees_tbl.employee_id <= 10
GROUP BY categories_tbl.name
ORDER BY rows_in_group DESC;

-- 4.5 Відфільтруйте рядки, де середня кількість товару більша за 21.
SELECT categories_tbl.name AS category_name,
COUNT(*) AS rows_in_group,
AVG(order_details_tbl.quantity) AS avg_quantity
FROM order_details AS order_details_tbl
INNER JOIN orders     AS orders_tbl     ON order_details_tbl.order_id   = orders_tbl.id
INNER JOIN products   AS products_tbl   ON order_details_tbl.product_id = products_tbl.id
INNER JOIN customers  AS customers_tbl  ON orders_tbl.customer_id       = customers_tbl.id
INNER JOIN categories AS categories_tbl ON products_tbl.category_id     = categories_tbl.id
INNER JOIN suppliers  AS suppliers_tbl  ON products_tbl.supplier_id     = suppliers_tbl.id
INNER JOIN shippers   AS shippers_tbl   ON orders_tbl.shipper_id        = shippers_tbl.id
INNER JOIN employees  AS employees_tbl  ON orders_tbl.employee_id       = employees_tbl.employee_id
WHERE employees_tbl.employee_id > 3 AND employees_tbl.employee_id <= 10
GROUP BY categories_tbl.name
HAVING AVG(order_details_tbl.quantity) > 21;

-- 4.6 Відсортуйте рядки за спаданням кількості рядків.
SELECT categories_tbl.name AS category_name,
COUNT(*) AS rows_in_group,
AVG(order_details_tbl.quantity) AS avg_quantity
FROM order_details AS order_details_tbl
INNER JOIN orders     AS orders_tbl     ON order_details_tbl.order_id   = orders_tbl.id
INNER JOIN products   AS products_tbl   ON order_details_tbl.product_id = products_tbl.id
INNER JOIN customers  AS customers_tbl  ON orders_tbl.customer_id       = customers_tbl.id
INNER JOIN categories AS categories_tbl ON products_tbl.category_id     = categories_tbl.id
INNER JOIN suppliers  AS suppliers_tbl  ON products_tbl.supplier_id     = suppliers_tbl.id
INNER JOIN shippers   AS shippers_tbl   ON orders_tbl.shipper_id        = shippers_tbl.id
INNER JOIN employees  AS employees_tbl  ON orders_tbl.employee_id       = employees_tbl.employee_id
WHERE employees_tbl.employee_id > 3 AND employees_tbl.employee_id <= 10
GROUP BY categories_tbl.name
HAVING AVG(order_details_tbl.quantity) > 21
ORDER BY rows_in_group DESC;

-- 4.7. Виведіть на екран (оберіть) чотири рядки з пропущеним першим рядком.
SELECT categories_tbl.name AS category_name,
COUNT(*) AS rows_in_group,
AVG(order_details_tbl.quantity) AS avg_quantity
FROM order_details AS order_details_tbl
INNER JOIN orders     AS orders_tbl     ON order_details_tbl.order_id   = orders_tbl.id
INNER JOIN products   AS products_tbl   ON order_details_tbl.product_id = products_tbl.id
INNER JOIN customers  AS customers_tbl  ON orders_tbl.customer_id       = customers_tbl.id
INNER JOIN categories AS categories_tbl ON products_tbl.category_id     = categories_tbl.id
INNER JOIN suppliers  AS suppliers_tbl  ON products_tbl.supplier_id     = suppliers_tbl.id
INNER JOIN shippers   AS shippers_tbl   ON orders_tbl.shipper_id        = shippers_tbl.id
INNER JOIN employees  AS employees_tbl  ON orders_tbl.employee_id       = employees_tbl.employee_id
WHERE employees_tbl.employee_id > 3 AND employees_tbl.employee_id <= 10
GROUP BY categories_tbl.name
HAVING AVG(order_details_tbl.quantity) > 21
ORDER BY rows_in_group DESC
LIMIT 1, 4;
