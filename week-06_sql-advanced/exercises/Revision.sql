-- Revision
-- Groub by and Order by

SELECT gender
FROM employee_demographics
GROUP BY gender

-- ORDER BY
SELECT *
FROM employee_demographics
ORDER BY first_name DESC

SELECT *
FROM employee_demographics
ORDER BY first_name, last_name

SELECT *
FROM employee_demographics
ORDER BY gender, age DESC

-- using column position (Not Recommended)
SELECT *
FROM employee_demographics
ORDER BY 5, 4 DESC

-- Having and WHERE

SELECT gender, AVG(age)
FROM employee_demographics
WHERE AVG(age) > 40				
GROUP BY gender

-- This is a wrong syntax because aggregate tables need to go through the GROUP BY statement before
-- it filtering. and this is where 'Having statement comes in.

SELECT gender, AVG(age) AS avg_age
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40


-- We can use both WHERE and HAVING in the same query
SELECT occupation, AVG(salary) AS avg_sal
FROM employee_salary
WHERE occupation LIKE '%manager%'		-- Filtering is at the row level
GROUP BY occupation						
HAVING AVG(salary) > 75000		 		-- Filtering is at the aggregate function level 


-- ==========================
-- JOINS: Inner Joins, Outer Joins (Left and Right Joins)

-- INNER JOIN:   

SELECT * 
FROM employee_salary

SELECT *
FROM employee_demographics dem
INNER JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id



SELECT dem.employee_id, age, occupation
FROM employee_demographics dem
INNER JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id

-- OUTER JOINS: Left and Right Join

-- Left Join: returns only matches from the right table
SELECT *
FROM employee_demographics dem
INNER JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id

SELECT *
FROM employee_demographics dem
LEFT JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id

-- Right Join: returns only matches from the left table

SELECT *
FROM employee_demographics dem
RIGHT JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id


-- SELF JOIN
SELECT *
FROM employee_salary emp1
JOIN employee_salary emp2
	ON emp1.employee_id + 1 = emp2.employee_id

SELECT emp1.employee_id emp_santa,
emp1.first_name first_name_santa,
emp1.last_name last_name_santa,
emp2.employee_id emp_santa,
emp2.first_name first_name_santa,
emp2.last_name last_name_santa
FROM employee_salary emp1
JOIN employee_salary emp2
	ON emp1.employee_id + 1 = emp2.employee_id