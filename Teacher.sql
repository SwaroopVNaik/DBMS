USE LMS;

-- sub query , inner join (HW Question 1)
SELECT FirstName + ' ' + LastName AS Teacher_Name , DeptId , AVG(Salary) OVER (PARTITION BY DeptId ORDER BY DeptId) AS AverageSalary from Teachers 

SELECT FirstName, Salary , Row_Number() OVER 
(ORDER BY Salary) from Teachers

SELECT FirstName, Salary , Rank() OVER 
(ORDER BY Salary) from Teachers


SELECT FirstName, Salary , Dense_Rank() OVER 
(PARTITION BY DeptId ORDER BY Salary ASC) from Teachers