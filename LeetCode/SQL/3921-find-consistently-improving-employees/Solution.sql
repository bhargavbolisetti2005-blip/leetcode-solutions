WITH ranked AS (
    SELECT
        employee_id,
        review_date,
        rating,
        ROW_NUMBER() OVER (
            PARTITION BY employee_id
            ORDER BY review_date DESC
        ) AS rn
    FROM performance_reviews
),

employee_reviews AS (
    SELECT
        employee_id,
        MAX(CASE WHEN rn = 1 THEN rating END) AS latest_rating,
        MAX(CASE WHEN rn = 2 THEN rating END) AS middle_rating,
        MAX(CASE WHEN rn = 3 THEN rating END) AS earliest_rating,
        COUNT(*) AS review_count
    FROM ranked
    WHERE rn <= 3
    GROUP BY employee_id
)

SELECT 
    E.employee_id,
    M.name,
    (E.latest_rating - E.earliest_rating) AS improvement_score
FROM employee_reviews E
JOIN employees M
    ON M.employee_id = E.employee_id
WHERE E.review_count = 3
  AND E.earliest_rating < E.middle_rating
  AND E.middle_rating < E.latest_rating
ORDER BY improvement_score DESC, M.name