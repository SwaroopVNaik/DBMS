Use LMS;

-- SELECT * FROM Students
SELECT * FROM Teachers

-- 1) The Princpal wants to see every depratment with all its details
SELECT * FROM Departments

-- 2) The Exam Cell needs firstname, lastname, and email of every Student

SELECT FirstName, LastName, email from Students

-- If we have space we should do like this [fisrt name] if the col name has space.
SELECT firstname, LastName, Email FROM students  

-- 3) Hr wants a list of teachers with their firstname, lastname, desgination and salary
SELECT firstname, lastname, Designation, salary FROM teachers

-- 4) show each students full name in one coloumn called fullname 
-- with their city next to it

SELECT firstname + ' ' + lastname AS fullname, city from students

-- 5) The accounts team wants each studentsID, fees Paid, and the monthly amount 
-- (FeesPaid divided by 12) in a coloumn called monthly fees

SELECT FeesPaid / 12 AS MonthlyFess from Students

-- 6) Show Teachers with these coloumn 
-- heading : Teacher ID, [FIRST NAME], [Experiance in Years]

SELECT top 1 * from teachers

SELECT TeacherId AS [Teacher ID], FirstName AS [First Name], ExperienceYears AS [Experiance in Years] from teachers

-- Adding 91 to student table phone number
SELECT '+91' + ' '  + Phone AS [Phone Number] from Students

-- 7) The attendence register lists names as LastName , a comma then firstname (for example : sharma , rahul) show every students name this way in column called RegisterName 

SELECT firstname + ',' + lastname AS RegisterName from students

-- 8) -- Q8. [Complex] HR is planning a 10% raise. Show each teacher's FirstName, current Salary, the raise amount
--     in a column called Raise, and the salary after the raise in a column called NewSalary.
--     Table: Teachers

SELECT Firstname, salary AS [currentSalary], salary * 1.10 AS [Raise Salary] 
FROM Teachers;

-- Q9. [Complex] Every student needs an ID card code like STU-1001 (the text STU- followed by the StudentId).
--     Show StudentId, FirstName and the code in a column called IdCardCode.
--     First try it with + and read the error message. Then use CONCAT.
--     Table: Students

SELECT StudentId, FirstName, 'STU' + '-' + CAST(StudentId AS VARCHAR(20)) AS [IdCardCode] from Students

-- Q10. [Complex] The office wants a phone list of students in the form  Faizan: 6542606599.
--      Build it twice: once with + in a column called PhoneList1, and once with CONCAT
--      in a column called PhoneList2. Look at students who have no phone number.
--      What is different between the two columns, and why?
--      Table: Students

SELECT * from Students

SELECT '+91 ' + Phone AS PhoneList1 from Students -- this one shows one with NULL 

-- This one shows NULL values as Empty String 
SELECT CONCAT('+91 ' , Phone) AS PhoneList2 from Students


/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */


-- HW1. [Simple] Show every column of the Teachers table.
--      Table: Teachers
SELECT * FROM Teachers

-- HW2. [Simple] The transport office needs each student's FirstName, LastName, City and State.
--      Table: Students

SELECT FirstName, LastName, City, State From Students


-- HW3. [Simple] Show each department's DeptName and the Block it is located in.
--      Table: Departments

SELECT DeptName, Block FROM Departments


-- HW4. [Simple] Show each student's StudentId, FirstName, AdmissionYear and AdmissionType.
--      Table: Students

SELECT StudentId, FirstName, AdmissionYear , AdmissionType From Students


-- HW5. [Simple] Show each teacher's FirstName and Phone. Display the Phone column with the heading [Contact Number].
--      Table: Teachers

SELECT FirstName , Phone AS [Contact Number] From Students

-- HW6. [Medium] Fees are paid in two equal parts, one per semester. Show each student's FirstName, FeesPaid,
--      and the amount per semester in a column called FeesPerSemester.
--      Table: Students

SELECT FirstName, FeesPaid , FeesPaid / 2 AS [FeesPerSemester] From Students


-- HW7. [Medium] Show each teacher's FirstName, ExperienceYears, and their experience in months
--      in a column called ExperienceMonths.
--      Table: Teachers

SELECT FirstName, ExperienceYears , ExperienceYears * 12 AS [ExperienceMonths] from Teachers

-- HW8. [Medium] A BE degree takes 4 years. Show each student's FirstName, AdmissionYear, and the year
--      they are expected to graduate in a column called GraduationYear.
--      Table: Students

SELECT FirstName, AdmissionYear , AdmissionYear + 0004 AS GraduationYear from Students

-- HW9. [Medium] Show each teacher's full name (first name, a space, last name) in one column called
--      TeacherName, along with their Designation.
--      Table: Teachers

SELECT firstname + ' ' + lastname AS [TeacherName] , Designation from Teachers

-- HW10. [Medium] For the notice board, show every department in one column called Department,
--       in the form  CSE - Computer Science and Engineering.
--       Table: Departments

SELECT DeptCode + ' - ' + DeptName AS Department from Departments

-- HW11. [Medium] Show each student's FirstName and LastName, and one column called Location
--       in the form  Mysuru, Karnataka.
--       Table: Students

SELECT FirstName, LastName, State + ', ' + City AS Location from Students

-- HW12. [Medium] A month has 26 working days. Show each teacher's FirstName, monthly Salary, and the
--       salary per working day in a column called DailySalary.
--       Table: Teachers

SELECT FirstName, Salary, Salary / 360 AS DailySalary from Teachers

-- HW13. [Medium] House rent allowance (HRA) is 20% of the monthly salary. Show each teacher's FirstName,
--       Salary, the HRA amount in a column called HRA, and Salary plus HRA in a column called GrossSalary.
--       Table: Teachers

SELECT FirstName, Salary , Salary * 0.20 AS HRA, Salary + (Salary * 0.20) AS GrossSalary from Teachers

-- HW14. [Medium] Next year every student gets a 10% fee concession. Show each student's FirstName,
--       FeesPaid this year, and the fee after the concession in a column called NextYearFees.
--       Table: Students

SELECT FirstName, FeesPaid , FeesPaid - (FeesPaid * 0.10) AS NextYearFees from Students

-- HW15. [Medium] Show each student's FirstName, LastName and Email with the headings
--       [First Name], [Last Name] and [Email ID].
--       Table: Students

SELECT FirstName AS [First Name], LastName AS [Last Name], Email AS [Email ID] from Students

-- HW16. [Complex] Make an email "To" line for every teacher in the form
--       Lakshmi Iyer <lakshmi.iyer@faculty.example.edu>  in a column called EmailTo.
--       Table: Teachers

SELECT * from Teachers

SELECT FirstName + ' ' + LastName + ' ' + '<' + Email + '>' AS [EmailTo] from Teachers

-- HW17. [Complex] Convert CGPA to a percentage with the formula  (CGPA - 0.75) x 10.
--       Show each student's FirstName, CGPA and the result in a column called Percentage.
--       Why is Percentage empty (NULL) for some students?
--       Table: Students

SELECT FirstName, CGPA , (CGPA - 0.75) * 10 AS Percentage from Students

-- HW18. [Complex] Every teacher needs a staff code like T-101 (the text T- followed by the TeacherId).
--       Show TeacherId, FirstName and the code in a column called StaffCode.
--       Table: Teachers

SELECT TeacherId, FirstName, 'T-' + CAST(TeacherId as VARCHAR(20)) AS StaffCode from Teachers

-- HW19. [Complex] Write one sentence per teacher in a column called JoiningInfo, like:
--       Lakshmi Iyer joined on 2001-08-01
--       Table: Teachers

SELECT * from Teachers

SELECT FirstName + ' ' + LastName + ' Joined on ' + CAST(joiningDate AS VARCHAR(30)) AS JoiningInfo from Teachers 


-- HW20. [Complex] Make a one-line summary for every student in a column called Summary, like:
--       Faizan Gupta - 2023 batch - CGPA 8.42
--       (First-year students have no CGPA yet, so nothing will appear after the word CGPA for them.)
--       Table: Students

SELECT FirstName + ' ' + 
LastName + ' - ' + CAST(AdmissionYear AS VARCHAR(10)) + ' batch - CGPA ' + ISNUll(CAST(CGPA AS VARCHAR(5)), '') 
AS Summary from Students

SELECT * FROM Students 

UPDATE Students SET FirstName = 'SWAROOP' , LastName = 'V Naik' WHERE FirstName = 'Swaroop' AND LastName = 'Naik'

SELECT* FROM Students