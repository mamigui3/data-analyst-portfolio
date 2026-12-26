/* Pratice problem 1
Question:
Identify the top 5 skills that are most 
frequently mentioned in job postings. Use a subquery to
find the skill Ids with the highest counts in the skills_job_dim
table and then join this result with the skills_dim table
to get the skill names*/
-- with subquerie
SELECT 
    skd.skill_id,
    skd.skills,
    sjd.skills_number AS times_skill
FROM 
    skills_dim AS skd
INNER JOIN 
    -- We use a subquery to count the number of times a skill is requested for a job vacancy
    -- thereby pre-calculating the final result.
    -- and we avoid obtaining any result other than the "expected one"
     (
    SELECT 
        skill_id,
        COUNT(*) AS skills_number
    FROM skills_job_dim
    GROUP BY
        skill_id
    ) AS sjd ON
    sjd.skill_id = skd.skill_id
GROUP BY
    skd.skill_id,
    sjd.skills_number
ORDER BY 
    times_skill DESC
LIMIT 5

-- withe CTE:
-- just like subquerie, CTE is used to pre-calculating the final result
WITH skills_count AS (
    SELECT 
        skill_id,
        COUNT(*) AS skills_number
    FROM skills_job_dim
    GROUP BY
        skill_id
)
SELECT 
    s.skill_id,
    s.skills AS skill_name,
    skc.skills_number AS times_as_skill_required
FROM skills_dim AS s
LEFT JOIN skills_count AS skc ON
    skc.skill_id = s.skill_id
ORDER BY
    times_as_skill_required DESC
LIMIT 5