-- HR Analytics SQL Project

USE hr_analytics;

-- Total Employees
SELECT COUNT(*) AS Total_Employees
FROM employees;

-- Attrition Summary
SELECT Attrition,
COUNT(*) AS Employee_Count
FROM employees
GROUP BY Attrition;

-- Attrition Rate
SELECT
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)
*100.0/COUNT(*),
2
) AS Attrition_Rate
FROM employees;

-- Department Attrition Analysis
SELECT Department,
COUNT(*) AS Employees_Left
FROM employees
WHERE Attrition='Yes'
GROUP BY Department
ORDER BY Employees_Left DESC;

-- Job Role Attrition Analysis
SELECT JobRole,
COUNT(*) AS Employees_Left
FROM employees
WHERE Attrition='Yes'
GROUP BY JobRole
ORDER BY Employees_Left DESC;

-- Overtime Analysis
SELECT
OverTime,
COUNT(*) AS Total_Employees,
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS Employees_Left,
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
2
) AS Attrition_Rate
FROM employees
GROUP BY OverTime;

-- Gender Analysis
SELECT Gender,
COUNT(*) AS Employees_Left
FROM employees
WHERE Attrition='Yes'
GROUP BY Gender;

-- Salary Analysis
SELECT Attrition,
ROUND(AVG(MonthlyIncome),2) AS Avg_Salary
FROM employees
GROUP BY Attrition;
