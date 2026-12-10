-- Xom Data · High-rated sellers with many orders
-- Problem: https://xomdata.com/practice/medium-having-019
-- Solved: 2026-12-10

with total_sp as (
    SELECT 
            s.store_name,
            s.reputation_score,
            COUNT(o.id) as order_count
FROM sellers s
    INNER JOIN orders o ON o.seller_id = s.id
WHERE reputation_score >= 4.5
GROUP BY s.id, s.store_name, s.reputation_score    
HAVING COUNT(o.id) >= 3
)
 SELECT store_name,
        reputation_score,
        order_count,
        DENSE_RANK() OVER(ORDER BY order_count desc) as rank_by_orders,
        SUM(order_count) OVER(ORDER BY order_count desc, store_name asc) as cumulative_orders
from total_sp
ORDER BY rank_by_orders, store_name;
