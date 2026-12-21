SELECT * FROM Students

-- Scalar Function 
-- LEN() Inbuilt Function
-- UPPER() InBuiltFunction

SELECT FirstName, LEN(FirstName) AS Length_OF_Name, UPPER(FirstName) AS UPPER_NAMES, LOWER(FirstName) AS LOWER_NAMES from Students

SELECT FirstName, LEN(FirstName) AS Length_OF_Name, UPPER('svn') AS UPPER_NAMES, LOWER('Swaroop') AS LOWER_NAMES from Students