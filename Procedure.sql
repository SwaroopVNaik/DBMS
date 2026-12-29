USE LMS

CREATE PROCEDURE sp_InsertStudents
(
    @DeptID int, 
    @DeptCode VARCHAR(10),
    @DeptName VARCHAR(60),
    @Block char(1),
    @EstablishedYear SMALLINT
)
AS
BEGIN
INSERT INTO Departments
VALUES(@DeptID,  @DeptCode, @DeptName, @Block, @EstablishedYear)
END

ALTER PROCEDURE sp_InsertStudents
(
    @DeptID int, 
    @DeptCode VARCHAR(10),
    @DeptName VARCHAR(60),
    @Block char(1),
    @EstablishedYear SMALLINT
)
AS
BEGIN

INSERT INTO Departments
VALUES(@DeptID,  @DeptCode, @DeptName, @Block, @EstablishedYear)

SELECT * from Departments

END


-- SELECT * from Departments
