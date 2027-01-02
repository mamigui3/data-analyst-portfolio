/*
Find first-quarter job postings that pay more than $70,000.
Combine job posting tables from the first quarter of 2023 (Jan-Mar)
Gets job postings with an average annual salary > $70,000
*/
SELECT
    job_id,
    job_title_short,
    job_location,
    job_via,
    job_posted_date::DATE,
    salary_year_avg
-- Subquery to stack (vertically append) Q1 monthly tables;
-- UNION ALL keeps all rows (including any duplicates) without deduplication overhead.
FROM (
    SELECT 
        job_id, 
        job_title_short, 
        job_location,
        job_via,
        job_posted_date,
        salary_year_avg
    FROM january_jobs
    UNION ALL
    SELECT
        job_id, 
        job_title_short, 
        job_location,
        job_via,
        job_posted_date,
        salary_year_avg
    FROM february_jobs
    UNION ALL
    SELECT
        job_id, 
        job_title_short, 
        job_location,
        job_via,
        job_posted_date,
        salary_year_avg
    FROM march_jobs
) AS first_quarter
-- FFilter by average annual salary
WHERE
    first_quarter.salary_year_avg > 70000 AND
    job_title_short = 'Data Analyst'
ORDER BY
    first_quarter.salary_year_avg DESC


CREATE TABLE february_jobs (
    SELECT *
    FROM job_postings_fact
    WHERE YEAR(job_posted_date) = 2023 AND MONTH(job_posted_date) = 2
)