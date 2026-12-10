# InSy2081 - Lab Assignments

Fundamentals of Database Systems (InSy2081) lab work for Labs 1 and 2 (EPSU Student Information System and Selam Health Center).

## Files

### Lab 1
- [scripts/session_1_1.sql](scripts/session_1_1.sql) - Server version, port, user, and database checks
- [scripts/session_1_2.sql](scripts/session_1_2.sql) - Creating `epsuadmin`, `labviewer`, `epsusis`, `registrar` schema, and `sandbox` test
- [scripts/check.sql](scripts/check.sql) - Check current db, user, and search path
- [scripts/lab1.sql](scripts/lab1.sql) - List schemas and tables in `registrar`
- [scripts/session_1_3.sql](scripts/session_1_3.sql) - DDL, DML, DQL, TCL, DCL, 3 levels, and Exercise 1.3

### Lab 2
- [scripts/session_2_1.sql](scripts/session_2_1.sql) - Creating `department`, `instructor`, and `student` tables, `ALTER`/`TRUNCATE`/`DROP` practice, DML operations, and Exercise 2.1
- [scripts/session_2_2.sql](scripts/session_2_2.sql) - `CHECK`, `NOT NULL`, `UNIQUE`, and `PRIMARY KEY` constraints, `ethmobile` domain, `studentphone`, `pg_constraint` checks, and Exercise 2.2 (`leaverequest`)
- [scripts/session_2_3.sql](scripts/session_2_3.sql) - Foreign keys, `course`/`prerequisite`/`section`/`gradescale`/`enrollment` tables, `ON UPDATE CASCADE`/`ON DELETE SET NULL` rollback tests, and `studentlist` view
- [scripts/epsu_seed.sql](scripts/epsu_seed.sql) - Starter seed rows for EPSU `department` (6 rows) and `instructor` (12 rows)
- [scripts/chapter2_selam_health_center.sql](scripts/chapter2_selam_health_center.sql) - Chapter 2 home practice (`clinic` schema) for Selam Health Center with tables, sample data, and invalid-row tests
- [relationship_map.mmd](relationship_map.mmd) - Mermaid diagram source for the `epsusis` table relationships

---

## Lab 1

### Session 1.1

Checked that PostgreSQL is running on port 5432, checked the version, user, database count, and current timestamp.

**Two differences between `psql` and `pgAdmin`:**
1. `psql` runs in the terminal, while `pgAdmin` is a graphical interface with tables and menus.
2. `psql` uses backslash commands like `\l` and `\d`, while `pgAdmin` uses GUI menus and `F5` to run queries.

![Session 1.1 checks](screenshots/session_1_1_checks.png)

### Session 1.2

Set up `epsuadmin` and `labviewer`, created the `epsusis` database with the `registrar` schema, and checked the search path, roles, and query buffer (`SELECT 2 + 3`).

**Why we don't work as `postgres` every day:**
`postgres` is a superuser with full access to everything on the server, so one mistake can delete or break any database. Using `epsuadmin` keeps our work limited to `epsusis`.

![Session 1.2 schemas and roles](screenshots/session_1_2_schemas_roles.png)

### Session 1.3

Created the `college` table, tested `INSERT`/`UPDATE`/`SELECT`, checked `BEGIN` and `ROLLBACK`, ran `GRANT`/`REVOKE`, and finished Exercise 1.3 (adding/dropping `Phone`, inserting `CLAW`, `LIKE '%Computing%'`, and updating deans then rolling back).

![Session 1.3 college queries and rollback](screenshots/session_1_3_college_queries.png)

Checked the three database levels: the `collegelist` view (external), `information_schema.columns` (conceptual), and `pg_relation_filepath` / `pg_relation_size` (internal).

![Session 1.3 three levels](screenshots/session_1_3_three_levels.png)

---

## Lab 2

### Session 2.1

Created the `department`, `instructor`, and `student` tables with primary keys, `NOT NULL` columns, and defaults (`AcadRank` defaulting to `'Lecturer'` and `HireDate` defaulting to `CURRENT_DATE`). Practiced schema changes (`ADD COLUMN`, `RENAME COLUMN`, `COMMENT ON COLUMN`), cleared a scratch `practice` table with `TRUNCATE TABLE`, and tested `ALTER COLUMN` type/default/`NOT NULL` changes on `deptcopy` (renamed to `deptpractice`) before dropping it.

Also ran `INSERT`, `UPDATE`, and `DELETE` across the three tables and completed Exercise 2.1 (adding `DVST`, student `EPSU/0103/17`, instructor `104` promoted to `Assistant Professor`, and adding/dropping `Remarks`).

![Session 2.1 DDL and DML](screenshots/session_2_1_ddl_dml.png)

### Session 2.2

Added named `CHECK` and `UNIQUE` constraints across `student`, `instructor`, and `department` (`ckstudentsex`, `ckstudentid`, `ckentryyear`, `uqstudentemail`, `ckrank`, `cksalary`, `uqinstemail`, `uqdeptname`, `ckdeptphone`). Created a reusable `ethmobile` domain (`^0[79][0-9]{8}$`) for `studentphone` with a composite primary key `(StudID, Phone)`, checked `pg_constraint` for `student` (12 constraint rows covering `c`, `n`, `p`, and `u` types), and practiced modifying/renaming constraints on `leaverequest` in Exercise 2.2.

**Why invalid test rows are rejected:**
- **Wrong `Sex` (e.g. `'X'`):** Violates `ckstudentsex` because only `'M'` and `'F'` are permitted (shown failing in the screenshot below).
- **Missing `FirstName` (`NULL`):** Violates `NOT NULL` because every student record must have a first name.
- **Null or duplicate `StudID`:** Violates entity integrity (`student_pkey`), since primary key values must be unique and non-null.
- **Duplicate `Email`:** Violates `uqstudentemail` / `uqinstemail` because non-null email addresses must be distinct.
- **Zero or negative `Salary`:** Violates `cksalary` (`Salary > 0`), preventing invalid salary entries.
- **Invalid mobile number (e.g. `'0811234567'`):** Violates the `ethmobile` domain pattern (`^0[79][0-9]{8}$`).
- **Missing parent `DeptID`:** Violates referential integrity once foreign keys are attached because the department must exist first in `department`.

![Session 2.2 integrity constraints](screenshots/session_2_2_constraints.png)

### Session 2.3

Connected `department`, `instructor`, `student`, and `studentphone` with foreign keys (`fkdeptcollege`, `fkinstdept`, `fkstuddept`, `department.HeadID`, `fkphonestud`), then created `course`, `prerequisite`, `section`, `gradescale`, and `enrollment`. Checked the 8 resulting tables in `information_schema.tables`, inspected `pg_constraint`, and built the `studentlist` view joining `student` and `department`.

Tested referential actions safely inside `BEGIN` / `ROLLBACK` blocks: updating `college.CollegeID` from `'CLGV'` to `'CLGG'` propagated to `department` via `ON UPDATE CASCADE`, and deleting instructor `103` while set as `HeadID` of `'INSY'` automatically cleared `department.HeadID` to `NULL` via `ON DELETE SET NULL`.

> **Note:** `scripts/session_2_3.sql` inserts a `section` row referencing instructor `102`, which is provided by [scripts/epsu_seed.sql](scripts/epsu_seed.sql) if running the full seed set.

**Relationship types covered in `epsusis`:**
- **One-to-many (1:N):** `college` to `department`, and `department` to `student` and `instructor`.
- **One-to-one (1:1):** `department.HeadID` referencing `instructor.InstID` with a `UNIQUE` constraint.
- **Many-to-many (M:N):** `student` and `section` connected through `enrollment` with composite primary key `(StudID, SectionID)`.
- **Recursive:** `prerequisite` referencing `course` twice with `CHECK (CourseCode <> PrereqCode)` so a course cannot require itself.
- **Weak entity:** `studentphone` keyed by `(StudID, Phone)` with `ON DELETE CASCADE ON UPDATE CASCADE`.
- **Optional relationship:** `section.InstID` allows `NULL` and uses `ON DELETE SET NULL` when an instructor is removed.

![Session 2.3 relationships](screenshots/session_2_3_relationships.png)

![Relationship map](screenshots/session_2_3_relationship_map.png)

### Chapter 2 Practice - Selam Health Center

Applied the same table design and constraint patterns to a clinical domain in [scripts/chapter2_selam_health_center.sql](scripts/chapter2_selam_health_center.sql) under the `clinic` schema. Built the `ethiopian_mobile` domain and seven tables (`unit`, `patient`, `staff`, `visit`, `labtest`, `laborder`, `patientphone`) with regex `MRN` validation (`^SHC[0-9]{6}$`), `ON DELETE CASCADE` on patient visits/phones/lab orders, `ON DELETE SET NULL` on `visit.StaffID`, and `Price > 0` on `labtest`, followed by sample clinic rows and four wrong-row tests (`MRN`/`Sex`, `NULL` `FirstName`, missing `UnitCode` `'MISSING'`, and `Price = 0`).
