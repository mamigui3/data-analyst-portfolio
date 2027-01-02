/*
Remote Data Analyst Jobs:
With this mini-project, we aim to analyze the most sought-after skills in job postings for remote data analyst roles.

*/

-- CTE for filtering data analyst remote jobs
WITH remote_jobs AS (
    SELECT
        job_id
    FROM job_postings_fact
    WHERE
        job_title_short = 'Data Analyst' AND
        job_work_from_home IS TRUE
), 
-- calculating the number of jobs
Total_jobs AS (
    SELECT 
        COUNT(DISTINCT job_id) AS total_jobs
    FROM remote_jobs 
)
SELECT
    sd.skill_id,
    sd.skills,
    COUNT(DISTINCT rj.job_id) AS job_with_Skill, -- Count the number of jobs with skill, We use `DISTINCT` so as not to count the same offer twice for the same skill.
    -- At this point we calculate the percentage value.
    -- ROUND to present two decimal places
    -- NULLIF to protect against division by zero
    ROUND(
            (COUNT(DISTINCT rj.job_id):: numeric / NULLIF(tj.total_jobs, 0)) * 100, 2
        )  AS persentual_value
FROM remote_jobs AS rj
INNER JOIN skills_job_dim AS sjd ON
    rj.job_id = sjd.job_id
INNER JOIN  skills_dim AS sd ON
    sjd.skill_id = sd.skill_id
CROSS JOIN total_jobs AS tj
GROUP BY
    sd.skill_id,
    sd.skills,
    tj.total_jobs
ORDER BY
    job_with_Skill DESC
LIMIT 15 
