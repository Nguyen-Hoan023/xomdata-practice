-- Xom Data · Get product name and price
-- Problem: https://xomdata.com/practice/easy-select-002
-- Solved: 2026-11-01

select DISTINCT name, 
                price
FROM products
GROUP BY name, price 
ORDER BY name asc
