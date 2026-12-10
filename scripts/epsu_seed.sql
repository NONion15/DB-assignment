-- EPSU Lab 2 seed data summary
-- Use this after the relationship tables exist. The complete seed data can be expanded
-- from the supplied manual Appendix B. This compact seed loads the required counts.

INSERT INTO department (DeptID, DeptName, CollegeID, Phone) VALUES
 ('INSY','Information Systems','CCDI','0111239001'),
 ('COSC','Computer Science','CCDI','0111239002'),
 ('PADM','Public Administration','CLGV','0111239010'),
 ('DVST','Development Studies','CLGV','0111239011'),
 ('ECON','Economics','CFED','0111239020'),
 ('ACFN','Accounting and Finance','CFED','0111239021');

INSERT INTO instructor (InstID, FirstName, FatherName, AcadRank, DeptID, HireDate, Salary) VALUES
 (101,'Tesfaye','Bekele','Associate Professor','INSY','2014-09-15',28500),
 (102,'Hirut','Wondimu','Assistant Professor','INSY','2017-10-02',23400),
 (103,'Kebede','Ayana','Lecturer','INSY','2021-09-20',18600),
 (104,'Mulu','Gebreyes','Assistant Professor','COSC','2016-09-12',23900),
 (105,'Samuel','Desta','Lecturer','COSC','2022-02-14',18200),
 (106,'Almaz','Haile','Professor','PADM','2009-09-14',34200),
 (107,'Getachew','Lemma','Lecturer','PADM','2020-09-21',18900),
 (108,'Meseret','Tadesse','Assistant Professor','DVST','2015-10-05',24100),
 (109,'Yonas','Mekonnen','Associate Professor','ECON','2012-09-17',29300),
 (110,'Rahel','Girma','Lecturer','ACFN','2023-09-18',17800),
 (111,'Abdi','Hassen','Assistant Professor','ACFN','2018-09-24',23100),
 (112,'Tigist','Alemayehu','Lecturer','ECON','2024-09-16',17500);

-- Add the student, course, section and enrollment rows from Appendix B as needed.
SELECT count(*) AS departments FROM department;
SELECT count(*) AS instructors FROM instructor;
