-- Session 1.1: server and db checks
SELECT version();
SHOW port;
-- \l in psql

SHOW server_version;
SELECT current_user, current_database();
SELECT count(*) FROM pg_database;
SELECT now();
