/* =====================================================================
   02. WHERE
   One condition per query: =  <>  >  <  >=  <=  BETWEEN  IN  LIKE  IS NULL  IS NOT NULL
   Class questions : 10 (Simple, Medium, Complex)
   Homework        : 20 (5 Simple, 10 Medium, 5 Complex)
   Write your query below each question.
   ===================================================================== */

USE LMS;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] The Chennai alumni association wants a list of students from Chennai.
--     Show FirstName, LastName and City.
--     Table: Students

SELECT Firstname, Lastname, City FROM Students WHERE City = 'Chennai'

-- Q2. [Simple] The accounts office wants to call every Inactive student.
--     Show FirstName, LastName, Phone and Status.
--     Table: Students

SELECT FirstName, LastName, Phone , Status FROM Students Where Status = 'Inactive'

-- Q3. [Simple] Which departments are located in Block C? Show DeptCode and DeptName.
--     Table: Departments

SELECT DeptCode, DeptName From Departments WHERE Block = 'C'


-- Q4. [Simple] Show the teachers who have more than 20 years of experience.
--     Show FirstName, LastName and ExperienceYears.
--     Table: Teachers

SELECT FirstName, LastName, ExperienceYears From Teachers Where ExperienceYears > 20


-- Q5. [Medium] The scholarship committee looks at students with a CGPA from 9.0 to 9.5 (both included).
--     Show FirstName, LastName and CGPA. Use BETWEEN.
--     Table: Students

SELECT * From Students

SELECT FirstName, LastName, CGPA From Students WHERE CGPA >= 9.0 AND CGPA <= 9.5

SELECT FirstName, LastName, CGPA From Students WHERE CGPA BETWEEN 9 AND 9.5

-- Q6. [Medium] The parent meeting for Maharashtra and Kerala families is on the same day.
--     Show FirstName, LastName and State of students from these two states. Use IN.
--     Table: Students

SELECT FirstName, LastName, State From Students WHERE State BETWEEN 'Kerala' AND 'Maharashtra'


-- Q7. [Medium] Show the students whose email ID contains the word nair.
--     Show FirstName, LastName and Email.
--     Table: Students


SELECT FirstName, LastName, Email FROM Students WHERE Email LIKE '%nair%'


-- Q8. [Complex] Students without a phone number can't get SMS alerts. Show FirstName, LastName and Phone
--     for these students. Then try WHERE Phone = NULL. Why does it return no rows?
--     Table: Students

SELECT FirstName, LastName, Phone From Students Where Phone IS NULL


-- Q9. [Complex] The fee team wants students who pay more than 1,00,000 per semester (FeesPaid / 2).
--     Show FirstName, FeesPaid and the semester amount in a column called FeesPerSemester.
--     Can you use the alias FeesPerSemester in the WHERE clause? Try it.
--     Table: Students

SELECT FirstName, FeesPaid, FeesPaid / 2 AS [FeesPerSemester] From Students where FeesPaid / 2 > 100000

-- Q10. [Complex] Show the students whose first name has exactly 5 letters and starts with S
--      (for example: Sneha, Suhas). Show FirstName and LastName.
--      Table: Students

SELECT FirstName, LastName from Students Where FirstName Like 's____'

-- if give %s after s give any number of characters while printing the table 
-- and if we give __ it will give only the number of of charcters after s it only give those number or charcters with underscore ! 

/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show all students from Hyderabad.
--      Table: Students

SELECT * from Students Where City = 'Hyderabad'


-- HW2. [Simple] Show the FirstName, LastName and Designation of every Associate Professor.
--      Table: Teachers

SELECT FirstName, LastName, Designation from Teachers Where Designation = 'Associate Professor'

-- HW3. [Simple] Show the students admitted through the Management quota.
--      Show FirstName, LastName and AdmissionType.
--      Table: Students

SELECT FirstName, LastName, AdmissionType from Students Where AdmissionType = 'Management'

-- HW4. [Simple] Show the departments established after 2010. Show DeptCode, DeptName and EstablishedYear.
--      Table: Departments

SELECT EstablishedYear from Departments

SELECT DeptCode, DeptName, EstablishedYear from Departments Where [EstablishedYear] > 2010

-- HW5. [Simple] Show the FirstName, LastName and City of teachers who live in Kochi.
--      Table: Teachers

SELECT FirstName, LastName, City from Teachers WHERE City = 'Kochi'

-- HW6. [Medium] Show the students born before 1 June 2005. Show FirstName, LastName and DateOfBirth.
--      Table: Students

SELECT FirstName, LastName, DateOfBirth FROM Students WHERE [DateOfBirth] < '2005-06-01'

-- HW7. [Medium] Show the students whose CGPA is from 6 to 7 (both included). Show FirstName, LastName and CGPA.
--      Table: Students

SELECT FirstName, LastName, CGPA from Students WHERE CGPA >= 6 AND CGPA <= 7

-- HW8. [Medium] Show the teachers whose monthly salary is from 70,000 to 1,00,000 (both included).
--      Show FirstName, Designation and Salary.
--      Table: Teachers

SELECT FirstName, Designation, Salary from Teachers Where Salary >= 70000 AND Salary <= 100000

-- HW9. [Medium] The North Karnataka coordinator wants students from Hubballi, Belagavi or Mysuru.
--      Show FirstName, LastName and City. Use IN.
--      Table: Students

SELECT FirstName, LastName, City FROM Students WHERE City IN ('Hubballi', 'Belagavi', 'Mysuru')

-- HW10. [Medium] Show the teachers who are the Principal or Visiting Faculty. Use IN.
--       Show FirstName, LastName and Designation.
--       Table: Teachers

SELECT FirstName, LastName, Designation from Teachers WHERE Designation IN ('Principal', 'Visiting Faculty')

-- HW11. [Medium] Show the students whose last name starts with Sh (for example: Sharma, Shetty).
--       Show FirstName and LastName.
--       Table: Students

SELECT FirstName, LastName from Students

SELECT FirstName, LastName from Students WHERE LastName LIKE 'Sh%'

-- HW12. [Medium] Show the teachers whose first name ends with the letter a (for example: Meena, Divya).
--       Table: Teachers

SELECT FirstName From Students Where FirstName LIKE '%a'


-- HW13. [Medium] Some new students haven't been given a mentor yet. Show their FirstName, LastName and MentorId.
--       Table: Students

SELECT FirstName, LastName, MentorId From Students Where MentorId Is Null

-- HW14. [Medium] Show the teachers who don't belong to any department. Show FirstName, Designation and DeptId.
--       Table: Teachers

SELECT FirstName, Designation, DeptId From Teachers Where DeptId IS NULL

-- HW15. [Medium] Show the students who are from outside Karnataka. Use <>.
--       Show FirstName, LastName and State.
--       Table: Students

SELECT FirstName, LastName, State From Students Where State != 'Karnataka'

-- HW16. [Complex] Show the students who pay less than 5,000 a month (FeesPaid / 12).
--       Show FirstName, FeesPaid and the monthly amount in a column called MonthlyFee.
--       Table: Students

SELECT FirstName, FeesPaid, FeesPaid / 12 AS MonthlyFee  From Students WHERE FeesPaid / 12 < 5000

-- HW17. [Complex] Show the students whose first name has exactly 4 letters (for example: Riya, Isha).
--       Table: Students

SELECT FirstName From Students Where FirstName Like '____'

-- HW18. [Complex] HR wants to know which teachers would earn more than 2,00,000 a month after a 10% raise.
--       Show FirstName, Salary and the new salary in a column called NewSalary.
--       Table: Teachers

SELECT FirstName, Salary, Salary + (Salary * 0.10) As NewSalary FROM Teachers Where Salary + (Salary * 0.10) > 200000

-- HW19. [Complex] Show the students who will graduate in 2027 (AdmissionYear + 4).
--       Show FirstName, AdmissionYear and GraduationYear.
--       Table: Students


SELECT FirstName, AdmissionYear, AdmissionYear + 4 AS GraduationYear From Students Where AdmissionYear + 4 = 2027

-- HW20. [Complex] Show the students whose last name has a as the SECOND letter (for example: Patil, Nair).
--       Table: Students

SELECT LastName From Students Where LastName like '_a%'