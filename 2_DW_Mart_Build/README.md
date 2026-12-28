# 🏗️ Data Warehouse & Mart Build: Production ETL Pipeline

This project takes raw job posting CSVs from Google Cloud Storage, loads them into a star schema warehouse, and builds data marts on top of it for analysis.

![Data Pipeline Architecture](../Images/1_2_Project2_Data_Pipeline.png)

---

## 🧾 Executive Summary (For Hiring Managers)

- **Pipeline scope:** I built the full ETL flow, from raw CSVs to the warehouse to the marts
- **Data modeling:** Star schema with a fact table, dimension tables and a bridge table for the many-to-many between jobs and skills
- **ETL development:** Extract, transform and load steps that are safe to rerun, with data quality checks
- **Mart architecture:** Separate marts for flat queries, skill demand and priority roles, using additive measures and incremental updates

---

## 🧩 Problem & Context

The job posting data comes in as flat CSV files in Google Cloud Storage, which isn't a good shape for analysis. I wanted to be able to answer questions like:

- Which skills are most in demand, and how does that change over time?
- Who is hiring, and where?
- How do salaries differ by role and skill?

**Challenge:** Without one source of truth, everyone ends up working from their own version of the data. So I needed a warehouse that gives consistent results, plus marts that pre-aggregate the common use cases so queries stay simple and fast.

**Solution:** A pipeline that pulls the CSVs from cloud storage, splits them into facts and dimensions in a star schema, and then builds marts for specific needs (flat queries, skill demand and priority role tracking).

---

## 🧰 Tech Stack

- 🐤 **Database:** DuckDB (file-based OLAP database, reads from GCS using `httpfs`)
- 🧮 **Language:** SQL (DDL for the schema, DML for loading and transforming)
- 📊 **Data Model:** Star schema (fact, dimension and bridge tables)
- 🛠️ **Development:** VS Code for writing SQL, DuckDB CLI in the terminal for running it
- 🔧 **Automation:** One master SQL script runs the pipeline
- 📦 **Version Control:** Git and GitHub
- ☁️ **Storage:** Google Cloud Storage for the source CSVs

---

## 📂 Repository Structure

```text
2_WH_Mart_Build/
├── 01_create_tables_dw.sql        # Star schema DDL
├── 02_load_schema_dw.sql          # GCS data extraction & loading
├── 03_create_flat_mart.sql        # Denormalized flat mart
├── 04_create_skills_mart.sql      # Skills demand mart
├── 05_create_priority_mart.sql    # Priority roles mart
├── 06_update_priority_mart.sql    # Priority mart incremental update (MERGE)
├── 07_create_company_mart.sql     # Company hiring mart (optional)
├── build_dw_marts.sql             # Master SQL build script
└── README.md                       # You are here
```

---

## 🏗️ Pipeline Architecture


![Data Pipeline Architecture](../Images/1_2_Project2_Data_Pipeline.png)

CSVs go from Google Cloud Storage into the warehouse, and the marts are built from there. BI tools like Excel, Power BI, Tableau or Python can query either the warehouse or the marts.

### Data Warehouse

The warehouse is a star schema made of `job_postings_fact`, `company_dim`, `skills_dim` and `skills_job_dim`.

![Data Warehouse Schema](../Images/1_2_Data_Warehouse.png)

- **SQL Files:**
  - [`01_create_tables_dw.sql`](./01_create_tables_dw.sql): creates the 4 core tables
  - [`02_load_schema_dw.sql`](./02_load_schema_dw.sql): pulls the CSVs from GCS and loads them
- **Purpose:** Single source of truth for analysis
- **Grain:** One row per job posting in `job_postings_fact`

### Flat Mart

Everything joined into one table, for quick ad-hoc queries.

![Flat Mart Schema](../Images/1_2_Flat_Mart.png)

- **SQL File:** [`03_create_flat_mart.sql`](./03_create_flat_mart.sql): joins all dimensions into one table
- **Purpose:** Answer one-off questions without writing joins
- **Grain:** One row per job posting

### Skills Mart

Tracks skill demand month by month.

![Skills Mart Schema](../Images/1_2_Skills_Mart.png)

- **SQL File:** [`04_create_skills_mart.sql`](./04_create_skills_mart.sql): builds the skill demand mart
- **Purpose:** See how demand for each skill changes over time
- **Grain:** `skill_id + month_start_date + job_title_short`
- **Key Features:** Every measure is a count or sum, so it can be safely rolled up further

### Priority Mart

Tracks the roles I've marked as priority and updates them incrementally.

![Priority Mart Schema](../Images/1_2_Priority_Mart.png)

- **SQL Files:**
  - [`05_create_priority_mart.sql`](./05_create_priority_mart.sql): first build of the priority roles and jobs snapshot
  - [`06_update_priority_mart.sql`](./06_update_priority_mart.sql): **incremental update using MERGE**
- **Purpose:** Keep a current snapshot of priority jobs without rebuilding it each time
- **Grain:** One row per job posting, with its priority level
- **Key Features:** A single **MERGE** statement handles inserts, updates and deletes

---

## 💻 Data Engineering Skills Demonstrated

### ETL Pipeline Development

- **Extract:** Load CSVs straight from Google Cloud Storage with DuckDB's `httpfs` extension
- **Transform:** Normalize the data, convert types (`CAST`, `DATE_TRUNC`) and filter out bad rows
- **Load:** `DROP TABLE IF EXISTS` before creating, so reruns don't break
- **Incremental Updates:** `MERGE` to insert, update and delete in one statement
- **Orchestration:** `build_dw_marts.sql` runs the pipeline

### Dimensional Modeling

- **Star Schema Design:** `job_postings_fact` with `company_dim` and `skills_dim`
- **Bridge Tables:** `skills_job_dim`, `bridge_company_location` and `bridge_job_title` for many-to-many relationships
- **Grain Definition:** Each mart has a clear grain (for example skill + month + job title, or company + title + location + month)
- **Additive Measures:** Counts and sums that can be re-aggregated at any level
- **Surrogate Keys:** Sequential IDs generated with CTEs and self-joins (only in the optional company mart)



### SQL Advanced Techniques

- **DDL Operations:** `CREATE TABLE`, `DROP TABLE` and `CREATE SCHEMA`
- **DML Operations:** `INSERT INTO ... SELECT` with each CSV column mapped explicitly
- **MERGE Operations:** `MERGE INTO` with `WHEN MATCHED`, `WHEN NOT MATCHED` and `WHEN NOT MATCHED BY SOURCE`
- **CTEs:** Used for the more complex transformations and for converting boolean flags
- **Date Functions:** `DATE_TRUNC('month')` and `EXTRACT(quarter)` to build time columns
- **String Functions:** `STRING_AGG` to concatenate and `REPLACE` to clean values
- **Boolean Logic:** `CASE WHEN` to turn flags (remote, health insurance, no degree) into countable values

### Data Quality & Production Practices

- **Idempotency:** Every script can be rerun without side effects
- **Data Validation:** Verification queries after each step
- **Type Safety:** Explicit types (`VARCHAR`, `INTEGER`, `DOUBLE`, `BOOLEAN`, `TIMESTAMP`)
- **Schema Organization:** Each mart has its own schema (`flat_mart`, `skills_mart`, `priority_mart`, `company_mart`)
- **Error Handling:** Scripts run in order with progress messages and clear errors
