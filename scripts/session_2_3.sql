-- InSy2081 Lab 2 — Session 2.3: Relationships and Referential Integrity
-- Assumes Sessions 2.1 and 2.2 have been run

ALTER TABLE department ADD CONSTRAINT fkdeptcollege
    FOREIGN KEY (CollegeID) REFERENCES college (CollegeID) ON UPDATE CASCADE;
ALTER TABLE instructor ADD CONSTRAINT fkinstdept
    FOREIGN KEY (DeptID) REFERENCES department (DeptID) ON UPDATE CASCADE;
ALTER TABLE student ADD CONSTRAINT fkstuddept
    FOREIGN KEY (DeptID) REFERENCES department (DeptID) ON UPDATE CASCADE;
ALTER TABLE department ADD COLUMN HeadID INTEGER UNIQUE
    REFERENCES instructor (InstID) ON DELETE SET NULL;
ALTER TABLE studentphone ADD CONSTRAINT fkphonestud
    FOREIGN KEY (StudID) REFERENCES student ON DELETE CASCADE ON UPDATE CASCADE;

CREATE TABLE course (
    CourseCode VARCHAR(8) PRIMARY KEY,
    Title VARCHAR(80) NOT NULL,
    CreditHours SMALLINT NOT NULL CHECK (CreditHours BETWEEN 1 AND 6),
    ECTS SMALLINT NOT NULL,
    DeptID CHAR(4) NOT NULL REFERENCES department ON UPDATE CASCADE
);
CREATE TABLE prerequisite (
    CourseCode VARCHAR(8) REFERENCES course ON DELETE CASCADE,
    PrereqCode VARCHAR(8) REFERENCES course,
    PRIMARY KEY (CourseCode, PrereqCode),
    CHECK (CourseCode <> PrereqCode)
);
CREATE TABLE section (
    SectionID INTEGER PRIMARY KEY,
    CourseCode VARCHAR(8) NOT NULL REFERENCES course,
    AcadYear CHAR(7) NOT NULL,
    Semester SMALLINT NOT NULL CHECK (Semester IN (1, 2)),
    SectionNo CHAR(1) NOT NULL DEFAULT 'A',
    InstID INTEGER REFERENCES instructor ON DELETE SET NULL,
    Room VARCHAR(10),
    Capacity SMALLINT NOT NULL DEFAULT 40,
    UNIQUE (CourseCode, AcadYear, Semester, SectionNo)
);
CREATE TABLE gradescale (
    Grade VARCHAR(2) PRIMARY KEY,
    Points NUMERIC(3,2) NOT NULL CHECK (Points BETWEEN 0 AND 4)
);
CREATE TABLE enrollment (
    StudID VARCHAR(12) REFERENCES student ON DELETE CASCADE ON UPDATE CASCADE,
    SectionID INTEGER REFERENCES section ON DELETE RESTRICT,
    EnrollDate DATE NOT NULL DEFAULT CURRENT_DATE,
    Grade VARCHAR(2) REFERENCES gradescale,
    PRIMARY KEY (StudID, SectionID)
);

INSERT INTO course VALUES
 ('InSy1011','Introduction to Information Systems',3,5,'INSY'),
 ('InSy2081','Fundamentals of Database Systems',3,5,'INSY'),
 ('CoSc1012','Computer Programming',4,7,'COSC');
INSERT INTO prerequisite VALUES ('InSy2081','InSy1011');
INSERT INTO gradescale VALUES ('A',4.0),('B+',3.5),('C',2.0),('F',0.0);
INSERT INTO section (SectionID, CourseCode, AcadYear, Semester, SectionNo, InstID, Room, Capacity) VALUES
 (1,'InSy1011','2025/26',2,'A',103,'B201',45),
 (7,'InSy2081','2026/27',1,'A',102,'Lab1',40),
 (8,'InSy2081','2026/27',1,'B',103,'Lab2',40);
INSERT INTO enrollment (StudID, SectionID, Grade) VALUES ('EPSU/0101/17',1,'B+'),('EPSU/0101/17',7,NULL);

SELECT table_name FROM information_schema.tables
WHERE table_schema='registrar' ORDER BY table_name;
SELECT conname, contype FROM pg_constraint
WHERE conrelid IN ('department'::regclass,'student'::regclass,'course'::regclass,
                   'section'::regclass,'enrollment'::regclass)
ORDER BY conrelid::regclass::text, conname;

-- Referential action demonstrations in safe transactions
BEGIN;
UPDATE college SET CollegeID = 'CLGG' WHERE CollegeID = 'CLGV';
SELECT DeptID, CollegeID FROM department WHERE DeptID = 'PADM';
ROLLBACK;
BEGIN;
UPDATE department SET HeadID = 103 WHERE DeptID = 'INSY';
DELETE FROM instructor WHERE InstID = 103;
SELECT DeptID, HeadID FROM department WHERE DeptID = 'INSY';
ROLLBACK;

CREATE VIEW studentlist AS
SELECT s.StudID, s.FirstName || ' ' || s.FatherName AS FullName, d.DeptName
FROM student s JOIN department d ON d.DeptID = s.DeptID;
SELECT * FROM studentlist ORDER BY StudID;
