-- InSy2081 Lab 2 — Session 2.1: DDL and DML
-- Run connected to epsusis as epsuadmin with search_path registrar, public

DROP TABLE IF EXISTS student CASCADE;
DROP TABLE IF EXISTS instructor CASCADE;
DROP TABLE IF EXISTS department CASCADE;

CREATE TABLE department (
    DeptID CHAR(4) PRIMARY KEY,
    DeptName VARCHAR(60) NOT NULL,
    CollegeID CHAR(4) NOT NULL,
    Phone VARCHAR(10)
);
CREATE TABLE instructor (
    InstID INTEGER PRIMARY KEY,
    FirstName VARCHAR(30) NOT NULL,
    FatherName VARCHAR(30) NOT NULL,
    AcadRank VARCHAR(25) NOT NULL DEFAULT 'Lecturer',
    Email VARCHAR(60),
    DeptID CHAR(4) NOT NULL,
    HireDate DATE NOT NULL DEFAULT CURRENT_DATE,
    Salary NUMERIC(9,2)
);
CREATE TABLE student (
    StudID VARCHAR(12) PRIMARY KEY,
    FirstName VARCHAR(30) NOT NULL,
    FatherName VARCHAR(30) NOT NULL,
    GrandName VARCHAR(30) NOT NULL,
    Sex CHAR(1) NOT NULL,
    BirthDate DATE,
    Region VARCHAR(30),
    DeptID CHAR(4) NOT NULL,
    EntryYear SMALLINT NOT NULL
);

ALTER TABLE student ADD COLUMN Email VARCHAR(60);
ALTER TABLE student RENAME COLUMN EntryYear TO EntryYearEC;
COMMENT ON COLUMN student.EntryYearEC IS 'Entry year in the Ethiopian calendar';

CREATE TABLE practice (n INTEGER);
INSERT INTO practice VALUES (1), (2), (3);
TRUNCATE TABLE practice;
SELECT count(*) AS practice_rows_after_truncate FROM practice;
DROP TABLE practice;

INSERT INTO department VALUES
    ('INSY', 'Information Systems', 'CCDI', '0111239001'),
    ('COSC', 'Computer Science', 'CCDI', '0111239002'),
    ('PADM', 'Public Administration', 'CLGV', '0111239010');
INSERT INTO instructor (InstID, FirstName, FatherName, AcadRank, DeptID, HireDate, Salary)
    VALUES (101, 'Tesfaye', 'Bekele', 'Associate Professor', 'INSY', '2014-09-15', 28500);
INSERT INTO instructor (InstID, FirstName, FatherName, DeptID, Salary)
    VALUES (103, 'Kebede', 'Ayana', 'INSY', 18600);
INSERT INTO student (StudID, FirstName, FatherName, GrandName, Sex, BirthDate,
                     Region, DeptID, EntryYearEC) VALUES
  ('EPSU/0101/17','Abebe','Kebede','Tadesse','M','2006-03-14','Addis Ababa','INSY',2017),
  ('EPSU/0102/17','Hirut','Alemu','Bekele','F','2006-07-02','Amhara','INSY',2017),
  ('EPSU/0104/17','Dawit','Girma','Haile','M','2006-01-09','Sidama','COSC',2017);
SELECT InstID, FirstName, AcadRank FROM instructor ORDER BY InstID;

UPDATE instructor SET HireDate = '2021-09-20' WHERE InstID = 103;
UPDATE student SET Email = 'abebe.kebede@student.epsu.edu.et'
    WHERE StudID = 'EPSU/0101/17';
DELETE FROM student WHERE StudID = 'EPSU/9999/17';

CREATE TABLE deptcopy AS SELECT DeptID, DeptName, Phone FROM department;
ALTER TABLE deptcopy ALTER COLUMN DeptName TYPE VARCHAR(100);
ALTER TABLE deptcopy ALTER COLUMN Phone SET DEFAULT '0111239000';
ALTER TABLE deptcopy ALTER COLUMN DeptName SET NOT NULL;
ALTER TABLE deptcopy ADD COLUMN Budget NUMERIC(12, 2) DEFAULT 0;
ALTER TABLE deptcopy RENAME TO deptpractice;
SELECT * FROM deptpractice ORDER BY DeptID;
DROP TABLE deptpractice;

-- Session Exercise 2.1
INSERT INTO department VALUES ('DVST', 'Development Studies', 'CLGV', NULL);
INSERT INTO student (StudID, FirstName, FatherName, GrandName, Sex, BirthDate,
                     Region, DeptID, EntryYearEC)
VALUES ('EPSU/0103/17', 'Meron', 'Tesfaye', 'Girma', 'F', '2005-11-21', 'Oromia', 'INSY', 2017);
INSERT INTO instructor (InstID, FirstName, FatherName, DeptID)
VALUES (104, 'Mulu', 'Gebreyes', 'COSC');
UPDATE instructor SET AcadRank = 'Assistant Professor' WHERE InstID = 104;
ALTER TABLE department ADD COLUMN Remarks TEXT;
ALTER TABLE department DROP COLUMN Remarks;
SELECT count(*) AS student_count FROM student;
