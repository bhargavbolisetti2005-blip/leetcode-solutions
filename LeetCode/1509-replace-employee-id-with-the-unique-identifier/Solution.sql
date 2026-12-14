# Write your MySQL query statement below
SELECT
  unique_id,
  name
FROM Employees EP LEFT JOIN EmployeeUNI EU
ON EP.id = EU.id

