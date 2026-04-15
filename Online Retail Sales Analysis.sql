CREATE DATABASE online_retail;
USE online_retail;

-- Customers table
CREATE TABLE Customers (
	customer_id INT PRIMARY KEY AUTO_INCREMENT,
	name VARCHAR(100) NOT NULL,
	city VARCHAR(100)
);

-- Products table
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10,2) NOT NULL
);

-- Orders table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Order_Items table
CREATE TABLE Order_Items (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- sample data insertion

INSERT INTO Customers (name, city) VALUES
('Arun', 'Chennai'),
('Priya', 'Bangalore'),
('Rahul', 'Hyderabad'),
('Sneha', 'Mumbai'),
('Kiran', 'Delhi');


INSERT INTO Products (name, category, price) VALUES
('Laptop', 'Electronics', 55000.00),
('Mobile Phone', 'Electronics', 25000.00),
('Headphones', 'Accessories', 2000.00),
('Office Chair', 'Furniture', 7000.00),
('Desk Lamp', 'Furniture', 1500.00),
('Keyboard', 'Accessories', 1200.00);

INSERT INTO Orders (customer_id, order_date) VALUES
(1, '2026-01-10'),
(2, '2026-01-15'),
(1, '2026-02-05'),
(3, '2026-02-20'),
(4, '2026-03-01');

INSERT INTO Order_Items (order_id, product_id, quantity) VALUES
(1, 1, 1),  -- Laptop
(1, 3, 2),  -- Headphones
(2, 2, 1),  -- Mobile Phone
(2, 6, 1),  -- Keyboard
(3, 2, 1),  -- Mobile Phone
(3, 3, 1),  -- Headphones
(4, 4, 1),  -- Office Chair
(4, 5, 2),  -- Desk Lamp
(5, 1, 1),  -- Laptop
(5, 6, 2);  -- Keyboard

-- Top-Selling Products

SELECT 
    p.product_id,
    p.name AS product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.name
ORDER BY total_quantity_sold DESC;

-- Most Valuable Customers

SELECT 
    c.customer_id,
    c.name AS customer_name,
    SUM(p.price * oi.quantity) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC;

-- Monthly Revenue Calculation

SELECT 
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(p.price * oi.quantity) AS monthly_revenue
FROM Orders o
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month;

-- Category-Wise Sales

SELECT 
    p.category,
    SUM(p.price * oi.quantity) AS category_revenue
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

-- Detect Inactive Customers

SELECT 
    c.customer_id,
    c.name,
    c.city
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
