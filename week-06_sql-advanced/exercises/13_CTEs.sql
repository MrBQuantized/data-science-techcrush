-- CTEs (Common Table Expressions)
-- They allow you to define a subquery block that can be referenced in your main query
-- They can only be used immediately after you create them.


WITH CTE_Example AS
(
SELECT gender, 
AVG(salary) avg_sal, 
MAX(salary) max_sal, 
MIN(salary) min_sal, 
COUNT(salary) count_sal
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)
SELECT AVG(avg_sal) avg_sal
FROM CTE_Example

-- This can be rewritten with the column names captured the in the main CTE statement
-- This overwrites the aliases within the subquery.
WITH CTE_Example (Gender, AVG_Sal, MAX_Sal, MIN_Sal, COUNT_Sal) AS
(
SELECT gender, 
AVG(salary) avg_sal, 
MAX(salary) max_sal, 
MIN(salary) min_sal, 
COUNT(salary) count_sal
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)
SELECT *
FROM CTE_Example

-- CTEs are a better option than subqueries because of readability-the syntax is easier to read. 

-- We can also write this using a subquery
SELECT AVG(avg_sal) avg_sal
FROM(SELECT gender, 
AVG(salary) avg_sal, 
MAX(salary) max_sal, 
MIN(salary) min_sal, 
COUNT(salary) count_sal
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
) example_subquery

-- We can create multiple CTEs within one

WITH CTE_Example AS
(
SELECT employee_id, gender, birth_date
FROM employee_demographics
WHERE birth_date > '1985-01-01'
),
CTE_Example2 AS
(
SELECT employee_id, salary
FROM employee_salary
WHERE salary > 50000
)
SELECT * 
FROM CTE_Example
JOIN CTE_Example2
	ON CTE_Example.employee_id = CTE_Example2.employee_id




