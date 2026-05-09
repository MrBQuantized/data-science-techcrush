/* Extending Analysis using JOINS, SUBQUERIES, and Common Table Expressions (CTEs) */

-- We begin by selecting the required Database "QuickMart"
USE QuickMart

/* 1. Analysis using JOINS */

-- 1.1. Retrieving a data set showing sale ID, product name, customer name, employee name
-- quantity, and sale date by combining the relevant tables.

SELECT 
	sale_id, 
	product_name, 
	customer_name, 
	employee_name, 
	quantity, 
	sale_date
FROM sales s							
JOIN products p ON s.product_id = p.product_id
JOIN customers c ON s.customer_id = c.customer_id
JOIN employees e ON s.employee_id = e.employee_id

-- 1.2. Displaying each product along with the total quantity sold
SELECT p.product_id, p.product_name, SUM(s.quantity) AS total_quantity_sold
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name

-- 1.3. Number of sales handled by each employees
SELECT e.employee_id, e.employee_name, COUNT(s.sale_id) AS total_sales
FROM sales s
JOIN employees e ON e.employee_id = s.employee_id
GROUP BY e.employee_id, e.employee_name


-- 1.4 Total number of transactions made by each customer.
SELECT c.customer_id, c.customer_name, COUNT(s.sale_id) AS total_transactions  -- We use "COUNT(s.sale_id)" because total transactions made is not the same as total products purchased.
FROM sales s
JOIN customers c ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name


-- 2. /* Analysis using SUBQUERIES /*
-- 2.1. Retrieving products with price above the average product price.

SELECT product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)

-- 2.2. Employees with salary above the average salary

SELECT employee_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)

-- 2.3.Product(s) with the highest price
SELECT product_name, price
FROM products  
WHERE price = (SELECT MAX(price) FROM products)

-- 2.4. Customers with purchase quantities greater than the average quantity per transaction.
SELECT c.customer_id, c.customer_name, quantity
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
WHERE s.quantity > (SELECT AVG(quantity) FROM sales)


SELECT AVG(quantity) as average_quantity -- I added this query in order to confirm our average quantity per transaction.
FROM sales


/* 3. Analysis using Common Table Expressions (CTEs) */

-- 3.1. Total quantity sold per product:
-- We are to retrieve products with the highest sales volume.

WITH product_sales AS (
	SELECT product_id, SUM(quantity) AS total_quantity
	FROM sales
	GROUP BY product_id
)
SELECT p.product_name, ps.total_quantity
FROM product_sales ps
JOIN products p ON ps.product_id = p.product_id
WHERE ps.total_quantity = (SELECT MAX(total_quantity) FROM product_sales)


-- 3.2. Number of sales by each employee:
-- We are to identify the employee with the highest number of sales.

WITH employee_sales AS (
	SELECT employee_id, COUNT(sale_id) AS total_sales
	FROM sales
	GROUP BY employee_id
)
SELECT e.employee_name, es.total_sales 
FROM employee_sales es
JOIN employees e ON es.employee_id = e.employee_id
WHERE es.total_sales = (SELECT MAX(total_sales) FROM employee_sales)

-- 3.3.Total transactions by each customer:
-- Retrieve cutomers with more than three transactions

WITH customer_transactions AS (
	SELECT customer_id, COUNT(sale_id) AS total_customer_transactions
	FROM sales
	GROUP BY customer_id
	)
SELECT c.customer_name, ct.total_customer_transactions
FROM customer_transactions ct
JOIN customers c ON ct.customer_id = c.customer_id
WHERE total_customer_transactions > 3				-- There's no output, because there are no customers with more than three transactions.