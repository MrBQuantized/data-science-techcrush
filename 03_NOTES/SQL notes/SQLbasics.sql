
SELECT * FROM employee_dataset

SELECT job_title, department, salary_year_avg
FROM employee_dataset
WHERE job_title IN ('Data Scientist', 'Data Analyst')


SELECT * FROM employee_dataset

SELECT job_title, department, salary_year_avg, location
FROM employee_dataset
WHERE location LIKE 'Port%'

SELECT * FROM employee_dataset

SELECT job_title, department, salary_year_avg, location
FROM employee_dataset
WHERE department LIKE 'Op%'


*/ Aggregation */

SELECT COUNT(*) AS RotalEmployee
FROM employee_dataset 

SELECT SUM(salary_year_avg) AS TotalSalary
FROM employee_dataset

SELECT AVG(salary_year_avg) AS AvgSalary
FROM employee_dataset

SELECT MIN(salary_year_avg) AS MinSalary
FROM employee_dataset

SELECT MAX(salary_year_avg) AS MaxSalary
FROM employee_dataset


SELECT department, SUM(salary_year_avg) AS TotalSalary
FROM employee_dataset
WHERE department= 'IT'
GROUP BY department
ORDER BY SUM(salary_year_avg) DESC



-- Get the number of characters in department column

SELECT job_title, department,LEN(department) AS number_of_characters
FROM employee_dataset


--- Concantenation of department and experience level
SELECT job_title, CONCAT(department, '-', experience_level) AS combinedDesignation
FROM employee_dataset

SELECT department, REPLACE(department, 'IT', 'Information Technology') AS modified_department
FROM employee_dataset

