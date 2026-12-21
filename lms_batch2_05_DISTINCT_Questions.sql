/* =====================================================================
   05. DISTINCT
   Show each value (or combination of values) only once. Works with WHERE and ORDER BY
   Class questions : 10 (Simple, Medium, Complex)
   Homework        : 20 (5 Simple, 10 Medium, 5 Complex)
   Write your query below each question.
   ===================================================================== */

USE LMS;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] Which cities do our students come from? Show each city once.
--     Table: Students

SELECT DISTINCT City From Students

-- Q2. [Simple] Which designations do our teachers have? Show each designation once.
--     Table: Teachers

SELECT DISTINCT Designation from Teachers

-- Q3. [Simple] In which blocks are the departments located? Show each block once.
--     Table: Departments

SELECT DISTINCT Block From Departments

-- Q4. [Simple] Which admission years do our students belong to? Show each year once.
--     Table: Students

SELECT DISTINCT AdmissionYear From Students

-- Q5. [Medium] Show each City with its State once, sorted by State, then City.
--     Table: Students

SELECT DISTINCT City, State From Students ORDER BY State ASC, City ASC

-- Q6. [Medium] Which cities do Inactive students come from? Show each city once, A to Z.
--     Table: Students

SELECT DISTINCT City from Students WHERE Status = 'Inactive' ORDER BY City ASC

-- Q7. [Medium] Which departments (DeptId) do teachers belong to? Show each DeptId once.
--     Why is there a NULL row?
--     Table: Teachers

-- Null is for principal he / she does not belong to any department the principal is head to everyone

SELECT DISTINCT DeptId from Teachers

-- Q8. [Complex] Do any two students have exactly the same full name? Compare the number of rows from
--     SELECT FirstName, LastName and from SELECT DISTINCT FirstName, LastName.
--     Table: Students

-- DOudt
SELECT Count(*) AS TotalRows From Students

SELECT Count(*) AS UniqueName
FROM 
(
   SELECT DISTINCT FirstName, LastName
   FROM Students
)AS TempTable

-- Q9. [Complex] Does every department that has students have both male and female students?
--     Use DISTINCT on DeptId and Gender, sorted by DeptId, to find out.
--     Table: Students

SELECT DISTINCT DeptId, Gender from Students ORDER BY DeptId ASC

-- Q10. [Complex] Show each student city once, A to Z. Then try SELECT DISTINCT City FROM Students ORDER BY CGPA.
--      Why does SQL Server give an error?
--      Table: Students


SELECT City From Students ORDER BY City ASC 
-- SELECT DISTINCT CITY FROM Students ORDER BY CGPA 

-- the table which we are trying to orderBy Must Appear Must be seleted since from is excuted first and 


/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Which states do our students come from? Show each state once.
--      Table: Students


-- HW2. [Simple] Which admission types have been used? Show each type once.
--      Table: Students


-- HW3. [Simple] Which cities do our teachers live in? Show each city once.
--      Table: Teachers


-- HW4. [Simple] What values does the Status column have? Show each value once.
--      Table: Students


-- HW5. [Simple] What numbers of backlogs do students have? Show each value once.
--      Table: Students


-- HW6. [Medium] Which cities do female students come from? Show each city once, A to Z.
--      Table: Students


-- HW7. [Medium] Which states do the 2026 batch students come from? Show each state once.
--      Table: Students


-- HW8. [Medium] Which designations earn more than 1,00,000 a month? Show each designation once.
--      Table: Teachers


-- HW9. [Medium] Show each combination of AdmissionType and Status once.
--      Table: Students


-- HW10. [Medium] Show the different first names of students that start with R, A to Z.
--       Table: Students


-- HW11. [Medium] Which cities do CSE students (DeptId 1) come from? Show each city once, A to Z.
--       Table: Students


-- HW12. [Medium] What different amounts have students paid as fees this year? Show each amount once, highest first.
--       Table: Students


-- HW13. [Medium] Show each ReportsTo value of teachers once. What does the NULL row mean?
--       Table: Teachers


-- HW14. [Medium] Show each combination of AdmissionYear and DeptId once, sorted by AdmissionYear, then DeptId.
--       Table: Students


-- HW15. [Medium] Show the different last names of teachers, A to Z.
--       Table: Teachers


-- HW16. [Complex] Which cities do Active students from outside Karnataka come from? Show each city once, A to Z.
--       Table: Students


-- HW17. [Complex] Which mentors (MentorId) have at least one Inactive student? Show each MentorId once, sorted.
--       Table: Students


-- HW18. [Complex] For students who have backlogs, show each combination of DeptId and AdmissionType once,
--       sorted by DeptId, then AdmissionType.
--       Table: Students


-- HW19. [Complex] Show each MentorId of students once. There are 19 mentors, so why do you get 20 rows?
--       Table: Students


-- HW20. [Complex] Show each combination of Designation and City for teachers once, sorted by Designation, then City.
--       Table: Teachers
