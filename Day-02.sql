
-- ============================================================
-- 30-DAY SQL INTERVIEW PRACTICE CHALLENGE
-- Day 02: Aggregate Functions, GROUP BY and HAVING
-- Questions: Q035 - Q068
-- Total Questions: 34
-- SQL Dialect: MySQL
-- ============================================================

USE sql_interview_practice;

-- Prerequisite:
-- Execute the database and table setup from Day-01.sql.
-- This file uses the existing Employees table.

-- ============================================================
-- SECTION 1: AGGREGATE FUNCTIONS
-- ============================================================

-- Q035: Find the total number of employees.

SELECT COUNT(*) AS total_employees
FROM Employees;


-- Q036: Count employees who have a manager assigned.
-- Without using WHERE.

SELECT COUNT(manager_id) AS employees_with_manager
FROM Employees;


-- Q037: Find the number of unique departments.

SELECT COUNT(DISTINCT department) AS total_departments
FROM Employees;


-- Q038: Count IT employees earning more than 50000.

SELECT COUNT(*) AS employee_count
FROM Employees
WHERE department = 'IT' AND salary > 50000;


-- Q039: Count employees without an assigned manager.
-- Without using WHERE or CASE.

SELECT COUNT(*) - COUNT(manager_id) AS employees_without_manager
FROM Employees;


-- Q040: Calculate the total salary of all employees.

SELECT SUM(salary) AS total_salary
FROM Employees;


-- Q041: Calculate the combined salary of IT and Finance employees.

SELECT SUM(salary) AS total_salary
FROM Employees
WHERE department IN ('IT', 'Finance');

-- Alternative approach:

SELECT SUM(salary) AS total_salary
FROM Employees
WHERE department = 'IT' OR department = 'Finance';


-- Q042: Calculate the sum of distinct salary values.

SELECT SUM(DISTINCT salary) AS unique_total_salary
FROM Employees;


-- Q043: Calculate the average salary of all employees.

SELECT AVG(salary) AS average_salary
FROM Employees;


-- Q044: Find the average salary of non-HR employees
-- having at least 5 years of experience.

SELECT AVG(salary) AS average_salary
FROM Employees
WHERE experience >= 5
  AND department <> 'HR';


-- Q045: Find the highest salary, lowest salary
-- and the difference between them.

SELECT MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary,
       MAX(salary) - MIN(salary) AS salary_difference
FROM Employees;


-- Q046: Display all five aggregate calculations
-- for IT department employees.

SELECT COUNT(*) AS employee_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary,
       MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary
FROM Employees
WHERE department = 'IT';


-- ============================================================
-- SECTION 2: GROUP BY
-- ============================================================

-- Q047: Count the employees in each department.

SELECT department,
       COUNT(*) AS employee_count
FROM Employees
GROUP BY department;


-- Q048: Find the total salary of each department.

SELECT department,
       SUM(salary) AS total_salary
FROM Employees
GROUP BY department;


-- Q049: Find the average salary of each department.

SELECT department,
       AVG(salary) AS average_salary
FROM Employees
GROUP BY department;


-- Q050: Find the highest salary, lowest salary
-- and salary difference in each department.

SELECT department,
       MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary,
       MAX(salary) - MIN(salary) AS salary_difference
FROM Employees
GROUP BY department;


-- Q051: Find the employee count and average salary
-- of each department for employees with at least
-- 5 years of experience.

SELECT department,
       COUNT(*) AS employee_count,
       AVG(salary) AS average_salary
FROM Employees
WHERE experience >= 5
GROUP BY department;


-- Q052: Count employees in each department within each city.

SELECT department,
       city,
       COUNT(*) AS employee_count
FROM Employees
GROUP BY department, city;


-- Q053: Display total salary by department
-- in descending order of total salary.

SELECT department,
       SUM(salary) AS total_salary
FROM Employees
GROUP BY department
ORDER BY total_salary DESC;

-- Alternative approach:

SELECT department,
       SUM(salary) AS total_salary
FROM Employees
GROUP BY department
ORDER BY SUM(salary) DESC;


-- Q054: Find the top two departments with the highest
-- average salary. Break ties alphabetically.

SELECT department,
       AVG(salary) AS average_salary
FROM Employees
GROUP BY department
ORDER BY average_salary DESC, department ASC
LIMIT 2;


-- ============================================================
-- SECTION 3: HAVING CLAUSE
-- ============================================================

-- Q055: Find departments having more than two employees.

SELECT department,
       COUNT(*) AS employee_count
FROM Employees
GROUP BY department
HAVING COUNT(*) > 2;


-- Q056: Find departments whose total salary exceeds 100000.

SELECT department,
       SUM(salary) AS total_salary
FROM Employees
GROUP BY department
HAVING SUM(salary) > 100000;


-- Q057: Find departments whose average salary
-- is at least 60000.

SELECT department,
       AVG(salary) AS average_salary
FROM Employees
GROUP BY department
HAVING AVG(salary) >= 60000;


-- Q058: Find departments having at least two employees
-- and an average salary greater than 50000.

SELECT department,
       COUNT(*) AS employee_count,
       AVG(salary) AS average_salary
FROM Employees
GROUP BY department
HAVING COUNT(*) >= 2
   AND AVG(salary) > 50000;


-- Q059: Find departments having at least two employees
-- earning at least 50000.
-- Sort by employee count in descending order.

SELECT department,
       COUNT(*) AS employee_count
FROM Employees
WHERE salary >= 50000
GROUP BY department
HAVING COUNT(*) >= 2
ORDER BY employee_count DESC;


-- ============================================================
-- SECTION 4: DUPLICATES AND ADVANCED AGGREGATION
-- ============================================================

-- Q060: Find duplicate salary values and their occurrences.

SELECT salary,
       COUNT(*) AS duplicate_count
FROM Employees
GROUP BY salary
HAVING COUNT(*) > 1;


-- Q061: Find salary values occurring exactly once.

SELECT salary,
       COUNT(*) AS salary_count
FROM Employees
GROUP BY salary
HAVING COUNT(*) = 1;


-- Q062: Count distinct cities for each department.

SELECT department,
       COUNT(DISTINCT city) AS city_count
FROM Employees
GROUP BY department;


-- Q063: Find departments whose employees are located
-- in at least two distinct cities.

SELECT department,
       COUNT(DISTINCT city) AS city_count
FROM Employees
GROUP BY department
HAVING COUNT(DISTINCT city) >= 2;


-- Q064: Find total employees, employees with managers
-- and employees without managers in each department.
-- Without using WHERE or CASE.

SELECT department,
       COUNT(*) AS total_employees,
       COUNT(manager_id) AS with_manager,
       COUNT(*) - COUNT(manager_id) AS without_manager
FROM Employees
GROUP BY department;


-- Q065: Find departments whose salary difference
-- between maximum and minimum exceeds 10000.
-- Sort by salary difference in descending order.

SELECT department,
       MAX(salary) AS highest_salary,
       MIN(salary) AS lowest_salary,
       MAX(salary) - MIN(salary) AS salary_difference
FROM Employees
GROUP BY department
HAVING MAX(salary) - MIN(salary) > 10000
ORDER BY salary_difference DESC;


-- Q066: Find duplicate salary combinations
-- within the same department.

SELECT department,
       salary,
       COUNT(*) AS duplicate_count
FROM Employees
GROUP BY department, salary
HAVING COUNT(*) > 1;


-- Q067: Find the department with the second-highest
-- total salary expenditure.
-- Returns the second department in sorted order.
-- Department name provides deterministic tie-breaking.

SELECT department,
       SUM(salary) AS total_salary
FROM Employees
GROUP BY department
ORDER BY total_salary DESC, department ASC
LIMIT 1 OFFSET 1;


-- Q068: Find the top two departments by total salary.
-- Conditions:
-- 1. Employees must have at least 2 years of experience.
-- 2. Calculate employee count, total and average salary.
-- 3. Departments must have at least two eligible employees.
-- 4. Average salary must be greater than 50000.
-- 5. Sort by total salary in descending order.
-- 6. Return only the top two departments.

SELECT department,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS average_salary
FROM Employees
WHERE experience >= 2
GROUP BY department
HAVING COUNT(*) >= 2
   AND AVG(salary) > 50000
ORDER BY total_salary DESC, department ASC
LIMIT 2;


-- ============================================================
-- INTERVIEW NOTES AND BEST PRACTICES
-- ============================================================

-- 1. COUNT(*) counts all rows, including rows with NULL values.

-- 2. COUNT(column) counts only non-NULL column values.

-- 3. COUNT(DISTINCT column) counts unique non-NULL values.

-- 4. COUNT(*) - COUNT(column) counts NULL values.

-- 5. SUM, AVG, MIN and MAX ignore NULL values.

-- 6. AVG(column) is equivalent to
--    SUM(column) / COUNT(column) when non-NULL values exist.

-- 7. WHERE filters individual rows before grouping.

-- 8. HAVING filters groups after aggregation.

-- 9. GROUP BY supports multiple columns.

-- 10. Duplicate detection:
--     GROUP BY column
--     HAVING COUNT(*) > 1

-- 11. Values occurring exactly once:
--     GROUP BY column
--     HAVING COUNT(*) = 1

-- 12. MySQL supports SELECT aliases in HAVING.
--     Using aggregate expressions directly in HAVING
--     improves portability across SQL dialects.

-- 13. Use ORDER BY to guarantee result ordering.

-- 14. Use secondary sorting columns to break ties.

-- 15. LIMIT and OFFSET are used for pagination in MySQL.

-- 16. Use single quotes for string literals.

-- 17. Include appropriate non-aggregated SELECT columns
--     in GROUP BY, unless functionally dependent on them.

-- 18. Logical query processing order:
--     FROM
--     WHERE
--     GROUP BY
--     HAVING
--     SELECT
--     DISTINCT
--     ORDER BY
--     LIMIT / OFFSET

-- ============================================================
-- DAY 02 SUMMARY
-- ============================================================

-- Questions Reviewed: 34
-- Question Range: Q035 - Q068
-- Cumulative Progress: 68 / 1000
-- Completion Percentage: 6.8%
--
-- Topics Covered:
-- Aggregate Functions
-- DISTINCT Aggregation
-- NULL Handling
-- GROUP BY
-- Multiple Column Grouping
-- HAVING
-- WHERE vs HAVING
-- Duplicate Detection
-- Sorting and Pagination
-- Combined Aggregation Scenarios
--
-- Next Topic: SQL Joins
-- ============================================================
-- END OF DAY 02
-- ============================================================
