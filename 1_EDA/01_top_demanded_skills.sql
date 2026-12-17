/*
Question: What are the most in-demanded skills for data engineering?
-Identify the top 10 in-demand skills for data engineers.
-Focus on remote job postings.
-Why? Retrieves the top 10 skills with the highest demand in the remote jobs
 providing insights into the most valuable skills for data engineers
 */

SELECT
   sd.skills,
   COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
   ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
   ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short = 'Data Engineer'
   AND jpf.job_work_from_home = TRUE
GROUP BY 
   sd.skills
ORDER BY demand_count DESC
LIMIT 10;

/*
Key Takeaways:
-Core Languages Lead by a Mile: SQL (29,221) and Python (28,776) top the list—nearly doubling the demand of any other skill.
-AWS Leads Cloud Demand: AWS (17,823) outpaces Azure (14,143) and GCP (6,446), though all three rank inside the top 10.
-Pipeline & Compute Essentials: Spark (12,799) and Airflow (9,996) dominate data processing and orchestration requirements.
-Data Platform Parity: Snowflake (8,639) and Databricks (8,183) show nearly equal market demand across modern cloud data stacks.
┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘
*/