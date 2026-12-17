/*
Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest compensation while also showing
  how common those skills are, providing a more complete picture for skill development priorities
*/

SELECT
   sd.skills,
   ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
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
HAVING 
   COUNT(jpf.*) > 100
ORDER BY median_salary DESC
LIMIT 25;

/*

Key Takeaways
Highest Pay: Rust ($210K) and Golang ($184K) command the top salaries due to specialized systems-level demand and lower supply.
Best Pay-to-Demand Sweet Spot: Terraform ($184K across 3,248 jobs) and Kubernetes ($150.5K across 4,202 jobs) offer top-tier pay alongside widespread hiring demand.
Most In-Demand: Airflow (9,996 postings at $150K) dominates job volume, establishing itself as a core industry standard.
Software Engineering Crossover: Backend skills (Spring, GraphQL, FastAPI) push median pay above $157K, showing that software-focused data engineers earn more than pure pipeline builders.

┌────────────┬───────────────┬──────────────┐
│   skills   │ median_salary │ demand_count │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ rust       │      210000.0 │          232 │
│ terraform  │      184000.0 │         3248 │
│ golang     │      184000.0 │          912 │
│ spring     │      175500.0 │          364 │
│ neo4j      │      170000.0 │          277 │
│ gdpr       │      169616.0 │          582 │
│ zoom       │      168438.0 │          127 │
│ graphql    │      167500.0 │          445 │
│ mongo      │      162250.0 │          265 │
│ fastapi    │      157500.0 │          204 │
│ django     │      155000.0 │          265 │
│ bitbucket  │      155000.0 │          478 │
│ crystal    │      154224.0 │          129 │
│ c          │      151500.0 │          444 │
│ atlassian  │      151500.0 │          249 │
│ typescript │      151000.0 │          388 │
│ kubernetes │      150500.0 │         4202 │
│ airflow    │      150000.0 │         9996 │
│ ruby       │      150000.0 │          736 │
│ node       │      150000.0 │          179 │
│ css        │      150000.0 │          262 │
│ redis      │      149000.0 │          605 │
│ vmware     │      148798.0 │          136 │
│ ansible    │      148798.0 │          475 │
│ jupyter    │      147500.0 │          400 │
└────────────┴───────────────┴──────────────┘
*/