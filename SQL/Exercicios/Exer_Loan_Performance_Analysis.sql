/*
Exercise: Finance: Loan performance analysis
Advanced Challenge
PRATICE.: CTE + JOIN + Aggregations

Tables: `loans` and `loan_payments`

Professional Context:

The finance department wishes to analyze loan performance and determine the actual amount received through payments made.

The objective is to create an analysis grouped by `loan_type` and `loan_status`.

Requirements:
1. Create a CTE that calculates payments per loan.
2. Consider only payments with `payment_status = 'Paid'`.
3. Join the results with the `loans` table.
4. Do not exclude loans that have no completed payments.
5. Present the values ​​correctly grouped by loan type and loan status.
6. When calculating the average amount received per loan, treat loans with no completed payments as zero.

*/

-- CTE for the preliminary calculation of all loans paid 
WITH p AS (
    SELECT 
    loan_id,
    SUM(payment_amount) AS total_paid
    FROM loan_payments
    WHERE
        payment_status = 'Paid'
    GROUP BY
        loan_id
)
SELECT
    loans.loan_type,
    loans.loan_status,
    -- COUN the loans number
    COUNT(loans.loan_id) AS total_loans,
    -- SUM the loans amount per type or loan status
    SUM(loans.loan_amount) AS total_loan_amount,
    COALESCE(SUM(p.total_loan_payed), 0 ) AS total_loan_payed,
    -- Use COALESCE to convert NULL values ​​to 0; 
    -- this ensures they do not affect the calculation of averages and prevents these values ​​from being "skipped." 
    -- For example, if the total amount paid is 10 across 5 loans, and only 1 loan has not made a payment, 
    -- we must still include it in the calculation—resulting in a value of 2 (since the calculation becomes 10/2).
    AVG(COALESCE(p.total_loan_payed, 0)) AS avg_paid_per_loan, 
    -- I use a CASE statement within the SUM function to assign 
    --a value of 1 to NULL entries, allowing them to be counted;
    -- for example, if there are one or more loans without a payment, 
    --this value will be reflected in the result.
    SUM(
        CASE
            WHEN p.loan_id IS NULL THEN 1
            ELSE 0
        END
    ) AS loans_without_Payment
FROM 
    loans
-- LEFT JOIN to include values without match
LEFT JOIN p ON
    p.loan_id = loans.loan_id
-- In this aggroupation its expected we get the same loa
GROUP BY
    loans.loan_type,
    loans.loan_status
ORDER BY
    loans.loan_type,
    loans.loan_status