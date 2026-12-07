SELECT
    D.name AS Department,
    X.name AS Employee,
    X.salary AS Salary
FROM (
    SELECT
        id,
        name,
        salary,
        departmentId,
        DENSE_RANK() OVER (
            PARTITION BY departmentId
            ORDER BY salary DESC
        ) AS rnk
    FROM Employee
) X
JOIN Department D
    ON X.departmentId = D.id
WHERE X.rnk <= 3;