-- Assignment 3: QuickMart Database

-- 1. Create Tables

-- Employees Table
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    department TEXT NOT NULL,
    salary REAL NOT NULL,
    hire_date TEXT NOT NULL
);

-- Products Table
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    price REAL NOT NULL,
    stock_quantity INTEGER NOT NULL
);

-- Customers Table
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT NOT NULL,
    age INTEGER NOT NULL
);

-- Sales Table
CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY,
    product_id INTEGER NOT NULL,
    customer_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    sale_date TEXT NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- 2. Populate with Sample Data

-- Insert data into Employees table (at least 10 rows)
INSERT INTO employees (employee_id, employee_name, department, salary, hire_date) VALUES
(1, 'Alice Smith', 'Sales', 60000.00, '2020-01-15'),
(2, 'Bob Johnson', 'Marketing', 55000.00, '2019-03-20'),
(3, 'Charlie Brown', 'Sales', 62000.00, '2021-06-01'),
(4, 'Diana Prince', 'HR', 58000.00, '2018-11-11'),
(5, 'Eve Adams', 'Sales', 61000.00, '2022-02-28'),
(6, 'Frank White', 'IT', 70000.00, '2017-07-04'),
(7, 'Grace Lee', 'Sales', 59000.00, '2023-09-10'),
(8, 'Henry King', 'Marketing', 56000.00, '2020-05-22'),
(9, 'Ivy Green', 'Sales', 63000.00, '2019-12-01'),
(10, 'Jack Black', 'HR', 57000.00, '2021-04-18'),
(11, 'Karen Hall', 'IT', 72000.00, '2016-08-01'),
(12, 'Liam Scott', 'Sales', 60500.00, '2022-11-15');

-- Insert data into Products table (at least 15 rows)
INSERT INTO products (product_id, product_name, category, price, stock_quantity) VALUES
(101, 'Laptop Pro', 'Electronics', 1200.00, 50),
(102, 'Wireless Mouse', 'Electronics', 25.00, 200),
(103, 'Mechanical Keyboard', 'Electronics', 75.00, 100),
(104, 'Desk Chair Ergonomic', 'Furniture', 150.00, 30),
(105, 'Coffee Maker', 'Home Appliances', 80.00, 70),
(106, 'Blender High-Speed', 'Home Appliances', 120.00, 40),
(107, 'Smartphone X', 'Electronics', 999.00, 60),
(108, 'Smartwatch Fit', 'Wearables', 199.00, 90),
(109, 'Running Shoes', 'Apparel', 85.00, 150),
(110, 'Yoga Mat', 'Sports', 30.00, 120),
(111, 'Protein Powder', 'Supplements', 45.00, 80),
(112, 'Headphones Noise Cancelling', 'Electronics', 250.00, 60),
(113, 'External Hard Drive 1TB', 'Electronics', 70.00, 110),
(114, 'Gaming Monitor 27inch', 'Electronics', 350.00, 45),
(115, 'Desk Lamp LED', 'Home Goods', 35.00, 95),
(116, 'Cookware Set 10-piece', 'Home Appliances', 200.00, 25),
(117, 'Bluetooth Speaker', 'Electronics', 60.00, 130);

-- Insert data into Customers table (at least 12 rows)
INSERT INTO customers (customer_id, customer_name, city, age) VALUES
(1001, 'John Doe', 'New York', 30),
(1002, 'Jane Doe', 'Los Angeles', 25),
(1003, 'Peter Jones', 'Chicago', 45),
(1004, 'Mary Brown', 'Houston', 38),
(1005, 'Robert Davis', 'Phoenix', 50),
(1006, 'Linda Miller', 'Philadelphia', 22),
(1007, 'William Wilson', 'San Antonio', 60),
(1008, 'Elizabeth Moore', 'San Diego', 33),
(1009, 'Richard Taylor', 'Dallas', 29),
(1010, 'Susan Anderson', 'San Jose', 41),
(1011, 'Thomas Jackson', 'Austin', 55),
(1012, 'Jessica White', 'Jacksonville', 27),
(1013, 'Charles Harris', 'Fort Worth', 48);

-- Insert data into Sales table (at least 20 rows)
INSERT INTO sales (sale_id, product_id, customer_id, employee_id, quantity, sale_date) VALUES
(1, 101, 1001, 1, 1, '2023-01-05'),
(2, 102, 1002, 3, 2, '2023-01-05'),
(3, 104, 1003, 5, 1, '2023-01-06'),
(4, 105, 1001, 1, 1, '2023-01-07'),
(5, 101, 1004, 7, 1, '2023-01-08'),
(6, 103, 1005, 3, 1, '2023-01-08'),
(7, 106, 1002, 5, 1, '2023-01-09'),
(8, 107, 1006, 1, 1, '2023-01-10'),
(9, 108, 1007, 7, 2, '2023-01-10'),
(10, 109, 1008, 3, 1, '2023-01-11'),
(11, 110, 1009, 5, 3, '2023-01-11'),
(12, 101, 1010, 1, 1, '2023-01-12'),
(13, 111, 1011, 7, 1, '2023-01-12'),
(14, 112, 1012, 3, 1, '2023-01-13'),
(15, 113, 1001, 5, 2, '2023-01-14'),
(16, 114, 1003, 1, 1, '2023-01-15'),
(17, 102, 1004, 7, 1, '2023-01-16'),
(18, 105, 1005, 3, 1, '2023-01-17'),
(19, 115, 1006, 5, 2, '2023-01-18'),
(20, 107, 1007, 1, 1, '2023-01-19'),
(21, 101, 1008, 7, 1, '2023-01-20'),
(22, 103, 1009, 3, 1, '2023-01-21'),
(23, 116, 1010, 5, 1, '2023-01-22'),
(24, 117, 1011, 1, 2, '2023-01-23');

-- 3. SQL Queries for Analysis

-- Display all records from each table
SELECT * FROM employees;
SELECT * FROM products;
SELECT * FROM customers;
SELECT * FROM sales;

-- Retrieve specific columns (product name, price) and unique product categories
SELECT product_name, price FROM products;
SELECT DISTINCT category FROM products;

-- Filter data:
-- Products with price > 50
SELECT * FROM products WHERE price > 50;
-- Employees in 'Sales' department
SELECT * FROM employees WHERE department = 'Sales';
-- Sales within a specified date range (e.g., '2023-01-10' to '2023-01-20')
SELECT * FROM sales WHERE sale_date BETWEEN '2023-01-10' AND '2023-01-20';

-- Sort data:
-- Products by price (descending)
SELECT * FROM products ORDER BY price DESC;
-- Customers by age (ascending)
SELECT * FROM customers ORDER BY age ASC;

-- Aggregations:
-- Total number of sales
SELECT COUNT(sale_id) AS total_sales FROM sales;
-- Average product price
SELECT AVG(price) AS average_product_price FROM products;

-- Using GROUP BY:
-- Count sales handled by each employee
SELECT e.employee_name, COUNT(s.sale_id) AS sales_handled
FROM employees e
JOIN sales s ON e.employee_id = s.employee_id
GROUP BY e.employee_name;

-- Average salary per department
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department;

-- Total quantity of products sold per category
SELECT p.category, SUM(s.quantity) AS total_quantity_sold
FROM products p
JOIN sales s ON p.product_id = s.product_id
GROUP BY p.category;
