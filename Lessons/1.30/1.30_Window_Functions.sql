-- COUNT ROWS: Aggregation Only

SELECT
    COUNT(*)
FROM
    job_postings_fact;

-- COUNT ROWS: Window Function

SELECT
    job_id,
    COUNT(*) OVER()
FROM
    job_postings_fact;

SELECT
    job_id,
    job_title_short,
    company_id,
    salary_hour_avg,
    AVG(salary_hour_avg) OVER (
        PARTITION BY job_title_short, company_id
        )
FROM
    job_postings_fact
WHERE salary_hour_avg IS NOT NULL
ORDER BY RANDOM()
LIMIT 30;

-- ORDER BY - RANKING HOURLY SALARY:

SELECT
    job_id,
    job_title_short,
    salary_hour_avg,
    RANK() OVER (
        ORDER BY salary_hour_avg DESC
    ) AS ranked_hourly_salary
FROM
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL
ORDER BY 
    salary_hour_avg DESC
LIMIT 10;

-- PARTITON BY & ORDER BY - Running Avg Hourly Salary:

SELECT
    job_posted_date,
    job_title_short,
    salary_hour_avg,
    AVG(salary_hour_avg) OVER (
        PARTITION BY job_title_short
        ORDER BY job_posted_date
        ) AS running_avg_hourly_by_title
FROM
    job_postings_fact
WHERE salary_hour_avg IS NOT NULL AND
      job_title_short = 'Data Engineer'
ORDER BY 
    job_title_short,
    job_posted_date
LIMIT 10;

-- PARTITON BY & ORDER BY - Ranking by job_title_short:

SELECT
    job_id,
    job_title_short,
    salary_hour_avg,
    RANK() OVER (
        PARTITION BY job_title_short
        ORDER BY salary_hour_avg DESC
    ) AS ranked_hourly_salary
FROM
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL
ORDER BY 
    salary_hour_avg DESC, 
    job_title_short
LIMIT 10;

-- RANKING FUNCTION - RANK() vs DENSE_RANK:

SELECT
    job_id,
    job_title_short,
    salary_hour_avg,
    DENSE_RANK() OVER (
        ORDER BY salary_hour_avg DESC
    ) AS ranked_hourly_salary
FROM
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL
ORDER BY 
    salary_hour_avg DESC
LIMIT 140;

-- ROW_NUMBER -- PROVIDING A NEW JOB_ID:

SELECT 
    *,
    ROW_NUMBER() OVER (
        ORDER BY job_posted_date
    )
FROM 
    job_postings_fact
ORDER BY
    job_posted_date
LIMIT 20;

-- NAVIGATION NUMBERs - LAG() TIME BASED COMPARISON OF COMPANY YEARLY SALARY:

SELECT
    job_id,
    company_id,
    job_title,
    job_title_short,
    job_posted_date,
    salary_year_avg,
    LAG(salary_year_avg) OVER (
        PARTITION BY company_id
        ORDER BY job_posted_date
    ) AS previous_posted_salary,
    salary_year_avg - LAG(salary_year_avg) OVER (
        PARTITION BY company_id
        ORDER BY job_posted_date
    ) AS salary_change
FROM
    job_postings_fact
WHERE
    salary_year_avg IS NOT NULL
ORDER BY 
    company_id,
    job_posted_date
LIMIT 10;
