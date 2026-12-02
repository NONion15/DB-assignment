-- Session 1.3: SQL groups, 3 levels, and Ex 1.3
SET search_path = registrar, public;

-- DDL, DML, DQL
CREATE TABLE college (
    CollegeID   CHAR(4)     PRIMARY KEY,
    CollegeName VARCHAR(80) NOT NULL,
    Dean        VARCHAR(60)
);

INSERT INTO college VALUES
    ('CCDI', 'College of Computing and Digitalization', 'Dr. Tesfaye Bekele'),
    ('CLGV', 'College of Leadership and Governance', 'Dr. Almaz Haile'),
    ('CFED', 'College of Finance and Economic Development', NULL);

UPDATE college
SET Dean = 'Dr. Yonas Mekonnen'
WHERE CollegeID = 'CFED';

SELECT * FROM college ORDER BY CollegeID;

-- TCL and DCL
BEGIN;
DELETE FROM college;
SELECT count(*) AS rows_inside_transaction FROM college;
ROLLBACK;
SELECT count(*) AS rows_after_rollback FROM college;

GRANT USAGE ON SCHEMA registrar TO labviewer;
GRANT SELECT ON college TO labviewer;
REVOKE SELECT ON college FROM labviewer;

-- Three levels (view, catalog, disk file)
CREATE VIEW collegelist AS SELECT CollegeName FROM college;
SELECT * FROM collegelist;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'registrar' AND table_name = 'college'
ORDER BY ordinal_position;

SELECT pg_relation_filepath('college') AS file,
       pg_relation_size('college') AS bytes;

-- Exercise 1.3
ALTER TABLE college ADD COLUMN Phone VARCHAR(13);

INSERT INTO college (CollegeID, CollegeName, Dean)
VALUES ('CLAW', 'College of Law', 'Dr. Meseret Assefa');

SELECT * FROM college ORDER BY CollegeID;
SELECT * FROM college WHERE CollegeName LIKE '%Computing%';

BEGIN;
UPDATE college SET Dean = NULL;
SELECT CollegeID, Dean FROM college ORDER BY CollegeID;
ROLLBACK;
SELECT CollegeID, Dean FROM college ORDER BY CollegeID;

GRANT SELECT ON collegelist TO labviewer;

ALTER TABLE college DROP COLUMN Phone;
-- \d college
