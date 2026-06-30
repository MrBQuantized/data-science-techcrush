-- Limit & Aliasing:
-- Limit is not supported in SQL Server. Use TOP or OFFSET-FETCH instead.
-- TOP or OFFSET 
-- Aliasing is supported in SQL Server using the AS keyword. 
-- It is used to give a temporary name to a column or table in the result set for better readability.

SELECT *
FROM employee_demographics
LIMIT 3; -- This will return an error because LIMIT is not supported in SQL Server.

-- Let's say we want to return the three oldest employees in the employee_demographics table. 
-- We can use the TOP keyword to achieve this.
SELECT TOP 3 * 
FROM employee_demographics
ORDER BY age DESC; -- This will return the three oldest employees in the employee_demographics table.



SELECT *
FROM employee_demographics 

-- We can also use OFFSET-FETCH to achieve the same result as TOP.
SELECT *
FROM employee_demographics
ORDER BY age   
OFFSET 3 ROW				-- This will skip the first three rows and return the rest of the rows in the employee_demographics table ordered by age in ascending order.
FETCH NEXT 1 ROWS ONLY;     -- This will return the fourth oldest employee in the employee_demographics table.


-- Aliasing: 

SELECT gender, AVG(age) AS 'avg_age' -- This is an alias for the average age column, and it is used to give a temporary name to the column in the result set for better readability.
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40; -- This will return the average age of each


SELECT gender, AVG(age) 'avg_age' -- We  can also omit the AS keyword and just put the alias name after the column name, and it will work the same way.
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40;