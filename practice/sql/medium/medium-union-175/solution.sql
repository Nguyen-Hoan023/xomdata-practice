-- Xom Data · Summary of issues to handle
-- Problem: https://xomdata.com/practice/medium-union-175
-- Solved: 2026-12-10

WITH issues AS (
    SELECT 'Complaint' AS type, COUNT(*) AS quantity
    FROM complaints
    WHERE status = 'Pending'

    UNION ALL

    SELECT 'Cancelled Order', COUNT(*)
    FROM orders
    WHERE status = 'Cancelled'

    UNION ALL

    SELECT 'Out of Stock Product', COUNT(*)
    FROM products
    WHERE status = 'Out of Stock'
)
SELECT
    type,
    quantity,
    ROUND(quantity * 100.0 / NULLIF(SUM(quantity) OVER (), 0), 2) AS pct_of_total,
    RANK() OVER (ORDER BY quantity DESC) AS rank_pos,
    ROUND(
        SUM(quantity) OVER (ORDER BY quantity DESC, type) * 100.0
        / NULLIF(SUM(quantity) OVER (), 0),
        2
    ) AS cumulative_pct
FROM issues
ORDER BY rank_pos, type;
