-- Xom Data · Multi-level profit margin analysis
-- Problem: https://xomdata.com/practice/hard-multicte-001
-- Solved: 2026-12-11

with product_smr as (
    SELECT
        p.category,
        p.name as product_name,
        SUM(o.quantity * o.price) as revenue,
        SUM(o.quantity * p.unit_cost) as cost
    FROM products p
        LEFT JOIN orders o ON o.product_id = p.id
    GROUP BY p.id, p.category, p.name
),
profit_total as(
SELECT
    category,
    product_name,
    revenue,
    cost,
    revenue - cost as profit
from product_smr
)
SELECT
    category,
    product_name,
    revenue,
    cost,
    profit,
    ROUND(profit * 100.0 / NULLIF(revenue, 0), 2) as margin_pct,
    DENSE_RANK() OVER(PARTITION BY category ORDER BY profit DESC ) as rank_in_cat,
    ROUND(profit * 100.0 / NULLIF(max(profit)OVER(PARTITION BY category), 0), 2 ) as pct_of_top_in_cat
FROM profit_total
ORDER BY category, rank_in_cat, product_name;
