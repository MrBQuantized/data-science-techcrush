-- HAVING vs WHERE: 
-- HAVING clause filter groups of rows created by the GROUP BY clause,
-- WHERE clause is used to filter individual rows before any grouping occurs. 
-- In other words, WHERE filters rows before aggregation, and HAVING filters groups after aggregation.

SELECT gender, AVG(age) AS 'AVG(age)'
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40; -- This returns only the gender groups where the average age is greater than 40.


-- We can use both in one query
SELECT occupation, AVG(salary) AS 'AVG(salary)'
FROM employee_salary
WHERE occupation LIKE '%Manager%' -- This filters the rows to include only those with 'Manager' in the occupation before grouping.
GROUP BY occupation
HAVING AVG(salary) > 75000; -- This filters the groups to include only those with an average salary greater than 750 000 after grouping.

-- Notice the order of the clauses: 
-- WHERE comes before GROUP BY, and HAVING comes after GROUP BY. 
-- This is because WHERE filters rows before grouping, while HAVING filters groups after aggregation.