-- GROUP BY
-- Splits specified column(s) into group and applies aggregate functions to each group.

-- Aggregate functions
-- COUNT()	-- number of rows
-- SUM()	-- total
-- AVG()	-- average
-- MIN()	-- smallest value
-- MAX()	-- largest value

SELECT * 
FROM employee_demographics

SELECT gender, AVG(age) AS 'AVG(age)' -- aliasing for better readability
FROM employee_demographics
GROUP BY gender 
;

-- Let's return all distinct occupation rows
SELECT occupation
FROM employee_salary
GROUP BY occupation  -- observe that it only returns one row with 'Office Manger'

-- Let's add salary 

SELECT occupation, salary
FROM employee_salary
GROUP BY occupation, salary
-- now we get two rows for 'Office Manager' because of distinct salary values

-- Let's also more aggregated columns

SELECT gender, AVG(age) AS 'AVG(age)', MAX(age) AS 'MAX(age)', MIN(age) AS 'MIN(age)',
COUNT(age) AS 'COUNT(age)'
FROM employee_demographics
GROUP BY gender

-- ORDER BY 
-- sorts the result in ascending or descending order using ASC or DESC.

SELECT * 
FROM employee_demographics
ORDER BY first_name ASC;   -- orders the table by ascending order of first_name

SELECT * 
FROM employee_demographics
ORDER BY first_name DESC;  -- orders the table by descending order of first_name

SELECT * 
FROM employee_demographics
ORDER BY gender			   -- orders the table by ascending order of gender by default

-- We can also order by multiple columns
SELECT * 
FROM employee_demographics
ORDER BY gender, age      -- orders the table by ascending order of gender and age

SELECT * 
FROM employee_demographics
ORDER BY gender, age DESC -- gender remains in ascending order while age, in descending order.

-- The order of columns matters 
-- if we order by age first,we will not be able to order by gender next 
-- because gender is not unique and there are multiple rows with the same gender value.

SELECT * 
FROM employee_demographics
ORDER BY age, gender
-- We can see that the table is ordered by age alone.


-- We can also order by column number instead of column name.
-- It's not recommended but it works, this is because there might be alterations to the table and the column name might change but the column number will not change.
-- The column number is based on the order of columns in the SELECT statement.
SELECT * 
FROM employee_demographics
ORDER BY 5, 4