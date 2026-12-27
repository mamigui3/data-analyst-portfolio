/*
Exercise: 
Determine the size category ('Small', 'Medium', or 'Large')
for each company by first identifying the number of job postings they have. Use a subquery to
calculate the total job postings per company. A company cosidered 'small' if it has less than 10 job postings,
'medium', if the number is between 10 and 50, and 'Large' if has more than 50.
Implement a subquery to aggregate job counts per company before classifying them based on size
*/

SELECT
    cd.company_id,
    cd.name,
-- Use COALESCE to display 0 for companies without job postings.
    COALESCE(njc.nub_jobs_p_company, 0) AS nub_jobs_p_company,
-- Use CASE to categorize companies by size.
    CASE
    WHEN COALESCE(njc.nub_jobs_p_company, 0) < 10 THEN 'Small'
    WHEN COALESCE(njc.nub_jobs_p_company, 0) between 10 and 50 THEN 'Medium'
    ELSE 'Large'
    END
FROM 
    company_dim AS cd
-- Use a subquery to count job postings per company.
-- and the left join Include all companies, even if they have no matching records in the other table.
LEFT JOIN (SELECT
        company_id,
        COUNT(*) AS nub_jobs_p_company
    FROM
        job_postings_fact
    GROUP BY
        company_id
    
    ) AS njc ON
    cd.company_id = njc.company_id
LIMIT 1000