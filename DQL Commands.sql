-- SELECT * FROM Students
-- SELECT * FROM Teachers

-- 1) The Princpal wants to see every depratment with all its details
SELECT * FROM Departments

-- 2) The Exam Cell needs firstname, lastname, and email of every Student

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
