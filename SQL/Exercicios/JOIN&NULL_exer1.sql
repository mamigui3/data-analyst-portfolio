/*
Exercício 3 — Finance: clientes sem contas
Fácil / intermédio
 JOIN


Tabelas: customers e accounts

Objetivo: identificar clientes ativos que ainda não possuem uma conta bancária.

*/
SELECT
    customers.customer_id,
    customers.first_name,
    customers.last_name,
    customers.email,
    customers.customer_status

FROM 
    customers
LEFT JOIN accounts ON
    accounts.customer_id = customers.customer_id
WHERE
    customers.customer_status = 'Active' AND 
    accounts.account_id IS NULL
ORDER BY
    customers.last_name