-- Xom Data · Candidates not yet interviewed
-- Problem: https://xomdata.com/practice/medium-leftjoin-031
-- Solved: 2026-12-09

SELECT
    c.full_name,
    c.email,
    c.application_date,
    ROW_NUMBER() OVER (ORDER BY c.application_date ASC, c.full_name ASC) AS queue_position,
         ROUND(
        CAST(PERCENT_RANK() OVER (ORDER BY c.application_date ASC, c.full_name ASC) * 100 AS NUMERIC),
        2
    ) AS older_than_pct
FROM candidates c
LEFT JOIN interviews i ON i.candidate_id = c.id
WHERE i.candidate_id IS NULL
ORDER BY queue_position;
