# InSy2081 - Lab Assignments

Fundamentals of Database Systems (InSy2081) lab work for Labs 1 and 2 (EPSU Student Information System and Selam Health Center).

## Files

- [scripts/session_1_1.sql](scripts/session_1_1.sql) - Server version, port, user, and database checks
- [scripts/session_1_2.sql](scripts/session_1_2.sql) - Creating `epsuadmin`, `labviewer`, `epsusis`, `registrar` schema, and `sandbox` test
- [scripts/check.sql](scripts/check.sql) - Check current db, user, and search path
- [scripts/lab1.sql](scripts/lab1.sql) - List schemas and tables in `registrar`
- [scripts/session_1_3.sql](scripts/session_1_3.sql) - DDL, DML, DQL, TCL, DCL, 3 levels, and Exercise 1.3
- [scripts/session_2_1.sql](scripts/session_2_1.sql) - `department`, `instructor`, and `student` tables, DDL/DML practice, and Exercise 2.1
- [scripts/session_2_2.sql](scripts/session_2_2.sql) - `CHECK`, `NOT NULL`, `UNIQUE`, `ethmobile` domain, `studentphone`, and Exercise 2.2
- [scripts/session_2_3.sql](scripts/session_2_3.sql) - Foreign keys, `course`/`prerequisite`/`section`/`gradescale`/`enrollment`, rollback checks, and `studentlist`
- [scripts/epsu_seed.sql](scripts/epsu_seed.sql) - Starter `department` and `instructor` seed rows
- [scripts/chapter2_selam_health_center.sql](scripts/chapter2_selam_health_center.sql) - Chapter 2 Selam Health Center (`clinic` schema) tables and tests
- [relationship_map.mmd](relationship_map.mmd) - Mermaid source for the `epsusis` relationship map

## Session 1.1

Checked that PostgreSQL is running on port 5432, checked the version, user, database count, and current timestamp.

**Two differences between `psql` and `pgAdmin`:**
1. `psql` runs in the terminal, while `pgAdmin` is a graphical interface with tables and menus.
2. `psql` uses backslash commands like `\l` and `\d`, while `pgAdmin` uses GUI menus and `F5` to run queries.

![Session 1.1 checks](screenshots/session_1_1_checks.png)

## Session 1.2

Set up `epsuadmin` and `labviewer`, created the `epsusis` database with the `registrar` schema, and checked the search path, roles, and query buffer (`SELECT 2 + 3`).

**Why we don't work as `postgres` every day:**
`postgres` is a superuser with full access to everything on the server, so one mistake can delete or break any database. Using `epsuadmin` keeps our work limited to `epsusis`.

![Session 1.2 schemas and roles](screenshots/session_1_2_schemas_roles.png)

## Session 1.3

Created the `college` table, tested `INSERT`/`UPDATE`/`SELECT`, checked `BEGIN` and `ROLLBACK`, ran `GRANT`/`REVOKE`, and finished Exercise 1.3 (adding/dropping `Phone`, inserting `CLAW`, `LIKE '%Computing%'`, and updating deans then rolling back).

![Session 1.3 college queries and rollback](screenshots/session_1_3_college_queries.png)

Checked the three database levels: the `collegelist` view (external), `information_schema.columns` (conceptual), and `pg_relation_filepath` / `pg_relation_size` (internal).

![Session 1.3 three levels](screenshots/session_1_3_three_levels.png)

## Session 2.1

Created `department`, `instructor`, and `student`, added/renamed columns (`Email`, `EntryYearEC`), tested `TRUNCATE`/`DROP` on `practice` and `ALTER COLUMN` on `deptcopy`, and finished Exercise 2.1 (`DVST`, `EPSU/0103/17`, instructor `104`, and `Remarks`).

![Session 2.1 DDL and DML](screenshots/session_2_1_ddl_dml.png)

## Session 2.2

Added `CHECK` and `UNIQUE` constraints (`ckstudentsex`, `ckstudentid`, `ckentryyear`, `cksalary`, etc.), created the `ethmobile` domain and `studentphone`, checked `pg_constraint` on `student`, and practiced modifying constraints on `leaverequest` in Exercise 2.2.

**Why invalid test rows get rejected:**
- Bad `Sex` (like `'X'`) breaks `ckstudentsex` because only `'M'` and `'F'` are allowed.
- Missing `FirstName` breaks `NOT NULL`.
- Null or duplicate `StudID` breaks the primary key (`student_pkey`).
- Duplicate `Email` breaks `UNIQUE` (`uqstudentemail`).
- `Salary <= 0` breaks `cksalary`.
- Bad phone (like `'0811234567'`) breaks the `ethmobile` regex (`^0[79][0-9]{8}$`).
- Missing parent `DeptID` breaks the foreign key.

![Session 2.2 constraints](screenshots/session_2_2_constraints.png)

## Session 2.3

Added foreign keys, created `course`, `prerequisite`, `section`, `gradescale`, `enrollment`, and the `studentlist` view, and tested `ON UPDATE CASCADE` (`CLGV` to `CLGG`) and `ON DELETE SET NULL` (`HeadID` after deleting instructor `103`) inside `BEGIN`/`ROLLBACK`.

**Relationships used:**
- `college` to `department`, and `department` to `student` and `instructor`: 1:N.
- `department.HeadID` to `instructor.InstID`: 1:1 using `UNIQUE`.
- `student` to `section` via `enrollment`: M:N.
- `course` to `prerequisite`: recursive (`CourseCode <> PrereqCode`).
- `student` to `studentphone`: weak entity with `(StudID, Phone)` PK.
- `section.InstID`: optional FK with `ON DELETE SET NULL`.

![Session 2.3 relationships](screenshots/session_2_3_relationships.png)

![Relationship map](screenshots/session_2_3_relationship_map.png)

## Chapter 2 - Selam Health Center

Built the `clinic` practice schema (`unit`, `patient`, `staff`, `visit`, `labtest`, `laborder`, `patientphone`) with `ethiopian_mobile`, `MRN` checks, `ON DELETE CASCADE`/`SET NULL`, sample rows, and 4 invalid-row checks at the bottom.
