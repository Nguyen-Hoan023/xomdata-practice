-- Xom Data · 7-day moving average of revenue
-- Problem: https://xomdata.com/practice/hard-frame-001
-- Solved: 2026-12-11

SELECT 
        date,
        amount as revenue,
        ROUND(
            AVG(amount) OVER(ORDER BY date rows between 6 preceding AND current row  ), 2) as ma7
from daily_revenue
ORDER BY date;
