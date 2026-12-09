SELECT 
    S.user_id,
    ROUND(
        IF(
            COUNT(C.action) = 0,
            0,
            SUM(
                CASE
                    WHEN C.action = 'confirmed' THEN 1
                    ELSE 0
                END
            ) / COUNT(C.action)
        ),
        2
    ) AS confirmation_rate
FROM Signups S
LEFT JOIN Confirmations C 
    ON C.user_id = S.user_id
GROUP BY S.user_id;