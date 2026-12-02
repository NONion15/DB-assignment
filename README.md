# InSy2081 - Lab 1 Assignment

Fundamentals of Database Systems (InSy2081) lab work for Sessions 1.1 to 1.3 (EPSU Student Information System).

## Files

- [scripts/session_1_1.sql](scripts/session_1_1.sql) - Server version, port, user, and database checks
- [scripts/session_1_2.sql](scripts/session_1_2.sql) - Creating `epsuadmin`, `labviewer`, `epsusis`, `registrar` schema, and `sandbox` test
- [scripts/check.sql](scripts/check.sql) - Check current db, user, and search path
- [scripts/lab1.sql](scripts/lab1.sql) - List schemas and tables in `registrar`
- [scripts/session_1_3.sql](scripts/session_1_3.sql) - DDL, DML, DQL, TCL, DCL, 3 levels, and Exercise 1.3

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
