CREATE TABLE #temp_Employee (
EmployeeID int,
JobTitle varchar(100),
Salary int
)

SELECT *
FROM #temp_Employee

INSERT INTO #temp_Employee
SELECT *
FROM EmployeeSalary


 INTO #temp_Employee
SELECT *INSERT INTO #temp_Employee VALUES (
'1001', 'HR', '45000'
)


DROP TABLE IF EXISTS #Temp_Employee2

CREATE TABLE #Temp_Employee2 (
JobTitle varchar(50),
EmployeesPerJob int,
AvgAge int,
AvgSalary int)

INSERT INTO #Temp_Employee2
SELECT JobTitle, Count(JobTitle), Avg(Age), AVG(salary)
FROM EmployeeDemographics 
JOIN EmployeeSalary
ON EmployeeDemographics.Age = EmployeeSalary.EmployeeID
GROUP BY JobTitle

