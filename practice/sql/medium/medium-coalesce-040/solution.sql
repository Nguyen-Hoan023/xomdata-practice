-- Xom Data · Book count and average price by genre
-- Problem: https://xomdata.com/practice/medium-coalesce-040
-- Solved: 2026-12-10

with sx_book as(
    SELECT g.genre_name,
            count(b.id) as book_count,
            COALESCE(ROUND(CAST(AVG(b.price) AS NUMERIC), 0), 0) AS avg_price,
            COALESCE(MIN(b.price), 0) AS min_price,
            COALESCE(MAX(b.price), 0) AS max_price,
            COALESCE(MAX(b.price) - MIN(b.price), 0) as price_range
    from genres g
        LEFT JOIN books b ON b.genre_id = g.id
    GROUP BY g.id, g.genre_name        
)
SELECT 
        genre_name,
        book_count,
        avg_price,
        min_price,
        max_price,
        price_range,
        RANK() OVER(ORDER BY book_count desc) as coverage_rank,
        NTILE(3) OVER(order by book_count desc, genre_name asc) as library_focus
from sx_book
ORDER BY coverage_rank, genre_name;
