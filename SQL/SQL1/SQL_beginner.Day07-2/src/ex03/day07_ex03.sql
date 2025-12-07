SELECT 
    name,
    SUM(count) AS total_count
FROM (
    SELECT 
        p.name AS name,
        COUNT(*) AS count
    FROM person_order 
	INNER JOIN menu m on person_order.menu_id = m.id
    INNER JOIN pizzeria p on m.pizzeria_id = p.id
    GROUP BY 
        p.name

    UNION ALL

    SELECT 
        p.name AS name,
        COUNT(*) AS count
    FROM 
        person_visits pv
    INNER JOIN
        pizzeria p ON pv.pizzeria_id = p.id
    GROUP BY 
        p.name
) AS Combined
GROUP BY 
    name
ORDER BY 
    2 DESC, 1;
