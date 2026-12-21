/* =====================================================================
   06. TOP
   TOP n, TOP n PERCENT, WITH TIES, OFFSET ... FETCH. Always use ORDER BY with them
   Class questions : 10 (Simple, Medium, Complex)
   Homework        : 20 (5 Simple, 10 Medium, 5 Complex)
   Write your query below each question.
   ===================================================================== */

USE LMS;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] Show the 5 highest-paid teachers. Show FirstName, Designation and Salary.
--     Table: Teachers

SELECT top 5 FirstName, Designation , Salary from Teachers ORDER BY Salary DESC


-- Q2. [Simple] Show the 3 oldest departments. Show DeptCode and EstablishedYear.
--     Table: Departments

SELECT top 3 DeptCode , EstablishedYear from Departments ORDER BY EstablishedYear ASC

-- Q3. [Simple] Show the first 10 students by StudentId. Show StudentId and FirstName.
--     Table: Students


-- Q4. [Simple] Show the 3 teachers who joined most recently. Show FirstName and JoiningDate.
--     Table: Teachers


-- Q5. [Medium] Show the top 3 ECE students (DeptId 3) by CGPA. Show FirstName and CGPA.
--     Table: Students


-- Q6. [Medium] Show the 5 youngest female students. Show FirstName and DateOfBirth.
--     Table: Students


-- Q7. [Medium] Show the 5 lowest CGPAs. Leave out students who don't have a CGPA yet.
--     Show FirstName and CGPA.
--     Table: Students


-- Q8. [Complex] Show the top 3 most experienced teachers. Two teachers share 3rd place:
--     change the query so that both of them appear. Show FirstName and ExperienceYears.
--     Table: Teachers


-- Q9. [Complex] Show the top 20 percent of teachers by Salary. There are 23 teachers.
--     How many rows come back, and why? Show FirstName and Salary.
--     Table: Teachers


-- Q10. [Complex] Show the teacher with the SECOND-highest salary, without using TOP 2.
--      Hint: OFFSET ... FETCH. Show FirstName and Salary.
--      Table: Teachers



/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show the 2 lowest-paid teachers. Show FirstName and Salary.
--      Table: Teachers


-- HW2. [Simple] Show the top 4 students by CGPA. Show FirstName and CGPA.
--      Table: Students


-- HW3. [Simple] Show the 2 newest departments. Show DeptCode and EstablishedYear.
--      Table: Departments


-- HW4. [Simple] Show the single most experienced teacher. Show FirstName and ExperienceYears.
--      Table: Teachers


-- HW5. [Simple] Show the 5 oldest students (earliest DateOfBirth). Show FirstName and DateOfBirth.
--      Table: Students


-- HW6. [Medium] Show the top 3 Active AIML students (DeptId 7) by CGPA. Show FirstName and CGPA.
--      Table: Students


-- HW7. [Medium] Show the 3 Inactive students with the highest CGPA. Show FirstName and CGPA.
--      Table: Students


-- HW8. [Medium] Show the 3 highest-paid Assistant Professors. Show FirstName and Salary.
--      Table: Teachers


-- HW9. [Medium] Show the 5 students of the 2024 batch with the lowest CGPA. Show FirstName and CGPA.
--      Table: Students


-- HW10. [Medium] Show the 2 most experienced CSE teachers (DeptId 1). Show FirstName and ExperienceYears.
--       Table: Teachers


-- HW11. [Medium] Show the top 5 students from outside Karnataka by CGPA. Show FirstName, State and CGPA.
--       Table: Students


-- HW12. [Medium] Show the top 5 students by CGPA, including anyone tied with 5th place.
--       Show FirstName and CGPA.
--       Table: Students


-- HW13. [Medium] Show the 3 teachers with the least experience. Show FirstName and ExperienceYears.
--       Table: Teachers


-- HW14. [Medium] Show the top 8 CET students by CGPA. Show FirstName and CGPA.
--       Table: Students


-- HW15. [Medium] Show the 3 most recently joined Associate Professors. Show FirstName and JoiningDate.
--       Table: Teachers


-- HW16. [Complex] Show the teacher with the 3rd-highest salary using OFFSET ... FETCH. Show FirstName and Salary.
--       Table: Teachers


-- HW17. [Complex] The results page shows 10 students per page, ranked by CGPA, highest first. Show page 2
--       (ranks 11 to 20). If two students have the same CGPA, show the lower StudentId first.
--       Show StudentId, FirstName and CGPA.
--       Table: Students


-- HW18. [Complex] Many students paid the same fee. Show the second-highest DIFFERENT fee amount.
--       Hint: DISTINCT with OFFSET ... FETCH. Show FeesPaid.
--       Table: Students


-- HW19. [Complex] From the list of different student cities, show the first 3 in alphabetical order.
--       Table: Students


-- HW20. [Complex] The CSE department (DeptId 1) gives an award to its top 3 students by CGPA. If students are
--       tied for 3rd place, all of them get the award. Show FirstName and CGPA of the award winners.
--       Table: Students
