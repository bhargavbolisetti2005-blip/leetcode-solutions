SELECT
    P.product_id,
    P.product_name
FROM Product P
WHERE EXISTS (
    SELECT 1
    FROM Sales S
    WHERE S.product_id = P.product_id
      AND S.sale_date BETWEEN '2019-01-01' AND '2019-03-31'
)
AND NOT EXISTS (
    SELECT 1
    FROM Sales S
    WHERE S.product_id = P.product_id
      AND (
          S.sale_date < '2019-01-01'
          OR S.sale_date > '2019-03-31'
      )
);