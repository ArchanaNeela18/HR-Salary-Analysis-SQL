# Employee Salary & HR Analysis using SQL

## Project Overview
Analyzed employee salary data for a company using SQL (MySQL) to answer HR questions like total salary payout, department-wise average salary, highest paid employees, and manager hierarchy. This project demonstrates HR analytics skills used by SQL Developers and Data Analysts.

## Business Problem
An HR Manager in Hyderabad wants to know:
1. How much total salary is the company paying per month?
2. Which department has the highest average salary?
3. Who are the highest paid employees?
4. What is the 2nd highest salary in the company?
5. Who reports to whom? Who has no manager?

Solution: I designed a relational database with Departments and Employees tables and wrote 15 SQL queries to generate HR reports.

## Database Design

### 1. departments Table
- dept_id (INT, PRIMARY KEY) - Unique ID for department
- dept_name (VARCHAR 50) - IT, HR, Finance, Sales
- location (VARCHAR 50) - Hyderabad, Mumbai

### 2. employees Table
- emp_id (INT, PRIMARY KEY) - Unique ID for employee
- name (VARCHAR 50) - Employee Name
- dept_id (INT, FOREIGN KEY) - Links to departments table
- salary (INT) - Monthly salary in Rs
- joining_date (DATE) - Date of joining
- manager_id (INT) - Self-reference, who is the manager

Relationship: One Department has Many Employees (1-to-Many). One Manager manages Many Employees (Self-Join).

Dataset Size: 4 Departments, 10 Employees

## Key Business Insights

Total Salary Payout: Rs 4,32,000 per month - Total company spends on salaries
Total Employees: 10 Employees
Highest Average Salary Department: IT Department - IT pays the most on average
Highest Salary: Rs 60,000 - Sai and Manu (IT Department)
2nd Highest Salary: Rs 50,000 - Archana (IT Department)
Employees Earning Above Average: Sai, Manu, Archana, Rahul - Top performers
Top-Level Employees (No Manager): Archana, Priya, Anitha, Vamshi - Department Heads
Lowest Salary Department: Sales - Average salary is lowest, needs review

My Recommendation as Analyst: IT department is the highest cost department. Company should review Sales department salaries to improve retention, as they have the lowest average salary.

## SQL Concepts Demonstrated

- Basic: SELECT, WHERE, ORDER BY, LIMIT
- Joins: INNER JOIN, LEFT JOIN, SELF-JOIN (Employee-Manager)
- Aggregation: SUM(), COUNT(), AVG(), MAX(), GROUP BY, HAVING
- Advanced: Subquery, DISTINCT, Window Function RANK(), IS NULL
- Database Design: Primary Key, Foreign Key, Self-Referencing Key

## Files in this Repository

- hr_project.sql - Complete code: Table Creation + Data + 15 Analysis Queries
- README.md - Project Documentation (This file)

## How to Run This Project

1. Go to dbfiddle.uk
2. Select MySQL 8.0
3. Copy-paste entire code from hr_project.sql
4. Click RUN

OR use MySQL Workbench - Create schema hr_db and run the file.

## Future Improvements

1. Add month-wise joining trend
2. Find employees who joined in last 1 year
3. Calculate yearly bonus (10 percent of salary)
4. Power BI Dashboard for HR Head

## Tools Used
- SQL, MySQL 8.0
- DB Fiddle, GitHub, VS Code

## Author
Archana Neela
B.Tech IT, Anurag University, Hyderabad | CGPA: 8.52
Skills: SQL, MySQL, Python, C, Java, DBMS
Looking for: SQL Developer / Data Analyst Role in Hyderabad (4-5 LPA)
Email: archananeela18@gmail.com
