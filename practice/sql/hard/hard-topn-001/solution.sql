-- Xom Data · Top 3 products by sales in each category
-- Problem: https://xomdata.com/practice/hard-topn-001
-- Solved: 2026-12-11

WITH rank as(
    SELECT category,
            name as product_name,
            units_sold,
            DENSE_RANK() OVER(PARTITION BY category ORDER BY units_sold desc ) as rank_in_cat
    from products
)
SELECT category,
        product_name,
        units_sold,
        rank_in_cat
FROM rank
WHERE rank_in_cat <= 3
ORDER BY category asc, rank_in_cat asc, product_name asc;
