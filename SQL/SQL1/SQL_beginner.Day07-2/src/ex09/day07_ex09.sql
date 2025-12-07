WITH AgeStats AS (
    SELECT
        address,
        MAX(age::numeric) AS max_age,
        MIN(age::numeric) AS min_age,
        ROUND(AVG(age::numeric), 2) AS average
    FROM
        person
    GROUP BY
        address
),
Calculated AS (
    SELECT
        address,
        ROUND((max_age - (min_age / max_age)), 2) AS formula,
        average
    FROM
        AgeStats
)
SELECT
    address,
    formula,
    average,
    CASE
        WHEN formula > average THEN 'true'
        ELSE 'false'
    END AS comparison
FROM
    Calculated
ORDER BY
    address;
