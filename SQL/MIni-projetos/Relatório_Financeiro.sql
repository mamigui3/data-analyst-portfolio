-- Transactions summary:
/* We create a CTE (Common Table Expression)
   to aggregate transactions by account_id,
   preventing row multiplication when joining tables.  */
WITH transactions_summary AS (
	SELECT
			account_id,
			COUNT(*) AS transactions_number, -- count the number of transactions per account
			SUM(amount) AS total_transactions_amount -- calculate the total transactions amount per account
	FROM transactions
	-- on this condition we filter to get all completed transactions.
	WHERE
			transaction_status = 'Completed'
	-- Group the results by account_id.
	GROUP BY
			account_id
)
SELECT
	customers.customer_id,
	customers.first_name,
	customers.last_name,
	customers.customer_status,
	COUNT(accounts.account_id) AS accounts_number, 
	-- Count the total number of accounts per customer.
	SUM(accounts.balance) AS total_balance, 
	-- Calculate the total balance of all accounts per customer.
	SUM(transactions_summary.transactions_number) AS transactions_number, 
	-- Calculate the total number of transactions per customer.
	SUM(transactions_summary.total_transactions_amount) AS total_transactions_amount 
	-- Calculate the total transaction amount per customer.
FROM customers
INNER JOIN accounts ON
	accounts.customer_id = customers.customer_id
-- We use LEFT JOIN to keep all active accounts,
-- even when they have no completed transactions.
-- Unmatched accounts return NULL values from the CTE.
LEFT JOIN transactions_summary ON 
	transactions_summary.account_id = accounts.account_id
-- We filter the results to include only active accounts
-- and active customers.
WHERE
	accounts.account_status = 'Active' AND customers.customer_status = 'Active'
GROUP BY
	customers.customer_id
-- We filter grouped results to include customers
-- with a total account balance greater than 5000
-- and at least 5 completed transactions.
HAVING
	/*SUM(accounts.balance) > 5000 AND */SUM(transactions_summary.transactions_number) <= 5
-- Finally, we sort the results by total transaction amount
-- in descending order.
ORDER BY
	total_transactions_amount DESC
