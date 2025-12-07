SELECT 
    gd.generated_date AS missing_date
FROM 
    v_generated_dates gd
EXCEPT 
SELECT 
    pv.visit_date
FROM 
    person_visits pv
ORDER BY 
    missing_date;