SELECT 
    pi.name AS pizzeria_name
FROM 
    pizzeria pi
INNER JOIN 
    person_visits pv ON pi.id = pv.pizzeria_id
LEFT JOIN 
    person_order po ON pv.person_id = po.person_id AND pv.visit_date = po.order_date
INNER JOIN 
    person pe ON pv.person_id = pe.id
WHERE 
    po.id IS NULL AND pe.name = 'Andrey'
ORDER BY 
    1;
