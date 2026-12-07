SELECT
    ROUND(COUNT(DISTINCT player_id) / 
    (SELECT COUNT(DISTINCT player_id) FROM Activity),2) AS fraction
FROM (
    SELECT
        F.player_id,
        F.first_date,
        A2.event_date AS next_day
    FROM (
        SELECT
            player_id,
            MIN(event_date) AS first_date
        FROM Activity
        GROUP BY player_id
    ) F
    JOIN Activity A2
        ON F.player_id = A2.player_id
        AND A2.event_date = DATE_ADD(F.first_date, INTERVAL 1 DAY)
) X;