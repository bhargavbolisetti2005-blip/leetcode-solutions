SELECT 
   person_name
FROM (
SELECT
    person_name,
    turn,
    SUM(weight) OVER(
        ORDER BY turn
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_weight
FROM Queue) AS X
WHERE running_weight <= 1000
ORDER BY turn DESC
LIMIT 1