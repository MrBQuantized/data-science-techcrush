-- QuickMart SQL Assignment 4 (Full Submission)
USE quickmartdb;

-- 1. JOINS Queries
-- a. Combined Sales Dataset
SELECT
	 s.sale_id,
	 p.product_name,
	 c.Customer_name,
	 e.employee_name, 
	 s.quantity,
	 s.sale_date
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN customers c ON s.customer_id = c.customer_id
JOIN employees e ON s.employee_id = e.employee_id;

-- b. Total Quantity Sold per Product
SELECT
 p.product_name,
 SUM(s.quantity) AS total_quantity_sold
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_name;

-- c. Number of Sales per Employee
SELECT
 e.employee_name,
 COUNT(s.sale_id) AS total_sales_handled
FROM sales s
JOIN employees e ON s.employee_id = e.employee_id
GROUP BY e.employee_name;

-- d. Total Transactions per Customer
SELECT
 c.Customer_name, 
 COUNT(s.sale_id) AS total_transactions
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
GROUP BY  c.Customer_name;

-- 2. Subqueries
-- a. Products Above Average Price
SELECT product_name, price
FROM products
WHERE price > (
 SELECT AVG(price) FROM products
);

-- b. Employees Above Average Salary
SELECT employee_name, salary
FROM employees
WHERE salary > (
 SELECT AVG(salary) FROM employees
);

-- c. Product(s) with Highest Price
SELECT product_name, price
FROM products
WHERE price = (
 SELECT MAX(price) FROM products
);

-- d. Customers with Above-Average Purchase Quantity
SELECT DISTINCT c.Customer_name
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
WHERE s.quantity > (
 SELECT AVG(quantity) FROM sales
);

-- 3. Common Table Expressions (CTEs)
-- a. Products with Highest Sales Volume
WITH product_sales AS (
 SELECT
 p.product_name,
 SUM(s.quantity) AS total_quantity
 FROM sales s
 JOIN products p ON s.product_id = p.product_id
 GROUP BY p.product_name
)
SELECT product_name, total_quantity
FROM product_sales
WHERE total_quantity = (
 SELECT MAX(total_quantity) FROM product_sales
);

-- b. Employee with Highest Number of Sales
WITH employee_sales AS (
 SELECT
 e.employee_name, 
 COUNT(s.sale_id) AS total_sales
 FROM sales s
 JOIN employees e ON s.employee_id = e.employee_id
 GROUP BY e.employee_name
)
SELECT employee_name, total_sales
FROM employee_sales
WHERE total_sales = (
 SELECT MAX(total_sales) FROM employee_sales
);

-- c. Customers with More Than Three Transactions
WITH customer_transactions AS (
 SELECT
 c.Customer_name, 
 COUNT(s.sale_id) AS total_transactions
 FROM sales s
 JOIN customers c ON s.customer_id = c.customer_id
 GROUP BY c.Customer_name
)
SELECT customer_name, total_transactions
FROM customer_transactions
WHERE total_transactions > 3;