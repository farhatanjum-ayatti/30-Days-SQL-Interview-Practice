
-- ============================================================
--          30 DAYS SQL INTERVIEW PRACTICE CHALLENGE
-- ============================================================
-- Day      : 01
-- Topic    : SQL Fundamentals, Filtering and Sorting
-- Database : MySQL
-- Target   : 1000 SQL Questions in 30 Days
-- ============================================================


-- ============================================================
-- DATABASE SETUP
-- ============================================================

CREATE DATABASE IF NOT EXISTS sql_interview_practice;

USE sql_interview_practice;

CREATE TABLE IF NOT EXISTS Employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50),
    experience INT,
    manager_id INT
);


-- SAMPLE DATA
-- Execute the INSERT statement once on an empty table.

INSERT INTO Employees VALUES
(1, 'Asha', 'IT', 50000, 'Bangalore', 2, 3),
(2, 'Rahul', 'HR', 40000, 'Mumbai', 3, 5),
(3, 'Priya', 'IT', 65000, 'Bangalore', 7, NULL),
(4, 'Kiran', 'Finance', 55000, 'Pune', 4, 7),
(5, 'Neha', 'HR', 45000, 'Mumbai', 5, NULL),
(6, 'Arjun', 'IT', 50000, 'Chennai', 2, 3),
(7, 'Sneha', 'Finance', 70000, 'Bangalore', 8, NULL),
(8, 'Vikram', 'HR', 35000, 'Pune', 1, 5),
(9, 'Meera', 'Marketing', 60000, 'Hyderabad', 6, NULL),
(10, 'Rohan', 'IT', 75000, 'Mumbai', 9, 3);


-- ============================================================
-- SECTION 01: SELECT, DISTINCT AND ALIASES
-- ============================================================


-- Q001: Retrieve all records from the Employees table.

SELECT *
FROM Employees;


-- Q002: Retrieve employee names and salaries.

SELECT name, salary
FROM Employees;


-- Q003: Retrieve all unique department names.

SELECT DISTINCT department
FROM Employees;


-- Q004: Display employee names and salaries using
-- meaningful column aliases.

SELECT name AS `Employee Name`,
       salary AS `Monthly Salary`
FROM Employees;


-- KEY CONCEPTS:
-- SELECT retrieves data from a table.
-- DISTINCT eliminates duplicate rows from the result.
-- AS assigns a temporary alias to a column or table.
-- In production queries, prefer explicit column names
-- instead of SELECT * when only specific columns are needed.


-- ============================================================
-- SECTION 02: WHERE AND FILTERING CONDITIONS
-- ============================================================


-- Q005: Retrieve employees earning more than 50000.

SELECT name, salary
FROM Employees
WHERE salary > 50000;


-- Q006: Retrieve IT employees earning more than 50000.

SELECT name, salary
FROM Employees
WHERE department = 'IT'
AND salary > 50000;


-- Q007: Retrieve employees belonging to HR or Finance.

-- Approach 1: Using OR

SELECT name, department
FROM Employees
WHERE department = 'HR'
OR department = 'Finance';


-- Approach 2: Using IN

SELECT name, department
FROM Employees
WHERE department IN ('HR', 'Finance');


-- Q008: Retrieve employees earning between 40000 and 60000.

-- Approach 1: Using BETWEEN

SELECT name, salary
FROM Employees
WHERE salary BETWEEN 40000 AND 60000;


-- Approach 2: Using comparison operators

SELECT name, salary
FROM Employees
WHERE salary >= 40000
AND salary <= 60000;


-- Q009: Retrieve employees who do not belong to IT or HR.

SELECT name, department
FROM Employees
WHERE department NOT IN ('IT', 'HR');


-- KEY CONCEPTS:
-- WHERE filters rows based on specified conditions.
-- AND requires all connected conditions to be true.
-- OR requires at least one condition to be true.
-- IN simplifies multiple equality comparisons.
-- BETWEEN includes both boundary values.
-- NOT IN excludes the specified values.
-- NULL values require special consideration with NOT IN.


-- ============================================================
-- SECTION 03: PATTERN MATCHING AND WILDCARDS
-- ============================================================


-- Q010: Retrieve employees whose names start with A.

SELECT name
FROM Employees
WHERE name LIKE 'A%';


-- Q011: Retrieve employees whose names end with N.

SELECT name
FROM Employees
WHERE name LIKE '%N';


-- Q012: Retrieve employees whose names contain exactly
-- five characters.

-- Approach 1: Using LIKE

SELECT name
FROM Employees
WHERE name LIKE '_____';


-- Approach 2: Using CHAR_LENGTH

SELECT name
FROM Employees
WHERE CHAR_LENGTH(name) = 5;


-- Q013: Retrieve employees whose names contain A.

SELECT name
FROM Employees
WHERE name LIKE '%A%';


-- KEY CONCEPTS:
-- % represents zero or more characters.
-- _ represents exactly one character.
-- CHAR_LENGTH returns the number of characters.
-- LENGTH returns the number of bytes in MySQL.
-- Case sensitivity of LIKE depends on the collation.


-- ============================================================
-- SECTION 04: COMPARISON AND LOGICAL OPERATORS
-- ============================================================


-- Q014: Retrieve employees whose salary is not 50000.

SELECT name, salary
FROM Employees
WHERE salary <> 50000;


-- Q015: Retrieve employees living in Bangalore or Mumbai.

-- Approach 1: Using OR

SELECT name, city
FROM Employees
WHERE city = 'Bangalore'
OR city = 'Mumbai';


-- Approach 2: Using IN

SELECT name, city
FROM Employees
WHERE city IN ('Bangalore', 'Mumbai');


-- Q016: Retrieve employees belonging to IT or earning
-- more than 60000.

SELECT name, salary
FROM Employees
WHERE department = 'IT'
OR salary > 60000;


-- Q017: Retrieve IT employees earning more than 50000
-- or employees belonging to HR.

SELECT name, salary
FROM Employees
WHERE (department = 'IT' AND salary > 50000)
OR department = 'HR';


-- KEY CONCEPTS:
-- Both <> and != represent inequality in MySQL.
-- AND has higher precedence than OR.
-- Parentheses improve readability and control the
-- grouping of logical conditions.


-- ============================================================
-- SECTION 05: HANDLING NULL VALUES
-- ============================================================


-- Q018: Retrieve employees who do not have a manager.

SELECT name, employee_id
FROM Employees
WHERE manager_id IS NULL;


-- Q019: Retrieve employees who have a manager.

SELECT name, employee_id
FROM Employees
WHERE manager_id IS NOT NULL;


-- KEY CONCEPTS:
-- NULL represents a missing or unknown value.
-- NULL is different from zero and an empty string.
-- IS NULL identifies missing values.
-- IS NOT NULL identifies non-NULL values.


-- ============================================================
-- SECTION 06: ORDER BY, LIMIT AND OFFSET
-- ============================================================


-- Q020: Retrieve employees sorted by salary from
-- highest to lowest.

SELECT name, salary
FROM Employees
ORDER BY salary DESC;


-- Q021: Sort employees by department in ascending order
-- and salary in descending order within each department.

SELECT name, department, salary
FROM Employees
ORDER BY department ASC, salary DESC;


-- Q022: Retrieve the three highest-paid employees.

SELECT name, salary
FROM Employees
ORDER BY salary DESC, employee_id ASC
LIMIT 3;


-- Q023: Retrieve the lowest-paid employee.

SELECT name, salary
FROM Employees
ORDER BY salary ASC, employee_id ASC
LIMIT 1;


-- Q024: Retrieve the second employee in descending
-- salary order.

SELECT name, salary
FROM Employees
ORDER BY salary DESC, employee_id ASC
LIMIT 1 OFFSET 1;


-- Q025: Retrieve the third and fourth employees
-- in descending salary order.

SELECT name, salary
FROM Employees
ORDER BY salary DESC, employee_id ASC
LIMIT 2 OFFSET 2;


-- KEY CONCEPTS:
-- ASC sorts values in ascending order.
-- DESC sorts values in descending order.
-- ASC is the default sorting direction.
-- LIMIT restricts the number of returned rows.
-- OFFSET skips a specified number of rows.
-- LIMIT and OFFSET are commonly used for pagination.
-- A unique secondary sorting column ensures
-- deterministic ordering when primary values are equal.


-- ============================================================
-- SECTION 07: SALARY-BASED INTERVIEW QUESTIONS
-- ============================================================


-- Q026: Retrieve the three lowest distinct salaries.

SELECT DISTINCT salary
FROM Employees
ORDER BY salary ASC
LIMIT 3;


-- Q027: Find the second-highest distinct salary.

-- Approach 1: Using DISTINCT, LIMIT and OFFSET

SELECT DISTINCT salary
FROM Employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;


-- Approach 2: Using MAX and a subquery

SELECT MAX(salary) AS second_highest_salary
FROM Employees
WHERE salary < (
    SELECT MAX(salary)
    FROM Employees
);


-- Q028: Find the third-highest distinct salary.

SELECT DISTINCT salary
FROM Employees
ORDER BY salary DESC
LIMIT 1 OFFSET 2;


-- INTERVIEW INSIGHTS:
-- DISTINCT prevents duplicate salaries from affecting
-- salary ranking.
--
-- Nth-highest distinct salary:
-- Sort distinct salaries in descending order.
-- Set LIMIT to 1.
-- Set OFFSET to N - 1.
--
-- Calculate the offset before writing the query.
--
-- When fewer than two distinct salaries exist,
-- the LIMIT approach returns no rows, whereas
-- the MAX subquery approach returns NULL.


-- ============================================================
-- SECTION 08: COMBINED FILTERING AND SORTING
-- ============================================================


-- Q029: Retrieve the two highest-paid IT employees.

SELECT name, salary
FROM Employees
WHERE department = 'IT'
ORDER BY salary DESC, employee_id ASC
LIMIT 2;


-- Q030: Retrieve the three lowest-paid employees
-- who do not belong to HR and have at least
-- two years of experience.

SELECT name, department, salary
FROM Employees
WHERE department <> 'HR'
AND experience >= 2
ORDER BY salary ASC, employee_id ASC
LIMIT 3;


-- Q031: Retrieve the two highest-paid employees
-- who have at least five years of experience
-- and do not live in Mumbai.

SELECT name, salary, experience
FROM Employees
WHERE experience >= 5
AND city <> 'Mumbai'
ORDER BY salary DESC, employee_id ASC
LIMIT 2;


-- Q032: Retrieve IT or Finance employees earning
-- between 50000 and 70000 who have a manager.
-- Sort the results by salary in descending order.

SELECT name, department, salary
FROM Employees
WHERE department IN ('IT', 'Finance')
AND salary BETWEEN 50000 AND 70000
AND manager_id IS NOT NULL
ORDER BY salary DESC;


-- Q033: Retrieve employees living in Bangalore or Mumbai
-- earning between 40000 and 65000 who do not have
-- a manager. Sort by salary in descending order.

-- Approach 1: Using IN

SELECT name, city, salary
FROM Employees
WHERE city IN ('Bangalore', 'Mumbai')
AND salary BETWEEN 40000 AND 65000
AND manager_id IS NULL
ORDER BY salary DESC;


-- Approach 2: Using OR with parentheses

SELECT name, city, salary
FROM Employees
WHERE (city = 'Bangalore' OR city = 'Mumbai')
AND salary BETWEEN 40000 AND 65000
AND manager_id IS NULL
ORDER BY salary DESC;


-- Q034: Retrieve IT or HR employees who have at least
-- three years of experience, earn between 40000 and
-- 75000, and have a manager assigned.
-- Sort the results by salary in descending order.

SELECT name, department, salary
FROM Employees
WHERE department IN ('IT', 'HR')
AND experience >= 3
AND salary BETWEEN 40000 AND 75000
AND manager_id IS NOT NULL
ORDER BY salary DESC;


-- ============================================================
-- SQL LOGICAL QUERY PROCESSING ORDER
-- ============================================================

-- 1. FROM
-- 2. WHERE
-- 3. GROUP BY
-- 4. HAVING
-- 5. SELECT
-- 6. DISTINCT
-- 7. ORDER BY
-- 8. LIMIT / OFFSET


-- ============================================================
-- SQL BEST PRACTICES
-- ============================================================

-- 1. Use meaningful table and column names.
-- 2. Maintain consistent SQL formatting.
-- 3. Prefer explicit column selection.
-- 4. Use single quotes for string literals.
-- 5. Use parentheses for complex logical conditions.
-- 6. Handle NULL values appropriately.
-- 7. Consider duplicate values in ranking queries.
-- 8. Use ORDER BY with LIMIT for meaningful results.
-- 9. Add a unique tie-breaker for deterministic sorting.
-- 10. Consider alternative approaches to interview problems.


-- ============================================================
-- DAY 01: LEARNING SUMMARY
-- ============================================================

-- Topics Covered:
--   SELECT and DISTINCT
--   Column Aliases
--   WHERE Clause
--   Comparison Operators
--   Logical Operators
--   IN and NOT IN
--   BETWEEN
--   LIKE and Wildcards
--   NULL Handling
--   ORDER BY
--   LIMIT and OFFSET
--   Distinct Salary Ranking
--   Combined Filtering and Sorting

-- Questions Completed : 34
-- Total Target        : 1000
-- Overall Progress    : 34/1000
-- Completion          : 3.4%
-- Remaining Questions : 966

-- Next Topic:
-- Aggregate Functions - COUNT, SUM, AVG, MIN, MAX

-- ============================================================
--                       END OF DAY 01
-- ============================================================
