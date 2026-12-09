WITH TEMP AS (
    SELECT
        visited_on,
        SUM(amount) AS daily_amount
    FROM Customer
    GROUP BY visited_on
),

WINDOW_DATA AS (
    SELECT
        visited_on,

        SUM(daily_amount) OVER (
            ORDER BY visited_on
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS amount,

        AVG(daily_amount) OVER (
            ORDER BY visited_on
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ) AS average_amount,

        ROW_NUMBER() OVER (
            ORDER BY visited_on
        ) AS rn

    FROM TEMP
)

SELECT
    visited_on,
    amount,
    ROUND(average_amount, 2) AS average_amount
FROM WINDOW_DATA
WHERE rn >= 7
ORDER BY visited_on;