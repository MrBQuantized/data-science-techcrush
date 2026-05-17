-- 1. Create Database

CREATE DATABASE QuickMartDB

--1.1 Select the database to use
USE QuickMartDB;

-- 2. Create Tables

CREATE TABLE employees (
	employee_id INT PRIMARY KEY,		-- Primary key ensures that each employee_id is unique and not null.
	employee_name VARCHAR(100),
	department VARCHAR(50),
	salary DECIMAL(10,2),
	hire_date DATE 
)


CREATE TABLE products (
	product_id INT PRIMARY KEY,
	product_name VARCHAR(100),
	category VARCHAR(50), 
	price DECIMAL(10,2),
	stock_quantity INT 
)

CREATE TABLE customers (
	customer_id INT PRIMARY KEY,
	Customer_name VARCHAR(100), 
	city VARCHAR(50), 
	age INT 
)

CREATE TABLE sales ( 
	sale_id INT PRIMARY KEY,
	product_id INT, 
	customer_id INT, 
	employee_id INT,
	quantity INT, 
	sale_date DATE, 
	FOREIGN KEY (product_id) REFERENCES products(product_id),		-- This ensures that any product_id in the sales table must exist in the products table.
	FOREIGN KEY (customer_id) REFERENCES customers(customer_id),	-- This ensures that any customer_id in the sales table must exist in the customers table.
	FOREIGN KEY (employee_id) REFERENCES employees(employee_id)		-- The same as the following above.
)

-- 3.Insert Data

-- Employees Data
INSERT INTO employees VALUES
(1, 'Mary Joseph', 'Sales', 50000, '2022-01-15'),
(2, 'Paul Okafor', 'HR', 60000, '2021-03-20'),
(3, 'Ijeoma Nwosu', 'Sales', 55000, '2020-07-10'),
(4, 'Ngozi Onu', 'IT', 70000, '2019-11-25'),
(5, 'Fola wale', 'Finance', 65000, '2021-06-05'),
(6, 'Deborah Etim', 'Sales', 52000, '2022-09-12'),
(7, 'Ade Ibrahim', 'IT', 72000, '2018-04-18'),
(8, 'Peter Okwu', 'HR', 58000, '2020-08-30'),
(9, 'Jacinta Ibe', 'Finance', 67000, '2019-02-14'),
(10, 'Paschal Okara', 'Sales', 54000, '2023-01-10')

-- Products Data
INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 800, 50),
(2, 'Phone', 'Electronics', 600, 80),
(3, 'Headphones', 'Electronics', 120, 100),
(4, 'Chair', 'Furniture', 75, 40),
(5, 'Desk', 'Furniture', 150, 30),
(6, 'Pen', 'Stationery', 5, 200),
(7, 'Notebook', 'Stationery', 10, 150),
(8, 'Shoes', 'Fashion', 90, 60),
(9, 'Shirt', 'Fashion', 45, 100),
(10, 'Watch', 'Accessories', 200, 25),
(11, 'Bag', 'Accessories', 70, 35),
(12, 'Tablet', 'Electronics', 300, 45),
(13, 'Lamp', 'Furniture', 40, 50),
(14, 'Jacket', 'Fashion', 120, 40),
(15, 'Glasses', 'Accessories', 60, 30)

-- Customers Data
INSERT INTO customers VALUES
(1, 'Alice', 'Lagos', 25),
(2, 'Bob', 'Abuja', 30),
(3, 'Charlie', 'Port Harcourt', 28),
(4, 'David', 'Kano', 35),
(5, 'Eva', 'Ibadan', 22),
(6, 'Frank', 'Lagos', 40),
(7, 'Grace', 'Abuja', 27),
(8, 'Hannah', 'Port Harcourt', 33),
(9, 'Ian', 'Kano', 29),
(10, 'Jane', 'Ibadan', 24),
(11, 'Kevin', 'Lagos', 31),
(12, 'Linda', 'Abuja', 26);

-- Sales Data
INSERT INTO sales VALUES
(1,1,1,1,2,'2024-01-10'),
(2,2,2,3,1,'2024-01-12'),
(3,3,3,1,3,'2024-01-15'),
(4,4,4,6,1,'2024-01-18'),
(5,5,5,10,2,'2024-01-20'),
(6,6,6,1,10,'2024-01-22'),
(7,7,7,3,5,'2024-01-25'),
(8,8,8,6,2,'2024-01-28'),
(9,9,9,10,4,'2024-02-01'),
(10,10,10,1,1,'2024-02-05'),
(11,11,11,3,3,'2024-02-08'),
(12,12,12,6,2,'2024-02-10'),
(13,13,1,10,1,'2024-02-12'),
(14,14,2,1,2,'2024-02-15'),
(15,15,3,3,1,'2024-02-18'),
(16,1,4,6,2,'2024-02-20'),
(17,2,5,10,1,'2024-02-22'),
(18,3,6,1,3,'2024-02-25')


-- 4. Queries
--- 4.1 Basic Queries

-- all columns
SELECT * FROM employees;
SELECT * FROM products;
SELECT * FROM customers;
SELECT * FROM sales;

-- specific columns
SELECT product_name, price FROM products;

-- unique categories of products
SELECT DISTINCT category FROM products;


-- 4.2 Filtering Queries
-- products with price greater than 50
SELECT * 
FROM products WHERE price > 50;

-- employees in the Sales department
SELECT *
FROM employees 
WHERE department = 'Sales';

-- sales made within a specific date range	
SELECT * 
FROM sales 
WHERE sale_date BETWEEN '2024-01-01' AND '2024-02-01';


-- 4.3 Sorting Queries
-- products sorted by price in descending order
SELECT * 
FROM products 
ORDER BY price DESC;

-- customers sorted by age in ascending order
SELECT * 
FROM customers
ORDER BY age ASC;

-- 4.4 Aggregation Queries
-- total sales
SELECT COUNT(*) AS total_sales 
FROM sales;

-- average price of products
SELECT AVG(price) AS avg_price 
FROM products;

-- total quantity sold for each product
SELECT employee_id, COUNT(*) AS total_sales 
FROM sales 
GROUP BY employee_id;

-- 4.5 Group by Queries
-- number of sales handled by each employee
SELECT employee_id, COUNT(*) AS total_sales
FROM sales
GROUP BY employee_id;

-- average salary by department
SELECT department, AVG(salary) AS avg_salary 
FROM employees 
GROUP BY department;

-- total quantity of products sold in each category
SELECT p.category, SUM(s.quantity) AS total_quantity
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category;