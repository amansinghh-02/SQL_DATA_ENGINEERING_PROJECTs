-- duckdb dw_marts.duckdb -c ".read build_dw_marts.sql"

-- STEP 1 - CREATE STAR SCHEMA TABLES
.read 01_create_tables_dw.sql

-- STEP 2 - DW LOADING DATA into TABLES
.read 02_load_schema_dw.sql

-- STEP 3 - CREATE FLAT MART
.read 03_create_flat_mart.sql

-- STEP 4 - CREATE SKILLS MART
.read 04_create_skills_mart.sql