SELECT
    D.name AS Department,
    E.name AS Employee,
    E.salary AS Salary
FROM Employee E
JOIN (
    SELECT
        departmentId,
        MAX(salary) AS max_salary
    FROM Employee
    GROUP BY departmentId
) M
    ON E.departmentId = M.departmentId
    AND E.salary = M.max_salary
JOIN Department D
    ON E.departmentId = D.id;