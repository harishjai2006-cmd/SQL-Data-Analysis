-- PROJECT 3 : SQL DATA ANALYSIS

-- Step 1: Create Database
CREATE DATABASE CompanyDB;

-- Step 2: Use Database
USE CompanyDB;

-- Step 3: Create Employee Table
CREATE TABLE Employee (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Department VARCHAR(30),
    Salary DECIMAL(10,2),
    Age INT,
    City VARCHAR(30)
);

-- Step 4: Insert Records
INSERT INTO Employee VALUES
(101,'Rahul','IT',55000,25,'Chennai'),
(102,'Priya','HR',48000,27,'Madurai'),
(103,'Arun','IT',62000,30,'Coimbatore'),
(104,'Sneha','Sales',45000,24,'Trichy'),
(105,'Karthik','Finance',70000,32,'Salem'),
(106,'Anitha','HR',52000,28,'Chennai'),
(107,'Vijay','Sales',47000,26,'Erode'),
(108,'Meena','Finance',75000,35,'Madurai'),
(109,'Ajay','IT',58000,29,'Chennai'),
(110,'Divya','Marketing',50000,27,'Coimbatore');

-- Display all records
SELECT * FROM Employee;

-- Display Employee Name and Salary
SELECT Emp_Name, Salary FROM Employee;

-- Employees with Salary greater than 50000
SELECT * FROM Employee
WHERE Salary > 50000;

-- Employees from Chennai
SELECT * FROM Employee
WHERE City='Chennai';

-- Sort Salary in Descending Order
SELECT * FROM Employee
ORDER BY Salary DESC;

-- Count Employees
SELECT COUNT(*) AS Total_Employees
FROM Employee;

-- Total Salary
SELECT SUM(Salary) AS Total_Salary
FROM Employee;

-- Average Salary
SELECT AVG(Salary) AS Average_Salary
FROM Employee;

-- Maximum Salary
SELECT MAX(Salary) AS Highest_Salary
FROM Employee;

-- Minimum Salary
SELECT MIN(Salary) AS Lowest_Salary
FROM Employee;

-- Employees in each Department
SELECT Department, COUNT(*) AS Employee_Count
FROM Employee
GROUP BY Department;

-- Average Salary by Department
SELECT Department, AVG(Salary) AS Avg_Salary
FROM Employee
GROUP BY Department;

-- Departments with more than one employee
SELECT Department, COUNT(*) AS Employee_Count
FROM Employee
GROUP BY Department
HAVING COUNT(*) > 1;

-- Employees aged between 25 and 30
SELECT *
FROM Employee
WHERE Age BETWEEN 25 AND 30;

-- Employees whose name starts with 'A'
SELECT *
FROM Employee
WHERE Emp_Name LIKE 'A%';