-- Chapter 2 Home Practice: Selam Health Center tables
-- Run in database selamhc with search_path clinic, public

CREATE SCHEMA IF NOT EXISTS clinic;
SET search_path = clinic, public;

CREATE DOMAIN ethiopian_mobile AS VARCHAR(10)
    CHECK (VALUE ~ '^0[79][0-9]{8}$');

CREATE TABLE unit (
    UnitCode VARCHAR(6) PRIMARY KEY,
    UnitName VARCHAR(60) NOT NULL UNIQUE
);
CREATE TABLE patient (
    MRN CHAR(9) PRIMARY KEY CHECK (MRN ~ '^SHC[0-9]{6}$'),
    FirstName VARCHAR(30) NOT NULL,
    FatherName VARCHAR(30) NOT NULL,
    Sex CHAR(1) NOT NULL CHECK (Sex IN ('M','F')),
    Phone ethiopian_mobile,
    CBHINo VARCHAR(20) UNIQUE
);
CREATE TABLE staff (
    StaffID INTEGER PRIMARY KEY,
    FirstName VARCHAR(30) NOT NULL,
    FatherName VARCHAR(30) NOT NULL,
    Profession VARCHAR(20) NOT NULL CHECK (Profession IN ('Clinician','Pharmacist','CBHIOfficer')),
    UnitCode VARCHAR(6) NOT NULL REFERENCES unit(UnitCode)
);
CREATE TABLE visit (
    VisitID INTEGER PRIMARY KEY,
    MRN CHAR(9) NOT NULL REFERENCES patient(MRN) ON DELETE CASCADE,
    UnitCode VARCHAR(6) NOT NULL REFERENCES unit(UnitCode),
    StaffID INTEGER REFERENCES staff(StaffID) ON DELETE SET NULL,
    VisitDate DATE NOT NULL DEFAULT CURRENT_DATE,
    Diagnosis TEXT
);
CREATE TABLE labtest (
    TestCode VARCHAR(8) PRIMARY KEY,
    TestName VARCHAR(80) NOT NULL UNIQUE,
    Price NUMERIC(8,2) NOT NULL CHECK (Price > 0)
);
CREATE TABLE laborder (
    VisitID INTEGER REFERENCES visit(VisitID) ON DELETE CASCADE,
    TestCode VARCHAR(8) REFERENCES labtest(TestCode),
    PRIMARY KEY (VisitID, TestCode)
);
CREATE TABLE patientphone (
    MRN CHAR(9) REFERENCES patient(MRN) ON DELETE CASCADE,
    Phone ethiopian_mobile,
    PRIMARY KEY (MRN, Phone)
);

INSERT INTO unit VALUES ('OPD','Outpatient Department'),('LAB','Laboratory');
INSERT INTO patient VALUES
 ('SHC000001','Abebe','Kebede','M','0911234567','CBHI001'),
 ('SHC000002','Selamawit','Bekele','F','0955678901','CBHI002');
INSERT INTO staff VALUES
 (1,'Hana','Tadesse','Clinician','OPD'),
 (2,'Mekdes','Alemu','Pharmacist','OPD');
INSERT INTO visit (VisitID,MRN,UnitCode,StaffID,Diagnosis) VALUES
 (1,'SHC000001','OPD',1,'Routine check'),
 (2,'SHC000002','OPD',1,'Fever');
INSERT INTO labtest VALUES ('CBC','Complete Blood Count',250.00),('GLU','Glucose',120.00);
INSERT INTO laborder VALUES (1,'CBC'),(2,'GLU');
INSERT INTO patientphone VALUES ('SHC000001','0944567890');

SELECT count(*) AS patients FROM patient;
SELECT count(*) AS staff FROM staff;
SELECT count(*) AS visits FROM visit;
SELECT count(*) AS labtests FROM labtest;
SELECT count(*) AS laborders FROM laborder;

-- Wrong-row examples, each should be rejected.
INSERT INTO patient VALUES ('BAD000001','Test','Person','X','0911234567','CBHI999');
INSERT INTO patient VALUES ('SHC000003',NULL,'Person','F','0911234567','CBHI003');
INSERT INTO staff VALUES (3,'New','Staff','Clinician','MISSING');
INSERT INTO labtest VALUES ('BAD','Bad test',0);
