-- Unions: A union allows you to combine rows of data from separate or the same tables together.

SELECT first_name, last_name
FROM employee_demographics
UNION   --- This fucntions as UNION DISTINCT by default. It only returns unique rows so that there are overlapping of values from separate tables or even the same table
SELECT first_name, last_name
FROM employee_salary

-- UNION ALL:
-- We can still display everything from two separate tables and return duplicate values
SELECT first_name, last_name
FROM employee_demographics
UNION ALL
SELECT first_name, last_name
FROM employee_salary

-- Consider a scenario whereby a company wants to cut its cost on employees by taking out employees older than a specific age.
SELECT first_name, last_name, 'Old' AS Label
FROM employee_demographics
WHERE age > 50;				-- This returns the row with Jerry Gergich

-- Now let's select those who are highly paid as well
SELECT first_name, last_name, 'Old' AS Label
FROM employee_demographics
WHERE age > 50
UNION
SELECT first_name, last_name,'Highly Paid Employee' AS Label 
FROM employee_salary
WHERE salary > 70000
-- We get a list of employees who are both older than 50 years and highly paid

-- We take a step futher by adding gender in the WHERE clause.
SELECT first_name, last_name, 'Old Man' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Male'
UNION
SELECT first_name, last_name, 'Old Lady' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Female'
UNION
SELECT first_name, last_name,'Highly Paid Employee' AS Label 
FROM employee_salary
WHERE salary > 70000

-- We find out that both Leslie Knope and Chris Traeger are old and also highly paid
-- Now let's order by first_name and last_name
SELECT first_name, last_name, 'Old Man' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Male'
UNION
SELECT first_name, last_name, 'Old Lady' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Female'
UNION
SELECT first_name, last_name,'Highly Paid Employee' AS Label 
FROM employee_salary
WHERE salary > 70000
ORDER BY first_name, last_name

 