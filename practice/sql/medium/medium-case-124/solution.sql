-- Xom Data · Classify student academic performance
-- Problem: https://xomdata.com/practice/medium-case-124
-- Solved: 2026-12-10

WITH rank_hs as(
    SELECT 
         st.full_name,
         st.student_code, 
         ROUND(CAST(AVG(sr.final_score) AS NUMERIC), 2)  as avg_score
from students st
        LEFT JOIN scores sr ON sr.student_id = st.id
GROUP BY st.full_name, st.student_code 
)
SELECT 
        full_name,
        student_code,
        avg_score,
       CASE
            WHEN avg_score >= 9 THEN 'Excellent'
            WHEN avg_score >= 8 THEN 'Good'
            WHEN avg_score >= 7 THEN 'Fair'
            WHEN avg_score >= 5 THEN 'Average'
            ELSE 'Poor'
        END AS grade,
        DENSE_RANK() OVER(ORDER BY avg_score desc) as class_rank
from rank_hs
ORDER BY avg_score desc, student_code asc
LIMIT 20;
