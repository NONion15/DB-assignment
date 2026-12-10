-- InSy2081 Lab 2 — Session 2.2: Integrity Constraints
-- Assumes Session 2.1 has been run

ALTER TABLE student
    ADD CONSTRAINT ckstudentsex CHECK (Sex IN ('M', 'F')),
    ADD CONSTRAINT ckstudentid CHECK (StudID ~ '^EPSU/[0-9]{4}/[0-9]{2}$'),
    ADD CONSTRAINT ckentryyear CHECK (EntryYearEC BETWEEN 2005 AND 2025),
    ADD CONSTRAINT uqstudentemail UNIQUE (Email);
ALTER TABLE instructor
    ADD CONSTRAINT ckrank CHECK (AcadRank IN ('Lecturer', 'Assistant Professor',
                                               'Associate Professor', 'Professor')),
    ADD CONSTRAINT cksalary CHECK (Salary > 0),
    ADD CONSTRAINT uqinstemail UNIQUE (Email);
ALTER TABLE department
    ADD CONSTRAINT uqdeptname UNIQUE (DeptName),
    ADD CONSTRAINT ckdeptphone CHECK (Phone IS NULL OR Phone ~ '^011[0-9]{7}$');

CREATE DOMAIN ethmobile AS VARCHAR(10) CHECK (VALUE ~ '^0[79][0-9]{8}$');
CREATE TABLE studentphone (
    StudID VARCHAR(12),
    Phone ethmobile,
    PRIMARY KEY (StudID, Phone)
);

-- Correct rows
INSERT INTO studentphone VALUES ('EPSU/0101/17', '0911234567');
SELECT conname, contype FROM pg_constraint
WHERE conrelid = 'student'::regclass ORDER BY contype, conname;

-- Session Exercise 2.2 constraint examples
ALTER TABLE student ADD CONSTRAINT ckstudentbirth CHECK (BirthDate IS NULL OR BirthDate > DATE '1960-01-01');
CREATE TABLE leaverequest (
    RequestNo INTEGER PRIMARY KEY,
    InstID INTEGER NOT NULL,
    StartDate DATE NOT NULL,
    Days SMALLINT NOT NULL DEFAULT 1 CONSTRAINT ckdays CHECK (Days BETWEEN 1 AND 30),
    Status VARCHAR(10) NOT NULL DEFAULT 'Pending',
    CONSTRAINT uqleave UNIQUE (InstID, StartDate)
);
INSERT INTO leaverequest (RequestNo, InstID, StartDate) VALUES (1, 101, '2026-12-01');
INSERT INTO leaverequest VALUES (2, 102, '2026-12-01', 5, DEFAULT);
SELECT * FROM leaverequest ORDER BY RequestNo;
ALTER TABLE leaverequest DROP CONSTRAINT ckdays;
ALTER TABLE leaverequest ADD CONSTRAINT ckdays CHECK (Days BETWEEN 1 AND 60);
ALTER TABLE leaverequest DROP CONSTRAINT leaverequest_pkey;
ALTER TABLE leaverequest ADD CONSTRAINT pkleave PRIMARY KEY (RequestNo);
ALTER TABLE leaverequest ALTER COLUMN Status DROP DEFAULT;
SELECT conname, contype FROM pg_constraint
WHERE conrelid = 'leaverequest'::regclass ORDER BY conname;
DROP TABLE leaverequest;
