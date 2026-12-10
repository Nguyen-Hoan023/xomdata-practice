-- Xom Data · Average score per subject
-- Problem: https://xomdata.com/practice/medium-groupby-027
-- Solved: 2026-12-10

with thong_ke_sv as (
    SELECT 
            s.subject_name,
            s.credits,
            COUNT(g.id) as student_count,
            ROUND(CAST(AVG(g.final_score) AS NUMERIC), 2) AS avg_score,
            ROUND(CAST(SUM(CASE WHEN final_score >=5 THEN 1 ELSE 0  END) * 100.0 / COUNT(g.id) AS NUMERIC), 2) as pass_rate
    from subjects s
    LEFT JOIN grades g ON g.subject_id = s.id
    GROUP BY s.id, s.subject_name, s.credits
)
SELECT 
        subject_name,
        credits,
        student_count,
        avg_score,
        pass_rate,
        RANK() OVER(ORDER BY avg_score desc ) as rank_by_avg,
        NTILE(4) OVER(ORDER BY avg_score desc, subject_name asc) as difficulty_quartile
FROM thong_ke_sv
ORDER BY rank_by_avg, difficulty_quartile;
