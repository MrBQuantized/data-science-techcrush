-- 1. SETTING UP THE DATABASE
-- We begin by setting up the database.
CREATE DATABASE QuickMart
USE QuickMart


-- 2. CREATING TABLES: We create the four tables: employees, products, customers, and sales. 

-- Employees Table
CREATE TABLE employees(
	employee_id INT PRIMARY KEY,  -- Primary key ensures that each employee_id is unique and not null.
	employee_name VARCHAR(50),
	department VARCHAR(50),
	salary DECIMAL(10,2),
	hire_date DATE,
)

-- Products Table
CREATE TABLE products(
	product_id INT PRIMARY KEY ,
	product_name VARCHAR(50),
	category VARCHAR(50),
	price DECIMAL(10,2),
	stock_quantity INT,
)

-- Customer Table
CREATE TABLE customers(
	customer_id INT PRIMARY KEY,
	customer_name VARCHAR(50),
	city VARCHAR(50),
	age INT,
)

-- Sales Table
CREATE TABLE sales(
	sale_id INT PRIMARY KEY ,
	product_id INT,
	customer_id INT,
	employee_id INT,
	quantity INT,
	sale_date DATE,
	FOREIGN KEY (product_id) REFERENCES products(product_id),     -- Establishing foreign key relationships to ensure data integrity
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),  -- This ensures that any employee_id in the sales table must exist in the employees table.
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)   -- This ensures that any product_id in the sales table must exist in the products table.
)


-- 3. INSERTING DATA: Now, we will insert some sample data into the tables.

-- Employees Table
INSERT INTO employees VALUES
(1,'Temitope Filani','Sales',50000,'2021-05-10'),
(2,'Abdullahi Usman','Marketing',55000,'2020-03-15'),
(3,'Michael Brown','Sales',48000,'2022-01-20'),
(4,'Sarah Igbokwe','HR',45000,'2019-07-11'),
(5,'Ako Tavershima','Sales',52000,'2021-11-30'),
(6,'Esther Iruoma','IT',60000,'2018-09-25'),
(7,'Chris Benjamin','Sales',53000,'2023-02-14'),
(8,'Atinuke Damson','Finance',58000,'2020-06-18'),
(9,'Halima Farouk','Marketing',51000,'2022-08-05'),
(10,'Blessing Onoh','Sales',49500,'2021-12-01')

-- Products Table
INSERT INTO products VALUES
(1,'Rice','Food',60,100),
(2,'Beans','Food',40,150),
(3,'Laptop','Electronics',800,20),
(4,'Phone','Electronics',500,35),
(5,'Shampoo','Beauty',30,80),
(6,'Soap','Beauty',10,200),
(7,'TV','Electronics',300,25),
(8,'Chicken','Food',70,60),
(9,'Shoes','Fashion',120,40),
(10,'Shirt','Fashion',45,90),
(11,'Rice Cooker','Home',55,30),
(12,'Blender','Home',65,25),
(13,'Oil','Food',50,100),
(14,'Watch','Fashion',200,15),
(15,'Microwave','Home',150,10)

-- Customers Table
INSERT INTO customers VALUES
(1,'Tamunonimi Darego','Port Harcourt',25),
(2,'Yetunde Kayode','Lagos',30),
(3,'Rahim Mikail','Abuja',22),
(4,'Seyi Olamide','Ibadan',35),
(5,'Grace Onwuka','Aba',28),
(6,'Chukwuma Okeke','Enugu',40),
(7,'Ifeoma Nwosu','Owerri',27),
(8,'Kudirat Ismail','Kano',33),
(9,'Obong Itoro','Uyo',26),
(10,'Edidiong Etim','Calabar',38),
(11,'Tegwolo John','Warri',29),
(12,'Richard Ikpomwosa','Benin',31)

-- Sales Table
INSERT INTO sales VALUES
(1,1,1,1,2,'2024-01-05'),
(2,2,2,3,3,'2024-01-06'),
(3,3,3,5,1,'2024-01-07'),
(4,4,4,7,2,'2024-01-08'),
(5,5,5,2,4,'2024-01-09'),
(6,6,6,4,5,'2024-01-10'),
(7,7,7,6,1,'2024-01-11'),
(8,8,8,8,3,'2024-01-12'),
(9,9,9,10,2,'2024-01-13'),
(10,10,10,1,1,'2024-01-14'),
(11,11,11,3,2,'2024-01-15'),
(12,12,12,5,3,'2024-01-16'),
(13,13,1,7,4,'2024-01-17'),
(14,14,2,9,1,'2024-01-18'),
(15,15,3,6,2,'2024-01-19'),
(16,1,4,8,3,'2024-01-20'),
(17,2,5,10,2,'2024-01-21'),
(18,3,6,1,1,'2024-01-22'),
(19,4,7,3,2,'2024-01-23'),
(20,5,8,5,4,'2024-01-24')


-- 4. BASIC QUERIES: Now that we have our data set up, we can run some basic queries to retrieve and analyze the data.

-- Retrieving all data from the tables
SELECT * FROM employees
SELECT * FROM products
SELECT * FROM customers
SELECT * FROM sales

-- Specific columns
SELECT product_name, price FROM products

-- Unique categories of products
SELECT DISTINCT category FROM products



-- 5. FILTERING QUERIES: We can filter the data based on specific conditions using the WHERE clause.

-- Products with prices geater than 50
SELECT product_name, price 
FROM products 
WHERE price > 50

-- Employees working in the Sales department
SELECT employee_name, department
FROM employees
WHERE department = 'Sales'

-- Sales that occured within a specific date range
SELECT *
FROM sales
WHERE sale_date BETWEEN '2024-01-01' AND '2024-01-31'


-- 6. SORTING QUERIES: We can sort the results of our queries using the ORDER BY clause.

-- Sorting products by price in descending order
SELECT product_name, price
FROM products
ORDER BY price DESC

-- Customers sorted by age in ascending order
SELECT customer_name, age
FROM customers
ORDER BY age ASC


-- 7. AGGREGATION QUERIES: We can perform aggregation operations to calculate sums, averages, counts, etc.

-- Calculating the total number of sales
SELECT COUNT(*) AS total_sales
FROM sales

-- Computing the average product price
SELECT AVG(price) AS average_price
FROM products


-- 8. FURTHER ANALYSIS QUERIES USING GROUPY: We can group our data to perform more complex analysis.

-- Number of Sales handled by each employee
SELECT employee_id, COUNT(*) AS total_sales
FROM sales
GROUP BY employee_id

-- Average salary per department
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department

-- Total quantity of products sold in each category
SELECT p.category, SUM(s.quantity) AS total_quantity_sold
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category
