SELECT
    T1.id,
    CASE
        WHEN T1.p_id IS NULL THEN 'Root'
        WHEN EXISTS (
            SELECT 1
            FROM Tree T2
            WHERE T2.p_id = T1.id
        ) THEN 'Inner'
        ELSE 'Leaf'
    END AS type
FROM Tree T1;