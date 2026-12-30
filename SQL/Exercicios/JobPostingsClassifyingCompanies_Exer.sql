/*
Exercise 4 — Job Postings: Classifying Companies
Challenge
JOIN + CASE + COALESCE

Tables: company_dim and job_postings_fact

Professional Context:

A recruitment firm wants to classify the companies in its database based on the volume of job postings published.

Requirements:
1. Include all companies from `company_dim`, even those without ads.
2. Companies without ads should show 0.
3. Create the classification using `CASE`.
4. Sort by the number of ads in descending order.
*/
-- CTE for pre-counting and preventing duplicate results
WITH jp AS (
    SELECT
        company_id,
        COUNT(*) AS number_of_jobs
    FROM job_postings_fact
    GROUP BY
        company_id
)

SELECT
    c.company_id,
    c.name,
    -- COALESCE to return 0 for companies with no offers.
    COALESCE(jp.number_of_jobs, 0) AS number_of_jobs,
    -- CASE to classify the companies.
    CASE
        WHEN COALESCE(jp.number_of_jobs, 0) < 10
            THEN 'Small'
        WHEN jp.number_of_jobs BETWEEN 10 AND 50
            THEN 'Medium'
        ELSE 'Large'
    END AS company_size
-- I selected the `company_dim` table in the `FROM` clause because it represents the companies; 
-- some may not appear in the `job_posting_fact` table due to having no job postings. 
-- I will join this table later with the calculations or counts performed beforehand.
FROM
    company_dim AS c
LEFT JOIN jp ON
    c.company_id = jp.company_id

ORDER BY
    number_of_jobs DESC;