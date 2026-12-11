-- Xom Data · YoY and QoQ sales growth
-- Problem: https://xomdata.com/practice/hard-yoy-001
-- Solved: 2026-12-11

with lagged as (
        SELECT
                year,
                quarter,
                revenue,
                LAG(revenue, 1) OVER(ORDER BY year,quarter) as prev_quarter_revenue,
                LAG(revenue, 4) OVER(ORDER BY year,quarter) as prev_year_revenue
        FROM quarterly_sales
)
SELECT 
        year,
        quarter,
        revenue,
        prev_quarter_revenue,
        prev_year_revenue,
        ROUND((revenue - prev_quarter_revenue) * 100.0 / NULLIF(prev_quarter_revenue, 0), 2) AS qoq_pct,
        ROUND((revenue - prev_year_revenue)    * 100.0 / NULLIF(prev_year_revenue, 0),    2) AS yoy_pct
from lagged
ORDER BY year, quarter;
