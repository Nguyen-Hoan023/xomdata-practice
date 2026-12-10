-- Xom Data · Transaction count and amount by month
-- Problem: https://xomdata.com/practice/medium-datefunction-045
-- Solved: 2026-12-10

with monthly as (
    SELECT 
            TO_CHAR(CAST(transaction_date AS DATE), 'YYYY-MM')  AS month,
            COUNT(*) as  transaction_count,
            sum(amount) as total_amount
    FROM transactions
    GROUP BY TO_CHAR(CAST(transaction_date AS DATE), 'YYYY-MM')
)
SELECT
        month,
        transaction_count,
        total_amount,
        total_amount - LAG(total_amount) over(ORDER BY month) as mom_delta
from monthly
ORDER BY month;
