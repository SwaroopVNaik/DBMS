/* =====================================================================
   04. ORDER BY
   Sort with ASC (default) / DESC, by one or more columns, by an alias, by a column not shown
   Class questions : 10 (Simple, Medium, Complex)
   Homework        : 20 (5 Simple, 10 Medium, 5 Complex)
   Write your query below each question.
   ===================================================================== */

USE LMS;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] Show all departments in alphabetical order of DeptName. Show DeptCode and DeptName.
--     Table: Departments

SELECT Deptcode , DeptName From Departments ORDER BY DeptName ASC

-- Q2. [Simple] Show the teachers from the highest salary to the lowest. Show FirstName, Designation and Salary.
--     Table: Teachers

SELECT FirstName, Designation, Salary From Teachers ORDER BY Salary DESC

-- Q3. [Simple] Show the students from Hubballi in alphabetical order of FirstName.
--     Show FirstName and LastName.
--     Table: Students

SELECT FirstName, LastName From Students Where City = 'Hubballi' ORDER BY FirstName ASC

-- Q4. [Simple] Show the teachers by JoiningDate, the earliest first. Show FirstName and JoiningDate.
--     Table: Teachers

SELECT FirstName, JoiningDate From Teachers 
ORDER BY JoiningDate ASC

-- Q5. [Medium] Show the students by department (DeptId), and inside each department by CGPA, highest first.
--     Show DeptId, FirstName and CGPA.
--     Table: Students

SELECT DeptId, FirstName, CGPA FROM Students ORDER BY  DeptId ASC , CGPA DESC

-- Q6. [Medium] Show the Active students of the 2025 batch sorted by LastName, then FirstName.
--     Table: Students

SELECT FirstName, LastName FROM Students WHERE AdmissionYear = 2025 AND Status = 'ACTIVE' ORDER BY LastName ASC , FirstName ASC 

-- Q7. [Medium] Show the teachers sorted by Designation A to Z, and inside each designation by
--     ExperienceYears, highest first. Show Designation, FirstName and ExperienceYears.
--     Table: Teachers

SELECT Designation, FirstName, ExperienceYears From Teachers ORDER BY Designation ASC, ExperienceYears DESC


-- Q8. [Complex] Show each teacher's FirstName and yearly salary (Salary x 12) in a column called AnnualSalary,
--     sorted by AnnualSalary, highest first. Use the alias in ORDER BY.
--     Table: Teachers

SELECT FirstName , Salary * 12 AS [AnnualSalary] From Teachers 
ORDER BY AnnualSalary DESC

-- Q9. [Complex] Sort all students by CGPA, lowest first. Why do the first-year students appear at the top?
--     Then change the query so that only students who have a CGPA are shown.
--     Table: Students

SELECT FirstName, LastName, CGPA FROM Students ORDER BY CGPA ASC

SELECT FirstName, LastName, CGPA FROM Students WHERE CGPA IS NOT NULL ORDER BY CGPA ASC

-- Q10. [Complex] Show only FirstName, LastName and City of students, sorted by State A to Z, then City A to Z,
--      then CGPA highest first. (State and CGPA are used for sorting but not shown.)
--      Table: Students

SELECT FirstName, LastName ,City from Students ORDER BY State ASC , City ASC, CGPA DESC

/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show the students sorted by LastName, A to Z. Show LastName and FirstName.
--      Table: Students



-- HW2. [Simple] Show the teachers sorted by ExperienceYears, highest first. Show FirstName and ExperienceYears.
--      Table: Teachers


-- HW3. [Simple] Show the departments sorted by EstablishedYear, the oldest first. Show DeptCode and EstablishedYear.
--      Table: Departments


-- HW4. [Simple] Show the Inactive students sorted by FirstName. Show FirstName, LastName and Status.
--      Table: Students


-- HW5. [Simple] Show the students from Belagavi sorted by CGPA, highest first. Show FirstName and CGPA.
--      Table: Students


-- HW6. [Medium] Show the students sorted by City, then FirstName. Show City and FirstName.
--      Table: Students


-- HW7. [Medium] Show the teachers sorted by DeptId, then Salary, highest first. Show DeptId, FirstName and Salary.
--      Table: Teachers


-- HW8. [Medium] Show the students sorted by AdmissionYear, newest batch first, then by StudentId.
--      Show StudentId, FirstName and AdmissionYear.
--      Table: Students


-- HW9. [Medium] Show the female students from Bengaluru sorted by CGPA, highest first. Show FirstName and CGPA.
--      Table: Students


-- HW10. [Medium] Show the students who have backlogs, sorted by Backlogs (most first), then CGPA (lowest first).
--       Show FirstName, Backlogs and CGPA.
--       Table: Students


-- HW11. [Medium] Show each teacher's full name in a column called TeacherName, sorted by TeacherName.
--       Use the alias in ORDER BY.
--       Table: Teachers


-- HW12. [Medium] Show the students sorted by AdmissionType, then FeesPaid, highest first.
--       Show AdmissionType, FirstName and FeesPaid.
--       Table: Students


-- HW13. [Medium] Show the teachers who joined after 2010, sorted by JoiningDate, newest first.
--       Show FirstName and JoiningDate.
--       Table: Teachers


-- HW14. [Medium] Show the departments sorted by Block, then DeptCode. Show Block and DeptCode.
--       Table: Departments


-- HW15. [Medium] Show the ISE students (DeptId 2) sorted by Gender, then FirstName. Show Gender and FirstName.
--       Table: Students


-- HW16. [Complex] Show each teacher's FirstName, Salary, and the salary after a 10% raise in a column called
--       NewSalary, sorted by NewSalary, highest first.
--       Table: Teachers


-- HW17. [Complex] Show the students from outside Karnataka sorted by State A to Z, then CGPA highest first,
--       then FirstName A to Z. Show State, FirstName and CGPA.
--       Table: Students


-- HW18. [Complex] Show only FirstName and City of students, sorted by DateOfBirth, the youngest first.
--       (DateOfBirth is used for sorting but not shown.)
--       Table: Students


-- HW19. [Complex] Show each student's FirstName, LastName and GraduationYear (AdmissionYear + 4),
--       sorted by GraduationYear, then LastName.
--       Table: Students


-- HW20. [Complex] Sort all students by CGPA, highest first. Where do the first-year students (no CGPA) appear now?
--       Compare with the lowest-first order. Show FirstName and CGPA.
--       Table: Students

