CREATE DATABASE minimart;
USE minimart;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type VARCHAR(10) CHECK(customer_type IN ('Normal', 'VIP'))
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status VARCHAR(10) CHECK(status IN ('completed', 'cancelled')),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT CHECK (quantity >= 0),
    total_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901111111', 'Ha Noi', 'VIP'),
('Tran Thi B', '0902222222', 'Hai Phong', 'Normal'),
('Le Van C', '0903333333', 'Da Nang', 'Normal'),
('Pham Thi D', '0904444444', 'HCM', 'VIP'),
('Hoang Van E', '0905555555', 'Hai Phong', 'Normal'),
('Do Thi F', '0906666666', 'Hue', 'Normal'),
('Bui Van G', '0907777777', 'Can Tho', 'Normal');


INSERT INTO products (product_name, category, price, stock) VALUES
('Milk', 'Food', 20000, 50),
('Bread', 'Food', 15000, 40),
('Apple', 'Food', 30000, 30),
('Shampoo', 'Personal Care', 80000, 20),
('Soap', 'Personal Care', 10000, 0),
('Toothpaste', 'Personal Care', 25000, 25),
('Notebook', 'Stationery', 12000, 60),
('Pen', 'Stationery', 5000, 100),
('Pencil', 'Stationery', 3000, 80),
('Eraser', 'Stationery', 2000, 70);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'cancelled'),
(4, '2026-04-04', 'completed'),
(5, '2026-04-05', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 40000),
(1, 2, 1, 15000),
(2, 3, 2, 60000),
(2, 4, 1, 80000),
(3, 5, 1, 10000),
(3, 6, 2, 50000),
(4, 7, 3, 36000),
(4, 8, 5, 25000),
(5, 1, 1, 20000),
(5, 9, 2, 6000),
(5, 10, 3, 6000),
(5, 2, 2, 30000);

SELECT product_id, product_name
FROM products
WHERE category = 'Soft Drinks';

SELECT customer_id, full_name, phone
FROM customers
WHERE full_name LIKE 'Nguyen%' OR address = 'Ha Noi';

SELECT o.order_id, o.order_date, o.status, c.full_name
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;

SELECT c.full_name, o.order_date, p.product_name, COUNT(od.product_id) AS quantity, p.price
FROM order_details od
JOIN orders o ON o.order_id = od.order_id
JOIN products p ON p.product_id = od.product_id
JOIN customers c ON c.customer_id = o.customer_id
GROUP BY od.product_id, c.customer_id, o.order_date;

SELECT full_name, phone  
FROM customers c
WHERE NOT EXISTS (
	SELECT customer_id 
    FROM orders o
    WHERE c.customer_id = o.customer_id
);