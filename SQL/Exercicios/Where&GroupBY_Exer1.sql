/*
Exercício 2 — Job Postings: procura por profissão
Fácil
 WHERE e GROUP BY

Tabela: job_postings_fact

Objetivo: identificar quais as profissões com maior volume de anúncios.

Cria uma query que apresente o número de anúncios por 
job_title_short, considerando apenas o segundo trimestre de 2023.

*/
SELECT
    job_title_short,
    COUNT(*) AS jobs_number
FROM
    job_postings_fact
WHERE
    job_title_short IS NOT NULL AND
    job_posted_date >= '2023-04-01' AND 
    job_posted_date <= '2023-06-30'
GROUP BY
    job_title_short
ORDER BY
    jobs_number DESC


    