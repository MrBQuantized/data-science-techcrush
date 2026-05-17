-- Limit & Aliasing:
-- Limit is not supported in SQL Server. Use TOP or OFFSET-FETCH instead.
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
