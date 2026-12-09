-- Xom Data · Basic-plan subscribers
-- Problem: https://xomdata.com/practice/easy-like-001
-- Solved: 2026-12-09

SELECT phone_number,
    full_name,
    plans
from subscribers
where LOWER(plans) LIKE N'%basic%'
GROUP BY phone_number, full_name, plans
ORDER BY full_name ASC;
