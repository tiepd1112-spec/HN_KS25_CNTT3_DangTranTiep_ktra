CREATE DATABASE cntt3_prj;
USE cntt3_prj;

CREATE TABLE Category(
category_id INT PRIMARY KEY auto_increment,
category_name VARCHAR(100) NOT NULL,
description VARCHAR(255)
);

CREATE TABLE Book(
book_id INT PRIMARY KEY auto_increment,
title VARCHAR(150) NOT NULL,
status INT DEFAULT 1,
publish_date DATE,
price DECIMAL(10,2),
category_id INT NOT NULL,
FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE BookOrder(
order_id INT PRIMARY KEY auto_increment,
customer_name VARCHAR(100) NOT NULL,
book_id INT NOT NULL,
FOREIGN KEY(book_id) REFERENCES Book(book_id) ON DELETE CASCADE,
order_date DATE DEFAULT(CURRENT_DATE()),
delivery_date DATE
);

ALTER TABLE Book
ADD author_name VARCHAR(100) NOT NULL;

ALTER TABLE BookOrder
MODIFY customer_name VARCHAR(200);

INSERT INTO Category(category_name , description)
VALUE ( 'IT & Tech' , 'Sách lập trình'),
	('Business','Sách kinh doanh'),
    ('Novel','Tiểu thuyết');
    
INSERT INTO Book(title , status, publish_date,price,author_name)
VALUE('CleanCode', 1 , '2020-05-10', 500000 , 'RobertC.Martin'),
	('Đắc Nhân Tâm', 0 , '2018-08-2015',150000,'DaleCarnegie'),
    ('JavaScript Nâng cao',1 ,'2023-01-15',350000,'KyleSimpson'),
    ('Nhà Giả Kim', 0 ,'2015-11-25',120000 ,'PauloCoelho');
INSERT INTO BookOrder(customer_name , book_id ,order_date ,delivery_date)
VALUE ( 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
( 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
( 'Le Hoang Yen', 4, '2025-03-12', NULL);
-- Tăng price 
UPDATE Book
SET price = price + 50000
WHERE category_id = 1;
-- Cập nhật tgian giao hàng
UPDATE BookOrder
SET delivery_date = '2025-12-31'
WHERE delivery_date IS NULL;
-- Xóa đơn hàng giao
DELETE FROM BookOrder
WHERE order_date < '2025-02-01';

-- Case and as
SELECT 
    title,
    author_name,
    CASE 
        WHEN status = 1 THEN 'Còn hàng'
        ELSE 'Hết hàng'
    END as status_name
FROM Book;
-- Hàm hệ thống vt hoa vs cập nhật thời gian hiện tại
SELECT 
    UPPER(title) as title_upper,
    YEAR(current_date()) - YEAR(publish_date) as years_old
FROM Book;
-- INNER JOIN
SELECT 
    b.title,
    b.price,
    c.category_name
FROM Book b
INNER JOIN Category c 
ON b.category_id = c.category_id;

SELECT * 
FROM Book
ORDER BY price DESC
LIMIT 2;

SELECT 
    category_id,
    COUNT(*) as total_books
FROM Book
GROUP BY category_id
HAVING COUNT(*) >= 2;

SELECT *
FROM Book
WHERE price > (SELECT AVG(price) FROM Book);

SELECT *
FROM Book
WHERE






