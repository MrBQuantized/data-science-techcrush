-- Joins: INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN.
-- It is used to combine rows from two or more tables based on a related column between them.


-- INNER JOIN: is used to combine rows from two or more tables and return only the rows that have matching values in the join condition.
-- If there's no match, those rows are excluded from the result set.

SELECT *
FROM employee_demographics
INNER JOIN employee_salary
	ON employee_demographics.employee_id = employee_salary.employee_id -- This is the join condition, and it is used to specify the related column between the two tables, which is employee_id in this case.
;

SELECT *
FROM employee_demographics dem  -- We can also use table aliases to make the query more readable and easier to write.
INNER JOIN employee_salary sal  -- This is an alias for the employee_salary table, and it is used to give a temporary name to the table in the query for better readability.
	ON dem.employee_id = sal.employee_id -- This is the join condition, and it is used to specify the related column between the two tables, which is employee_id in this case.


--  We can also select specific columns from the joined tables instead of selecting all columns using '*'.
SELECT dem.employee_id, age, occupation -- This is to select specific columns from the joined tables, and it is a good practice to select only the columns that are needed for the analysis to improve query performance.
FROM employee_demographics dem
INNER JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id

-- OUTER JOINS: They return all rows from one table and the matched rows from the other table. If there is no match, the result is NULL on the side of the table that does not have a match. 
-- There are three types of outer joins: LEFT JOIN, RIGHT JOIN, and FULL OUTER JOIN.
-- LEFT JOIN: returns all rows from the left table and the matched rows from the right table. If there is no match, the result is NULL on the right side.
-- RIGHT JOIN: returns all rows from the right table and the matched rows from the left table. If there is no match, the result is NULL on the left side.	
-- FULL OUTER JOIN: returns all rows when there is a match in either left or right table. If there is no match, the result is NULL on the side that does not have a match.	

-- Let's say we want to return all rows from the employee_demographics table and the matched rows from the employee_salary table, and if there is no match, we want to return NULL for the columns from the employee_salary table. 
-- We can use a LEFT JOIN to achieve this.

SELECT *
FROM employee_demographics dem
LEFT JOIN employee_salary sal   -- This is to return all rows from the employee_demographics table and the matched rows from the employee_salary table, and if there is no match, we want to return NULL for the columns from the employee_salary table.
	ON dem.employee_id = sal.employee_id

-- Let's say we want to return all rows from the employee_salary table and the matched rows from the employee_demographics table, and if there is no match, we want to return NULL for the columns from the employee_demographics table. 
-- We can use a RIGHT JOIN to achieve this.


SELECT *
FROM employee_demographics dem
RIGHT JOIN employee_salary sal   -- This is to return all rows from the employee_salary table and the matched rows from the employee_demographics table, and if there is no match, we want to return NULL for the columns from the employee_demographics table.
	ON dem.employee_id = sal.employee_id


-- SELF JOIN: is a regular join but the table is joined with itself.
-- It is used to compare rows within the same table or to find relationships between rows in the same table.

-- Let's say on December 1st, HR organized a Secret Sanata. assigning each employee a recepient based on their employee_id.
-- We can use a self join to find out who is assigned to whom in the Secret Santa
-- assume that the employee with employee_id 1 is assigned to the employee with employee_id 2, and so on.
SELECT *
FROM employee_salary sal1
JOIN employee_salary sal2  
	ON sal1.employee_id = sal2.employee_id + 1 -- This is to find out who is assigned to whom in the Secret Santa, and it is based on the assumption that the employee with employee_id 1 is assigned to the employee with employee_id 2, and so on.

-- We can also reverse the join condition to achieve the same result.
 
SELECT *
FROM employee_salary sal1
JOIN employee_salary sal2  
	ON sal1.employee_id + 1 = sal2.employee_id
--The output will be the same as the previous query because the join condition is just reversed, and it will still return the same pairs of employees assigned to each other in the Secret Santa.

-- Let's select the employee_id, first_name, and last_name of the employees and their assigned Secret Santa recipient.

SELECT sal1.employee_id AS sal_santa, 
sal1.first_name AS first_name_santa, 
sal1.last_name AS last_name_santa,
sal2.employee_id AS sal_name,
sal2.first_name AS sal_first_name,
sal2.last_name AS sal_last_name
FROM employee_salary sal1
JOIN employee_salary sal2  
	ON sal1.employee_id + 1  = sal2.employee_id 

-- The output will show the employee_id, first_name, and last_name of the employees and their assigned Secret Santa recipient based on the assumption that the employee with employee_id 1 is assigned to the employee with employee_id 2, and so on. 

-- Joining multiple tables: We can also join more than two tables in a single query.

SELECT *
FROM employee_demographics dem 
INNER JOIN employee_salary sal 
	ON dem.employee_id = sal.employee_id
;

SELECT *
FROM parks_department; -- This is a reference table that contains information about the different departments in the parks and recreation organization, and it is not related to the employee_demographics and employee_salary tables, so it cannot be joined with them directly.


-- We want to join the dept_id column from the employee_salary table with the department_id column from the parks_department table to get the department name for each employee.
-- We cannot join it with the employee_demographics table because it does not have a dept_id column, so we need to join it with the employee_salary table first and then join the result with the parks_department table to get the department name for each employee.
SELECT *
FROM employee_demographics dem 
INNER JOIN employee_salary sal 
	ON dem.employee_id = sal.employee_id
INNER JOIN parks_department pd
	ON sal.dept_id = pd.department_id -- This is to join the dept_id column from the employee_salary table with the department_id column from the parks_department table to get the department name for each employee.
;