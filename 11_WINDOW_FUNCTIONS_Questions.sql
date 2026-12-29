/* =====================================================================
   11. WINDOW FUNCTIONS
   ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD,
   SUM / AVG / COUNT / MIN / MAX with OVER
   Class questions : 12 (5 Simple, 7 Medium)
   Homework        : 20 (10 Simple, 10 Medium)
   Write your query below each question.
   ===================================================================== */

USE LMS;
GO

/* ---------------------v ------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] Number the teachers in the order they joined the college, earliest first.
--     Show FirstName, JoiningDate and the number in a column called JoiningOrder. Use ROW_NUMBER.
--     Table: Teachers

SELECT FirstName, JoiningDate , 'Algo' + CAST(ROW_NUMBER() OVER (ORDER BY JoiningDate ASC) + 9 AS varchar) from Teachers

-- Q2. [Simple] Rank the teachers by experience, most experienced first. Use RANK.
--     Show FirstName, ExperienceYears and ExpRank.
--     What rank do Meena and Joseph get? What rank does the next teacher get?
--     Table: Teachers

SELECT FirstName, ExperienceYears , RANK() OVER (ORDER BY ExperienceYears DESC) AS ExpRank from Teachers

-- Q3. [Simple] Write the previous query again with DENSE_RANK, in a column called ExpDenseRank.
--     What rank does the teacher after Meena and Joseph get now? Why is it different?
--     Table: Teachers

SELECT FirstName, ExperienceYears , DENSE_RANK() OVER (ORDER BY ExperienceYears DESC) AS ExpRank from Teachers


-- Q4. [Simple] For each teacher, show FirstName, JoiningDate and the name of the teacher who joined
--     just before them (JoinedBefore). Who has NULL, and why?
--     Table: Teachers

SELECT FirstName, JoiningDate,
LAG(FirstName) OVER (ORDER BY JoiningDate ASC) AS JoinedBefore from Teachers

-- Q5. [Simple] Show every teacher's FirstName and Salary, with the average salary of all teachers
--     beside each one (OverallAvg). All 23 teachers must stay in the result.
--     Table: Teachers

SELECT FirstName, Salary , AVG(Salary) OVER () AS OverallAvg From Teachers ORDER BY Salary DESC

-- Q6. [Medium] Rank the teachers by salary inside their own department, highest first.
--     Show DeptId, FirstName, Salary and DeptRank. Leave out teachers with no department.
--     Table: Teachers

SELECT DeptId, FirstName, Salary ,  DENSE_RANK() OVER (PARTITION BY DeptId ORDER BY Salary DESC) AS DeptRank from Teachers WHERE DeptId IS NOT NULL

-- Q7. [Medium] Show DeptCode and EstablishedYear for all departments, oldest first, with ROW_NUMBER,
--     RANK and DENSE_RANK side by side (RowNum, Rnk, DenseRnk).
--     Three departments started in 1998. What does each function give EEE (1999)?
--     Table: Departments

SELECT * from Departments

SELECT DeptCode, EstablishedYear , 
ROW_NUMBER() OVER (ORDER BY EstablishedYear ASC) AS ROWNUMBER, 
RANK() OVER (ORDER BY EstablishedYear ASC) AS RANK,
DENSE_RANK() OVER (ORDER BY EstablishedYear ASC) AS DENSERANK
from Departments

-- Q8. [Medium] For the ECE teachers (DeptId 3), sorted by salary from highest to lowest, show FirstName,
--     Salary and the next lower salary (NextSalary). Use LEAD.
--     Table: Teachers

SELECT FirstName, Salary , LEAD(Salary) OVER(ORDER BY Salary DESC) AS NextSalary from Teachers WHERE DeptId = 3

-- Q9. [Medium] Take only the teachers whose Designation is 'Professor', highest salary first.
--     How much less does each one earn than the professor just above? Show FirstName, Salary and Gap.
--     Table: Teachers

SELECT FirstName, Salary,LAG(Salary) OVER (ORDER BY Salary DESC) - Salary AS GAP  from Teachers WHERE Designation = 'Professor'

-- Q10. [Medium] Show each teacher's FirstName, DeptId, Salary and the total salary of their department
--      (DeptTotal). Leave out teachers with no department.
--      Why can't GROUP BY DeptId give this result on its own?
--      Table: Teachers



-- Q11. [Medium] For the ME teachers (DeptId 5), show FirstName, JoiningDate, Salary and a running total
--      of salary in joining order (RunningTotal).
--      Table: Teachers

-- sum(Salary) OVER() OverallSalary --> it will calculate complete sum.

SELECT FirstName, JoiningDate , Salary ,
sum(Salary) OVER(ORDER BY JoiningDate ASC) RunningTotal
From Teachers WHERE DeptId = 5

-- Q12. [Medium] Which teachers have the 3rd-highest experience? Show FirstName and ExperienceYears.
--      Use DENSE_RANK inside a CTE. Two teachers should appear.
--      What goes wrong if you use ROW_NUMBER instead?
--      Table: Teachers

-- CTE -> COMMON TABLE EXPRESSION : 

WITH TEACHER_exp AS(
SELECT FirstName, ExperienceYears,
DENSE_RANK() OVER(ORDER BY ExperienceYears DESC) AS
RANK_BY_Exp
from Teachers)
SELECT * From TEACHER_exp WHERE RANK_BY_Exp = 3;

/* ---------------------------------------------------------------------
   COMPLEX QUESTIONS
   --------------------------------------------------------------------- */

-- C1. [Complex] Show the teachers with the top 2 salaries in each department, with the department's code.
--     If two teachers tie, both must appear. Show DeptCode, FirstName, Salary and SalaryRank.
--     Why does DS show only one teacher?
--     Tables: Departments, Teachers



-- C2. [Complex] In joining order, when did the college go the longest without hiring a teacher?
--     Show the FirstName and JoiningDate of the teacher who joined after that gap, the previous
--     teacher's JoiningDate (PrevDate) and the gap in days (GapDays).
--     (Hint: LAG first, then DATEDIFF, then pick the largest gap.)
--     Table: Teachers



-- C3. [Complex] Add up the salaries of all teachers in joining order. Which teacher's joining took the total
--     to 10,00,000 or more for the first time? Show only that one teacher: FirstName, JoiningDate,
--     Salary and RunningTotal.
--     Table: Teachers



-- C4. [Complex] For each department, show DeptId, its total teacher salary (DeptTotal), its rank by that total
--     (TotalRank, highest first) and its share of all departments' salaries (SharePercent).
--     Use GROUP BY and window functions in the same query. Leave out teachers with no department.
--     Two departments have the same total. Which ones?
--     Table: Teachers



-- C5. [Complex] In joining order, compare each teacher's salary with the average salary of the 2 teachers who
--     joined just before them (not including their own salary). Show FirstName, JoiningDate, Salary and
--     Prev2Avg, only for teachers who earn more than that average.
--     (Hint: the frame must stop at the row before the current one.)
--     Table: Teachers
/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Give every student a serial number in alphabetical order of FirstName, then LastName,
--      then StudentId. Show SerialNo, FirstName and LastName.
--      Table: Students



-- HW2. [Simple] Rank the students by CGPA, highest first, using RANK. Show FirstName, CGPA and CgpaRank.
--      Leave out students with no CGPA.
--      Table: Students



-- HW3. [Simple] Rank all teachers by salary, highest first, using DENSE_RANK.
--      Show FirstName, Salary and SalaryRank. Which two teachers share a rank?
--      Table: Teachers



-- HW4. [Simple] Number the Assistant Professors from most to least experienced. If two have the same
--      experience, the lower TeacherId comes first. Show FirstName, ExperienceYears and RowNum.
--      Table: Teachers



-- HW5. [Simple] Sort the teachers by salary, lowest first. Show FirstName, Salary and the salary of the
--      teacher just before them in that order (PrevSalary).
--      Table: Teachers



-- HW6. [Simple] For each teacher, show FirstName, JoiningDate and the name of the teacher who joined
--      just after them (JoinedAfter). Use LEAD.
--      Table: Teachers



-- HW7. [Simple] Sort the departments by EstablishedYear, then DeptId. Show DeptCode, EstablishedYear and
--      the DeptCode of the next department in that order (NextDept).
--      Table: Departments



-- HW8. [Simple] Show each teacher's FirstName and Salary, with the highest salary in the college
--      beside each one (HighestSalary).
--      Table: Teachers



-- HW9. [Simple] Show each student's FirstName and City, and how many students come from the same city
--      (CityCount). Every student must stay in the result.
--      Table: Students



-- HW10. [Simple] Show each student's FirstName and FeesPaid, with the total fees paid by all students
--       beside each one (TotalFees).
--       Table: Students



-- HW11. [Medium] Number the students inside each department by CGPA, highest first. If two have the same
--       CGPA, the lower StudentId comes first. Show DeptId, FirstName, CGPA and RowNum.
--       Leave out students with no CGPA. What happens to RowNum when the department changes?
--       Table: Students



-- HW12. [Medium] Rank the teachers by salary inside each Designation, highest first.
--       Show Designation, FirstName, Salary and DesigRank.
--       Table: Teachers



-- HW13. [Medium] Show each teacher's FirstName, DeptId and Salary, with the lowest and highest salary of
--       their department (DeptMin, DeptMax). Leave out teachers with no department.
--       Table: Teachers



-- HW14. [Medium] Show each student's FirstName, DeptId, CGPA and how far their CGPA is from their
--       department's average (DiffFromDeptAvg). Leave out students with no CGPA.
--       What does a negative number mean?
--       Table: Students



-- HW15. [Medium] For the ISE teachers (DeptId 2) in joining order, show FirstName, JoiningDate, Salary and
--       the salary of the teacher who joined before them (PrevSalary).
--       Show 0 instead of NULL, using the third argument of LAG.
--       Table: Teachers



-- HW16. [Medium] For each teacher, show DeptId, FirstName, JoiningDate and the name of the teacher who
--       joined the SAME department just before them (PrevInDept). Leave out teachers with no
--       department. How many NULLs do you get, and why?
--       Table: Teachers



-- HW17. [Medium] Sort the Professors by experience, highest first. Show FirstName,
--       ExperienceYears and how many more years each one has than the next person (ExtraYears).
--       Use LEAD. Who shows 0, and why?
--       Table: Teachers



-- HW18. [Medium] For the Civil students (DeptId 6), show StudentId, FirstName, FeesPaid and a running total
--       of fees in StudentId order (RunningFees). What does the last row tell you?
--       Table: Students



-- HW19. [Medium] This query should show the 5 highest-paid teachers, but it gives an error. Why?
--           SELECT FirstName, Salary FROM Teachers
--           WHERE ROW_NUMBER() OVER (ORDER BY Salary DESC) <= 5;
--       Fix it with a CTE.
--       Table: Teachers



-- HW20. [Medium] Who joined each department most recently? Show DeptId, FirstName and JoiningDate, one
--       teacher per department. Use ROW_NUMBER inside a CTE. Leave out teachers with no department.
--       Table: Teachers
