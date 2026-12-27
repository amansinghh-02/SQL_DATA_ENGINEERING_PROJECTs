-- .read Lessons/1.21/1.21_DDL_DML.sql

USE data_jobs;

DROP DATABASE IF EXISTS jobs_mart;

CREATE DATABASE IF NOT EXISTS jobs_mart;

SHOW DATABASES;

SELECT *
FROM information_schema.schemata;

USE jobs_mart;

CREATE SCHEMA IF NOT EXISTS staging;

--DROP SCHEMA staging;

-- CREATED TABLE: 'preferred_roles' with Columns.

CREATE TABLE IF NOT EXISTS staging.preferred_roles (
    role_id INT PRIMARY KEY,
    role_name VARCHAR
    );

SELECT *
FROM information_schema.tables
WHERE table_catalog = 'jobs_mart';

-- Inserting rows and values into the 'preferred_roles' table.

INSERT INTO staging.preferred_roles (
    role_id, role_name)
VALUES
    (1, 'Data Engineer'),
    (2, 'Senior Data Engineer'),
    (3, 'Software Engineer');;



--Altering the table, and adding column using 'ALTER TABLE'.

ALTER TABLE staging.preferred_roles
ADD COLUMN preferred_role BOOLEAN;

-- UPDATING

UPDATE staging.preferred_roles
SET preferred_role = TRUE
WHERE role_id = 1 OR role_id = 2;

UPDATE staging.preferred_roles
SET preferred_role = FALSE
WHERE role_id = 3;

--ALTERED THE TABLE and renamed it to 'priority_role'.

ALTER TABLE staging.preferred_roles
RENAME TO priority_roles;



ALTER TABLE staging.priority_roles
RENAME COLUMN preferred_role TO priority_lvl;

ALTER TABLE staging.priority_roles
ALTER COLUMN priority_lvl TYPE INTEGER;

UPDATE staging.priority_roles
SET priority_lvl = 3
WHERE role_id = 3;

SELECT *
FROM staging.priority_roles;