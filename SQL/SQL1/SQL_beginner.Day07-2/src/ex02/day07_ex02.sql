WITH Orders AS (
    SELECT 
        p.name AS name,
        COUNT(*) AS count,
        'order' AS action_type
    FROM person_order 
	INNER JOIN menu m on person_order.menu_id = m.id
    INNER JOIN pizzeria p on m.pizzeria_id = p.id
    GROUP BY 
        p.name
    ORDER BY 
        count DESC
    LIMIT 3
),
Visits AS (
    SELECT 
        p.name AS name,
        COUNT(*) AS count,
        'visit' AS action_type
    FROM 
        person_visits pv
    INNER JOIN
        pizzeria p ON pv.pizzeria_id = p.id
    GROUP BY 
        p.name
    ORDER BY 
        count DESC
    LIMIT 3
),
Combined AS (
    SELECT name, count, action_type
    FROM Orders
    UNION ALL
    SELECT name, count, action_type
    FROM Visits
)
SELECT 
    name,
    count,
    action_type
FROM 
    Combined
ORDER BY 
    3, 2 DESC;
