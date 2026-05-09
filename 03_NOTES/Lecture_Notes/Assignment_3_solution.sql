/* ASSIGNMENT 3 SOLUTIONS */

-- CREATING DATABASE
CREATE DATABASE quickmart
USE quickmart

-- CREATING EMPLOYEES TABLE
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary INT,
    hire_date DATE
)

-- INSERTING VALUES INTO EMPLOYEES TABLE
INSERT INTO employees VALUES
(1, 'John Doe', 'Sales', 55000, '2021-03-15'),
(2, 'Jane Smith', 'HR', 60000, '2020-07-10'),
(3, 'Michael Lee', 'IT', 75000, '2019-01-20'),
(4, 'Sarah Johnson', 'Sales', 52000, '2022-05-12'),
(5, 'David Brown', 'Finance', 68000, '2018-11-03'),
(6, 'Emily Davis', 'IT', 72000, '2021-09-25'),
(7, 'Chris Wilson', 'Sales', 50000, '2023-02-14'),
(8, 'Olivia Taylor', 'HR', 61000, '2020-12-01'),
(9, 'Daniel White', 'Finance', 70000, '2019-06-18'),
(10, 'Sophia Green', 'IT', 80000, '2017-08-30')

-- CREATING PRODUCTS TABLE
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock_quantity INT
)

-- INSERTING VALUES INTO THE PRODUCTS TABLE
INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 900.00, 10),
(2, 'Phone', 'Electronics', 600.00, 20),
(3, 'Headphones', 'Electronics', 50.00, 30),
(4, 'Shoes', 'Fashion', 80.00, 25),
(5, 'T-shirt', 'Fashion', 25.00, 50),
(6, 'Watch', 'Accessories', 150.00, 15),
(7, 'Bag', 'Fashion', 70.00, 20),
(8, 'Keyboard', 'Electronics', 45.00, 40),
(9, 'Mouse', 'Electronics', 30.00, 35),
(10, 'Chair', 'Furniture', 120.00, 10),
(11, 'Table', 'Furniture', 200.00, 5),
(12, 'Notebook', 'Stationery', 5.00, 100),
(13, 'Pen', 'Stationery', 2.00, 200),
(14, 'Jacket', 'Fashion', 120.00, 15),
(15, 'Speaker', 'Electronics', 85.00, 18)

-- CREATING CUSTOMERS TABLE
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    age INT
)

-- INSERTING VALUES INTO CUSTOMERS TABLE
INSERT INTO customers VALUES
(1, 'Alice Brown', 'Lagos', 25),
(2, 'Bob Smith', 'Abuja', 30),
(3, 'Charlie Johnson', 'Kano', 22),
(4, 'Diana Prince', 'Lagos', 28),
(5, 'Ethan Hunt', 'Ibadan', 35),
(6, 'Fiona Glen', 'Abuja', 27),
(7, 'George King', 'Kano', 40),
(8, 'Hannah Scott', 'Lagos', 23),
(9, 'Ian Clark', 'Ibadan', 31),
(10, 'Jane Adams', 'Abuja', 29),
(11, 'Kevin Hart', 'Kano', 26),
(12, 'Laura Hill', 'Lagos', 24)

-- CREATING SALES TABLE
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    customer_id INT,
    employee_id INT,
    quantity INT,
    sale_date DATE
)

-- INSERTING VALUES INTO SALES TABLE
INSERT INTO sales VALUES
(1, 1, 1, 1, 2, '2023-01-10'),
(2, 2, 2, 3, 1, '2023-02-12'),
(3, 3, 3, 4, 5, '2023-03-05'),
(4, 4, 4, 1, 2, '2023-04-18'),
(5, 5, 5, 7, 3, '2023-05-20'),
(6, 6, 6, 2, 1, '2023-06-25'),
(7, 7, 7, 1, 4, '2023-07-11'),
(8, 8, 8, 3, 6, '2023-08-14'),
(9, 9, 9, 4, 2, '2023-09-01'),
(10, 10, 10, 5, 1, '2023-10-22'),
(11, 11, 11, 6, 2, '2023-11-30'),
(12, 12, 12, 7, 10, '2023-12-05'),
(13, 13, 1, 2, 20, '2023-01-15'),
(14, 14, 2, 3, 1, '2023-02-20'),
(15, 15, 3, 4, 2, '2023-03-25'),
(16, 1, 4, 1, 1, '2023-04-10'),
(17, 2, 5, 3, 3, '2023-05-15'),
(18, 3, 6, 4, 4, '2023-06-18'),
(19, 4, 7, 7, 2, '2023-07-22'),
(20, 5, 8, 1, 5, '2023-08-30')

-- Displaying all records in employees table
SELECT * FROM employees

-- Displaying all records in products table
SELECT * FROM products

-- Displaying all records in customers table
SELECT * FROM customers

-- Displaying all records in sales table
SELECT * FROM sales

-- Displaying Product name and price columns
SELECT product_name, price
FROM products

-- Displaying Unique product categories
SELECT DISTINCT category
FROM products

/* Filtering */

--Products with price > 50
SELECT * FROM products
WHERE price > 50

--Employees in Sales department
SELECT * FROM employees
WHERE department = 'Sales'

-- Sales within date range
SELECT * FROM sales
WHERE sale_date BETWEEN '2023-01-01' AND '2023-12-31'

/* Sorting */

-- Products by price (descending)
SELECT * FROM products
ORDER BY price DESC

-- Customers by age (ascending)
SELECT * FROM customers
ORDER BY age ASC

/* Aggregations */

-- Total number of sales
SELECT COUNT(*) AS total_sales FROM sales

-- Average product price
SELECT AVG(price) AS average_price FROM products

/* Group By Analysis */

-- Number of sales per employee
SELECT employee_id, COUNT(*) AS total_sales
FROM sales
GROUP BY employee_id

-- Average salary per department
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department

-- Total quantity sold per category
SELECT p.category, SUM(s.quantity) AS total_quantity
FROM sales s
INNER JOIN products p ON s.product_id = p.product_id
GROUP BY p.category