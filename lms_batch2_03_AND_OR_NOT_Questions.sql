/* =====================================================================
   03. AND, OR, NOT
   Combine conditions. AND = all true, OR = any true, NOT = opposite. Use brackets when you mix AND with OR
   Class questions : 10 (Simple, Medium, Complex)
   Homework        : 20 (5 Simple, 10 Medium, 5 Complex)
   Write your query below each question.
   ===================================================================== */

USE LMS;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] Hostel allocation: show the female students from Bengaluru.
--     Show FirstName, LastName and City.
--     Table: Students

SELECT FirstName, LastName, City FROM Students WHERE Gender = 'F'

-- Q2. [Simple] Show the students from Kolkata or Delhi. Show FirstName, LastName and City.
--     Table: Students

SELECT FirstName, LastName, City From Students WHERE City IN ('Kolkata', 'Delhi')

-- Q3. [Simple] Show the teachers who are not Assistant Professors. Use NOT.
--     Show FirstName, LastName and Designation.
--     Table: Teachers

SELECT * from Teachers

SELECT FirstName, LastName, Designation From Teachers WHERE Designation NOT IN ('Assistant Professor')

-- Q4. [Simple] Show the first-year students (2026 batch) who are Active. Show FirstName, LastName and Status.
--     Table: Students

SELECT FirstName, LASTNAME, Status from Students WHERE Status = 'Active'

-- Q5. [Medium] The placement cell wants final-year students (2023 batch) who are Active, have 0 backlogs
--     and a CGPA of 7.5 or more. Show FirstName, LastName and CGPA.
--     Table: Students

SELECT FIRSTNAME, LASTNAME, CGPA FROM Students WHERE Status = 'ACTIVE' AND CGPA >= 7.5 AND Backlogs = 0 AND AdmissionYear = 2023

-- Q6. [Medium] Show the teachers who are Professors OR have more than 15 years of experience.
--     Show FirstName, Designation and ExperienceYears.
--     Table: Teachers

SELECT FirstName, Designation, ExperienceYears From Teachers WHERE ExperienceYears > 15 OR  Designation = 'Professor'



-- Q7. [Medium] Show the students who are from neither Bengaluru nor Mysuru. Show FirstName, LastName and City.
--     Table: Students
SELECT * FROM Students
SELECT FirstName, LastName, City FROM Students WHERE City NOT IN ('Bengaluru') AND City NOT IN ('Mysuru')

SELECT FirstName, LastName, City FROM Students WHERE City != 'Bengaluru' AND City != 'Mysuru'

-- Q8. [Complex] ECE (DeptId 3) and EEE (DeptId 4) want their students who have a CGPA below 6.5.
--     Show FirstName, DeptId and CGPA. Run it with and without brackets. Why are the results different?
--     Table: Students

SELECT FirstName, DeptId, CGPA FROM Students WHERE (CGPA < 6.5) AND (DeptId = 3 OR DeptId = 4)

-- Without Brackets SQL gives High Priporty to AND Operator

-- Q9. [Complex] Mentors must call two groups of students: everyone who is Inactive, and Active students
--     with 2 or more backlogs. Show FirstName, Status and Backlogs in one query.
--     Table: Students

SELECT FirstName, Status , Backlogs From Students 
WHERE (Status = 'Inactive') OR (Status = 'Active' AND Backlogs >= 2) 


-- Q10. [Complex] Show the students who are NOT (from Karnataka AND admitted through CET).
--      Write it once with NOT ( ... AND ... ), and once with OR and <>.
--      Check that both queries return the same number of rows.
--      Table: Students

SELECT * from Students

SELECT FirstName, State, AdmissionType from Students Where State NOT IN ('Karnataka') AND AdmissionType = 'CET'

SELECT FirstName, State, AdmissionType from Students Where State <> ('Karnataka') AND  AdmissionType = 'CET'

SELECT FirstName, State, AdmissionType From Students Where 
State <> ('Karnataka') OR  AdmissionType = 'CET'

/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show the male students in CSE (DeptId 1). Show FirstName and LastName.
--      Table: Students

SELECT FirstName, LASTNAME, DeptId From Students Where DeptId = '1'

-- HW2. [Simple] Show the teachers in Mechanical (DeptId 5) or Civil (DeptId 6). Show FirstName and DeptId.
--      Table: Teachers

SELECT FirstName, DeptId From Teachers Where DeptId = '5' OR DeptId = '6'

-- HW3. [Simple] Show the students who are not Inactive. Use NOT. Show FirstName, LastName and Status.
--      Table: Students

SELECT FirstName, LASTNAME, Status from Students Where Status NOT IN ('Inactive')

-- HW4. [Simple] Show the 2024 batch students from Chennai. Show FirstName, LastName and City.
--      Table: Students

SELECT FirstName, LastName, City, AdmissionYear From Students Where City = 'Chennai' AND AdmissionYear = 2024

-- HW5. [Simple] Show the departments in Block A or Block B. Show DeptCode and Block.
--      Table: Departments

SELECT * from Departments

SELECT DeptCode, Block From Departments Where Block = 'A' OR Block = 'B'

-- HW6. [Medium] Show the Active AIML students (DeptId 7) whose CGPA is above 8. Show FirstName and CGPA.
--      Table: Students

SELECT FirstName, CGPA From Students Where DeptId = '7' AND CGPA > 8

-- HW7. [Medium] Students who need extra classes: CGPA below 6 OR 3 or more backlogs.
--      Show FirstName, CGPA and Backlogs.
--      Table: Students

SELECT FIRSTNAME, CGPA, Backlogs From Students Where CGPA < 6 OR Backlogs >= 3


-- HW8. [Medium] Show the teachers who joined after 2015 and earn less than 1,00,000.
--      Show FirstName, JoiningDate and Salary.
--      Table: Teachers

SELECT FirstName, JoiningDate, Salary FROM Teachers Where Salary < 100000 AND JoiningDate > '2015-12-31'
-- HW9. [Medium] Show the students from Pune or Mumbai who came through COMEDK.
--      Show FirstName, City and AdmissionType. Think about brackets.
--      Table: Students


SELECT FirstName, City, AdmissionType From Students Where (City = 'Pune' OR City = 'Mumbai' ) AND (AdmissionType = 'COMEDK')

-- HW10. [Medium] Show the students who are not in CSE, ISE or AIML (DeptId 1, 2, 7). Use NOT IN.
--       Show FirstName and DeptId.
--       Table: Students

SELECT FirstName, DeptId From Students Where DeptId NOT IN (1, 2, 7)


-- HW11. [Medium] Show the students from Hyderabad whose first name does not start with A. Use NOT LIKE.
--       Table: Students

SELECT FirstName From Students Where FIRSTNAME NOT LIKE 'A%'

-- HW12. [Medium] The office is updating records: show the teachers who have no phone number OR no department.
--       Show FirstName, Phone and DeptId.
--       Table: Teachers

SELECT FIRSTNAME, Phone, DeptId From Teachers WHERE Phone IS NULL OR DeptId IS NULL

-- HW13. [Medium] Show the students whose CGPA is NOT between 6 and 9. Use NOT BETWEEN. Show FirstName and CGPA.
--       Table: Students

SELECT FirstName, CGPA From Students Where CGPA NOT BETWEEN 6 AND 9


-- HW14. [Medium] Show the female teachers who are Professors or Associate Professors.
--       Show FirstName and Designation. Think about brackets.
--       Table: Teachers

SELECT * FROM Teachers
SELECT FIRSTNAME , Designation From Teachers WHERE (Gender = 'F') AND (Designation = 'Professor' OR Designation = 'Associate Professor')


-- HW15. [Medium] Show the students from outside Karnataka who paid more than 2,00,000 this year.
--       Show FirstName, State and FeesPaid.
--       Table: Students

SELECT FIRSTNAME, STATE, FeesPaid FROM Students WHERE State <> ('Karnataka') AND FeesPaid > 200000


-- HW16. [Complex] Scholarship shortlist: Active students of the 2024 or 2025 batch with a CGPA of 9 or more
--       and 0 backlogs. Show FirstName, AdmissionYear and CGPA.
--       Table: Students

SELECT AdmissionType FROM Students
SELECT FIRSTNAME, AdmissionYear, CGPA FROM Students WHERE (AdmissionYear = 2024 OR AdmissionYear = 2025) AND (CGPA >= 9) AND (Status = 'ACTIVE')

-- HW17. [Complex] Show the students from Karnataka, but not from Bengaluru, who were admitted through Management.
--       Show FirstName, City and AdmissionType.
--       Table: Students

SELECT FirstName, City , AdmissionType from Students Where (City <> 'Bengaluru') AND (AdmissionType = 'Management')

-- HW18. [Complex] Show the teachers who are not Professors, live in Bengaluru or Mangaluru,
--       and earn more than 75,000. Show FirstName, City, Designation and Salary.
--       Table: Teachers

SELECT FirstName, City, Designation, Salary From Teachers Where Designation <> 'Professor' AND (City = 'Bengaluru' OR City = 'Mangaluru') AND Salary > 75000

-- HW19. [Complex] Show the students who are either from Tamil Nadu with a CGPA above 8, or from Telangana
--       with a CGPA above 7. Show FirstName, State and CGPA.
--       Table: Students

SELECT FirstName, State, CGPA From Students Where (State = 'Tamil Nadu' AND CGPA > 8) OR (State = 'Telangana' AND CGPA > 7)

-- HW20. [Complex] Show the students who do NOT have a CGPA above 8. Why are the 30 first-year students
--       missing from your result? Change the query so that they appear too.
--       Table: Students

SELECT FirstName, CGPA From Students Where CGPA > 8 OR CGPA IS NULL