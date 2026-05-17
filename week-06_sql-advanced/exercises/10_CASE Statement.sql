-- Case Statement:
-- This allows you to add logic in your SELECT statement

SELECT first_name, 
last_name,
age,
(CASE 
	WHEN age <= 30 THEN 'Young'
END) AS Age_bracket
FROM employee_demographics;

-- Additional statement to account for both old and young
SELECT first_name, 
last_name,
age,
(CASE 
	WHEN age <= 30 THEN 'Young'
	WHEN age BETWEEN 31 and 50 THEN 'Old'
END) AS Age_bracket
FROM employee_demographics; 

SELECT first_name, 
last_name,
age,
(CASE 
	WHEN age <= 30 THEN 'Young'
	WHEN age BETWEEN 31 and 50 THEN 'Old'
	WHEN age >= 50 THEN 'Very Old'
END) AS Age_bracket
FROM employee_demographics;

/* Scenario */
-- The party council sent out a memo of their bonus and pay increase for the end of year.
-- We are to determine people's salary for the end of year or salary going into the new year and also determine how much bonus pay if they recieved one

-- Pay Increase and Bonus
-- < 50000 = 5%
-- > 50000 = 7%
-- Finance = 10% bonus

SELECT first_name,last_name, salary,
(CASE
	WHEN salary < 50000 THEN salary + (salary * 0.05) 
	WHEN salary > 50000 THEN salary + (salary * 0.07)
END) AS New_salary
FROM employee_salary;

--Alternatively we can write this query as
SELECT first_name, last_name, salary,
(CASE
	WHEN salary < 50000 THEN salary * 1.05
	WHEN salary > 50000 THEN salary * 1.07 
END) As New_salary
FROM employee_salary;


-- We now find out those in the Finance department
-- We look through the tables to get info on the Finance dept
SElECT *
FROM employee_salary
SElECT *
FROM parks_department;

-- We found out that from the parks_department, Finance has the dept_id 6 
-- and in the employee_salary table, only one person has the id 6.
-- So, we insert another Case statement to account for this

SELECT first_name, last_name, salary,
(CASE
	WHEN salary < 50000 THEN salary * 1.05
	WHEN salary > 50000 THEN salary * 1.07
END) As New_salary,
(CASE
	WHEN dept_id = 6 THEN salary *.10
END) AS Bonus
FROM employee_salary;