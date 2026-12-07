WITH CTE AS (
    SELECT 
        product_id,
        MIN(year) AS first_year
    FROM Sales
    GROUP BY product_id
)
SELECT 
    C.product_id,
    C.first_year,
    S.quantity,
    S.price
FROM Sales S
INNER JOIN CTE C ON C.product_id = S.product_id AND C.first_year = S.year;

