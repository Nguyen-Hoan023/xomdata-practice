-- Xom Data · Products more expensive than the category average
-- Problem: https://xomdata.com/practice/medium-subquery-103
-- Solved: 2026-12-10

WITH avg_ct as(
    SELECT product_name,
            category,
            price,
            AVG(price) OVER(PARTITION BY category) as cate_avg
    FROM products      
)
SELECT product_name, category, price,
        ROUND(CAST(price - cate_avg AS NUMERIC), 0) as diff_from_avg,
        ROUND(CAST((price - cate_avg) * 100.0 / NULLIF(cate_avg, 0) AS NUMERIC), 2) as pct_above
FROM avg_ct
where price > cate_avg
ORDER BY pct_above desc, product_name asc;
