-- WHERE Clause: 
-- used to filter records based on specified conditions. 
-- It is used to extract only those records that fulfill a specified condition.

SELECT * 
FROM employee_demographics

SELECT *
FROM employee_demographics
WHERE first_name = 'Leslie' -- Returns all rows with first_name 'Leslie'. 
-- Note that the comparison operator '=' is used for exact match.

SELECT *
FROM employee_salary
WHERE salary > 50000 -- Returns all rows with salary greater than 50000

SELECT *
FROM employee_salary
WHERE salary >= 50000 -- Returns all rows greater than or equal to 50000.
-- The same can be done using '<' and '<=' for less than and less than or equal to, respectively.
 
SELECT *
FROM employee_salary
WHERE salary <= 50000 -- Returns all rows with salary less than or equal to 50000.


SELECT *
FROM employee_demographics
WHERE gender = 'Female'		-- Returns all rows with gender 'Female'.

SELECT *
FROM employee_demographics
WHERE gender != 'Female'    -- Returns all rows with gender not equal to 'Female' ().

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'  -- returns all rows with birth_dates greater than 1985


-- AND OR NOT -- Logical Operators:  
-- They are used for additional or multiple conditional statements.

-- AND: means all conditions must be satisfied (True) to return an output.

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'  
AND gender = 'male' 

-- OR: means any of the conditions must be satisfied (True) to return an output
SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01'  
OR gender != 'male' 


-- We could also apply PEDMAS to the conditions, and use parentheses to group the conditions.
-- Both conditons have to be met.
SELECT *
FROM employee_demographics
WHERE (first_name = 'Leslie' AND age = 44) OR age > 55 -- This returns all rows with first_name 'Leslie' and age 44, and all rows with age greater than 55.

-- LIKE Statement: 
-- Looks for specific sequence/pattern and not necessarily exact match. 
-- % and _(underscore) are the special characters/sign used together with the LIKE statement 

-- % is used to match any sequence of characters (including zero characters).
-- _ (underscore) is used to match any single character.  
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'Jer%' -- outputs any row with first_name starting with 'Jer' and followed by any sequence of characters (including zero characters).

SELECT *
FROM employee_demographics
WHERE first_name LIKE '%er%' -- outputs any row with 'er' anywhere in the first_name (beginning, middle, or end).

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a___' -- outputs any row with first_name starting with 'a' and followed by exactly three characters (and no more characters after that).


-- We can combine both % and _ to create more specific patterns. 
-- Let's say, anything with 'a', three characters after it, and them anything else.
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a___%' -- outputs any row with first_name starting with 'a', followed by exactly three characters, and then followed by any sequence of characters (including zero characters).
-- outputs April and Andy.

-- We can also the same with birth_date
SELECT *
FROM employee_demographics
WHERE birth_date LIKE '1989%' -- outputs any row with birth_date starting with '1989' and followed by any sequence of characters (including zero characters).