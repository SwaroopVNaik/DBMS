USE LMS

CREATE TABLE DEPARTEMENTS
(
    Department_ID SMALLINT PRIMARY KEY,
    department_name VARCHAR(50)
);

CREATE TABLE EMPLOYEE
(
    EMP_ID SMALLINT PRIMARY KEY,
    Department_ID SMALLINT,
    EMP_NAME VARCHAR(50),

    FOREIGN KEY(Department_ID)
    REFERENCES DEPARTEMENTS(Department_ID)
);

CREATE TABLE PROJECT
(
    Project_ID SMALLINT,
    Project_Name VARCHAR(50)
);

-- Altering the table contents project - Id to not null
ALTER TABLE PROJECT
ALTER COLUMN Project_ID SMALLINT NOT NULL

-- setting project table attribute Project_ID to primary key
ALTER TABLE PROJECT
ADD CONSTRAINT PK_Project_ID PRIMARY KEY(Project_ID)

-- adding column
ALTER TABLE PROJECT
ADD EMP_ID SMALLINT 

ALTER TABLE PROJECT
ADD Department_ID SMALLINT

-- Making emp forign key
ALTER TABLE PROJECT
ADD FOREIGN KEY(EMP_ID) REFERENCES EMPLOYEE(EMP_ID)

ALTER TABLE EMPLOYEE
ADD Department_Name VARCHAR(50)

-- we hv to columns with unique candidate data we can convert it to primary key
ALTER TABLE DEPARTEMENTS
ADD UNIQUE(Department_Name)

ALTER TABLE EMPLOYEE
ADD FOREIGN KEY(department_name) REFERENCES DEPARTEMENTS(department_name)

ALTER TABLE DEPARTEMENTS ALTER COLUMN Department_Name VARCHAR(50)

-- inserting the values
INSERT INTO DEPARTEMENTS(Department_ID, department_name)
VALUES
(101, 'Research and Developement'),
(102, 'Sales and Markinting');

INSERT INTO DEPARTEMENTS(Department_ID, department_name)
VALUES
(103, 'Testing')

INSERT INTO EMPLOYEE(EMP_ID, Department_ID, EMP_NAME)
VALUES
(001, 101, 'Swaroop V Naik'),
(002, 102, 'Siddarth Naik');

INSERT INTO PROJECT(Project_ID, Project_Name, EMP_ID)
VALUES
(201, 'Pick My Garbage',001),
(202, 'jana Seva', 002);

-- Deleting the data
DELETE FROM DEPARTEMENTS
WHERE Department_ID = 103;

-- Upadating project
UPDATE PROJECT
SET Department_ID = 102 WHERE Project_ID = 201;

UPDATE PROJECT
SET Department_ID = 101 WHERE Project_ID = 202;

DROP TABLE PROJECT

SELECT * FROM DEPARTEMENTS
SELECT * FROM EMPLOYEE
-- SELECT * FROM PROJECT 

-- Creating clustred Index --> Important (Tree Structure)
CREATE TABLE TEACHERS 
(
    TEACHER_ID SMALLINT,
    TEACHER_NAME VARCHAR(50)
)

CREATE CLUSTERED INDEX index_teacherid
ON TEACHERS(TEACHER_ID);

SELECT * FROM TEACHERS

DROP TABLE TEACHERS
DROP TABLE DEPARTEMENTS


DROP TABLE IF EXISTS dbo.TEACHERS;

SELECT * FROM STUDENTS
SELECT * FROM DEPARTEMENTS
SELECT * FROM TEACHERS
