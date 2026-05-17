-- Creating Database

CREATE DATABASE Parks_and_Recreation -- This is the name of the database, and it is a good practice to use underscores instead of spaces in database names.

-- Changing Database

USE Parks_and_recreation -- This is to change the database to the one we just created.


-- Creating Tables 
CREATE TABLE employee_demographics( 
	employee_id INT NOT NULL,		-- This is the primary key of the table, and it is a good practice to use 'NOT NULL' for primary keys to ensure that they always have a value.
	first_name VARCHAR(50),			-- This is a variable character field that can hold up to 50 characters, and it is used to store the first name of the employee.
	last_name VARCHAR(50),		
	age INT,						-- This is an integer field that is used to store the age of the employee.
	gender VARCHAR(10),
	birth_date DATE,				-- This is a date field that is used to store the birth date of the employee.
	PRIMARY KEY (employee_id)		-- This is to set the employee_id as the primary key of the table, which means that it will uniquely identify each row in the table and cannot have duplicate values.
);


CREATE TABLE employee_salary(
	employee_id INT NOT NULL,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	occupation VARCHAR(50),
	salary INT,
	dept_id INT
);

-- The values have been created before, so we are only going to call up the tables and make some alterations to the output.



SELECT first_name, last_name, birth_date
FROM employee_demographics

-- We can also make some alterations to a variable (maybe mathematical operation).  
-- PEMDAS - Parentheses, Exponents, Multiplication, Division, Addition, Subtraction  
SELECT first_name, last_name, birth_date,
(age + 10) * 10 AS '(age + 10) * 10' 
FROM employee_demographics

 -- SQL server is stricter and prefers explicit naming unlike the messy and auto-generated name in Mysql. 
 -- A pro tip - we always alias computed columns (even in MySQL).
  
-- DISTINCT: It is used to return only distinct (different) values. It eliminates duplicate rows from the result set.
SELECT DISTINCT gender
FROM employee_demographics  