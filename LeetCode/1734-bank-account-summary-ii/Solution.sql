# Write your MySQL query statement below
SELECT 
U.name,
SUM(T.amount) AS balance
FROM Transactions T
INNER JOIN Users U ON U.account = T.account
GROUP BY U.account
HAVING SUM(T.amount) > 10000;