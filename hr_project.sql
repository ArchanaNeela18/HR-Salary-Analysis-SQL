-- =================================================
-- PROJECT 2: Employee Salary & HR Analysis using SQL
-- Author: Archana Neela | B.Tech IT, Anurag University
-- Database: MySQL 8.0
-- Total Salary Payout: Rs 4,32,000 per month
-- =================================================

-- PART 1: CREATE TABLES
CREATE TABLE departments (
  dept_id INT PRIMARY KEY,
  dept_name VARCHAR(50),
  location VARCHAR(50)
);

CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  name VARCHAR(50),
  dept_id INT,
  salary INT,
  joining_date DATE,
  manager_id INT,
  FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- PART 2: INSERT DATA
INSERT INTO departments VALUES
(1, 'IT', 'Hyderabad'),
(2, 'HR', 'Hyderabad'),
(3, 'Finance', 'Mumbai'),
(4, 'Sales', 'Hyderabad');

INSERT INTO employees VALUES
(101, 'Archana', 1, 50000, '2024-06-01', NULL),
(102, 'Rahul', 1, 45000, '2024-07-15', 101),
(103, 'Priya', 2, 35000, '2023-01-10', NULL),
(104, 'Sai', 1, 60000, '2022-05-20', 101),
(105, 'Anitha', 3, 40000, '2023-11-01', NULL),
(106, 'Vamshi', 4, 30000, '2025-02-01', NULL),
(107, 'Kiran', 4, 32000, '2025-03-10', 106),
(108, 'Divya', 2, 38000, '2024-09-05', 103),
(109, 'Manu', 1, 60000, '2021-08-12', 101),
(110, 'Sneha', 3, 42000, '2024-04-18', 105);

-- PART 3: 15 ANALYSIS QUERIES

-- Q1: Show all employees
SELECT * FROM employees;

-- Q2: Employees with salary > 40000
SELECT * FROM employees WHERE salary > 40000;

-- Q3: Employees sorted by salary highest first
SELECT * FROM employees ORDER BY salary DESC;

-- Q4: Total number of employees
SELECT COUNT(*) AS total_employees FROM employees;

-- Q5: Employees in IT department
SELECT * FROM employees WHERE dept_id = 1;

-- Q6: Employee + Department name (JOIN)
SELECT e.name, d.dept_name, e.salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;

-- Q7: Average salary in each department
SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
ORDER BY avg_salary DESC;

-- Q8: Total salary company pays per month
SELECT SUM(salary) AS total_salary_payout FROM employees;

-- Q9: Count employees in each department
SELECT d.dept_name, COUNT(e.emp_id) AS total_emp
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- Q10: Highest salary in each department
SELECT d.dept_name, MAX(e.salary) AS max_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

-- Q11: 2nd Highest Salary in company
SELECT DISTINCT salary FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;

-- Q12: Employees who earn more than average salary
SELECT name, salary FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Q13: Employee + Manager Name (SELF-JOIN)
SELECT e.name AS employee, m.name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;

-- Q14: Employees who have NO manager
SELECT name, salary FROM employees
WHERE manager_id IS NULL;

-- Q15: Rank employees by salary (Window Function)
SELECT name, dept_id, salary,
RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;
