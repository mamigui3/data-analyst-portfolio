/*
Exercício 1 — Finance: análise de transações
Fácil Agregações e NULL

Tabelas: transactions

Objetivo: analisar a qualidade e o volume das transações concluídas.
*/
SELECT 
	transaction_type,
	COUNT(*) AS transactions_numb,
	COUNT(amount) AS transactions_with_amount,
	-- We subtract the count of the amount from the total 
	-- count to determine the number of null values, 
	-- since counting only the null values ​​would always yield a result of 0.
	COUNT(*) - COUNT(amount) AS transactions_number_null,
	SUM(amount) AS total_amount,
	AVG(amount) AS amount_averange
FROM 
	transactions
WHERE 
	transaction_status = 'Completed'
GROUP BY
	transaction_type
ORDER BY 
	total_amount DESC