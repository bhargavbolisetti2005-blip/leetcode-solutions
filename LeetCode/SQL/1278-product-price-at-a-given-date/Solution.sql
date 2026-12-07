SELECT
    P.product_id,
    CASE
        WHEN P.change_date IS NOT NULL
            THEN P.new_price
        ELSE 10
    END AS price
FROM Products P
JOIN (
    SELECT
        product_id,
        MAX(change_date) AS latest_date
    FROM Products
    WHERE change_date <= '2019-08-16'
    GROUP BY product_id
) L
ON P.product_id = L.product_id
AND P.change_date = L.latest_date

UNION

SELECT
    product_id,
    10 AS price
FROM Products
GROUP BY product_id
HAVING MIN(change_date) > '2019-08-16';