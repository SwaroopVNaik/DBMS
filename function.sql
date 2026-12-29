create function fn_getStudentsDetailsById(

    @studentid SMALLINT

)
RETURNS TABLE 
AS 
RETURN(
    SELECT * from students 
    where StudentId = @studentid
)


create function fn_getSalaryAfterTAX(

    @TeacherId INT

)
RETURNS INT
AS 
BEGIN

    DECLARE @output AS INT
    SELECT @output = (Salary - (0.30 * Salary)) from Teachers
    Where TeacherId = @TeacherId

    RETURN @output
END