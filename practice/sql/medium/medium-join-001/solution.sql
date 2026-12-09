-- Xom Data · Customer spending per order
-- Problem: https://xomdata.com/practice/medium-join-001
-- Solved: 2026-12-09

with thong_ke as (
    SELECT
    c.id,
    c.full_name,
    count(o.id) as order_count,
    COALESCE(SUM(o.total_amount), 0) as total_spending,
    COALESCE(ROUND(avg(total_amount), 0), 0) as avg_order_value
from customers c
    LEFT JOIN orders o ON o.customer_id = c.id
    GROUP BY c.id, c.full_name
)
SELECT full_name,
         order_count,
         total_spending,
         avg_order_value,
         ROW_NUMBER() OVER(ORDER BY total_spending desc, full_name asc) as spending_rank
from thong_ke 
ORDER BY spending_rank
