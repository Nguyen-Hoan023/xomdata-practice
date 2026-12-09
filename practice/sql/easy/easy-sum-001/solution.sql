-- Xom Data · Revenue from delivered orders
-- Problem: https://xomdata.com/practice/easy-sum-001
-- Solved: 2026-12-09

SELECT 
    sum(total_amount) as total_revenue
FROM orders
where status = 'Delivered'
