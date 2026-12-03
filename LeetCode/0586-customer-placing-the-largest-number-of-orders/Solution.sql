# Write your MySQL query statement below
WITH CTE AS(
SELECT
  customer_number,
  COUNT(order_number) AS NUMORD
FROM Orders
GROUP BY customer_number
)
SELECT 
   customer_number
FROM CTE
WHERE NUMORD = (SELECT MAX(NUMORD) FROM CTE)