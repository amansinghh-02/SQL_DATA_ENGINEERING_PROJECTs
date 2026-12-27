SELECT LENGTH('SQL');

SELECT UPPER('sQl');

SELECT LEFT('SQL', 2);

SELECT SUBSTRING('WELCOME', 4, 4);

SELECT CONCAT('SQL', '-', 'Functions');

SELECT ' SQL ';

SELECT TRIM(' SQL ');

SELECT REPLACE('SQL', 'Q', 'K');

SELECT REGEXP_REPLACE('aadeez0768@gmail.com', '^.*(@)', '\1');

-- Final Example - Cleanup this using Text Functions

WITH title_lower AS (
    SELECT
        job_title,
        LOWER(TRIM(job_title)) AS job_title_clean
    FROM job_postings_fact
)
SELECT
    job_title,
    CASE
        WHEN job_title_clean LIKE '%data%'
         AND job_title_clean LIKE '%analyst%' THEN 'Data Analyst'
        WHEN job_title_clean LIKE '%data%'
         AND job_title_clean LIKE '%scientist%' THEN 'Data Scientist'
        WHEN job_title_clean LIKE '%data%'
         AND job_title_clean LIKE '%engineer%' THEN 'Data Engineer'
        ELSE 'Other'
    END AS job_title_category
FROM title_lower
ORDER BY RANDOM()
LIMIT 30;

-- NULLIF FUNCTION:

SELECT NULLIF(2*5, 20);

SELECT
        salary_year_avg,
        salary_hour_avg,
        COALESCE(salary_year_avg, salary_hour_avg * 2080)
FROM
        job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
LIMIT 10;

-- FINAL EXAMPLE - SIMPLIFY WITH COALESCE:

SELECT 
    job_title_short,
    salary_year_avg,
    salary_hour_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2080) AS standardized_salary,
    CASE
        WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) IS NULL THEN 'Missing'
        WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) < 75_000 THEN 'Low'
        WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) < 150_000 THEN 'Medium'
        ELSE 'High'
    END AS salary_bucket
FROM job_postings_fact
ORDER BY standardized_salary DESC;