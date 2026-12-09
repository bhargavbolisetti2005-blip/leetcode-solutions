WITH POSITIVE AS (
    SELECT
        patient_id,
        MIN(test_date) AS first_positive_date
    FROM covid_tests
    WHERE result = 'Positive'
    GROUP BY patient_id
),

NEGATIVE AS (
    SELECT
    P.patient_id,
    MIN(C.test_date) AS first_negative_date
FROM POSITIVE P
JOIN covid_tests C
    ON P.patient_id = C.patient_id
WHERE C.result = 'Negative'
  AND C.test_date > P.first_positive_date
GROUP BY P.patient_id
)

SELECT
    H.patient_id,
    H.patient_name,
    H.age,
    DATEDIFF(N.first_negative_date, P.first_positive_date) AS recovery_time
FROM POSITIVE P
INNER JOIN NEGATIVE N ON P.patient_id = N.patient_id
INNER JOIN patients H ON H.patient_id = P.patient_id
WHERE N.first_negative_date > P.first_positive_date
ORDER BY recovery_time, H.patient_name;