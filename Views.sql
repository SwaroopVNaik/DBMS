USE LMS

CREATE VIEW  vw_StudentDetail
AS
SELECT S.FirstName,
T.FirstName AS MentorName, D.DeptName As DeptName from Students S
LEFT JOIN Departments D ON S.DeptId = D.DeptId
LEFT JOIN Teachers T ON S.MentorID = T.DeptId

SELECT * from vw_StudentDetail
Where FirstName = 'Rahul'

CREATE VIEW vw_getTeachersDetails
AS
SELECT FirstName + ' ' + LastName As TeacherName, Designation AS Occupation from Teachers

SELECT * from vw_getTeachersDetails


SELECT * from vw_StudentDetail


