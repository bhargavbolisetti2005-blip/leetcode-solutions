# Write your MySQL query statement below
SELECT
  ROUND(SUM(IF(order_date = customer_pref_delivery_date,1,0))/COUNT(*) * 100,2) AS immediate_percentage
FROM (
    SELECT *, RANK() OVER(PARTITION BY customer_id ORDER BY order_date) as rnk
    FROM Delivery
) temp
WHERE rnk = 1