-- Subqueries
-- A subquery is basically a query within another query

/* USE CASES */
-- 1. WHERE clause
-- Let's select employees that worked in Parks and Recreation

SELECT *
FROM employee_demographics
WHERE employee_id IN 
					(SELECT employee_id
						FROM employee_salary
						WHERE dept_id = 1
)

-- 2. SELECT Statement
-- Let's try and compare employees salary to the average salary to see those with salaries above or below the average salary.


SELECT first_name, salary,
(SELECT AVG(salary)
FROM employee_salary) AS average_salary
FROM employee_salary

-- OR with the last_name included

SELECT first_name, last_name, salary,
(SELECT AVG(salary)
FROM employee_salary) AS average_salary
FROM employee_salary


-- 3. FROM statement
-- For instamce, we could retrun the average of an average field name
SELECT AVG(max_age)
FROM
(SELECT gender,
AVG(age) AS avg_age, 
MAX(age) AS max_age, 
MIN(age) AS min_age, 
COUNT(age) age_count
FROM employee_demographics
GROUP BY gender)

