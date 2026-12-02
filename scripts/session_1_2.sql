-- Session 1.2: roles, db, and schema setup
CREATE ROLE epsuadmin LOGIN PASSWORD 'Insy2081#Lab' CREATEDB;
CREATE ROLE labviewer NOLOGIN;
CREATE DATABASE epsusis OWNER epsuadmin;

-- switch in psql: \c epsusis epsuadmin
CREATE SCHEMA registrar AUTHORIZATION epsuadmin;
ALTER ROLE epsuadmin IN DATABASE epsusis SET search_path = registrar, public;
SET search_path = registrar, public;
SHOW search_path;

-- Ex 1.2: practice db
CREATE DATABASE sandbox;
-- \l
DROP DATABASE sandbox;
