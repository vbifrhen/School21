SELECT 
    m.pizza_name, m.price, pi.name AS pizzeria_name, pv.visit_date
FROM 
    person_visits pv
INNER JOIN 
    pizzeria pi ON pi.id = pv.pizzeria_id
INNER JOIN 
    menu m ON m.pizzeria_id = pi.id AND price BETWEEN 800 AND 1000
INNER JOIN 
    person pe ON pv.person_id = pe.id
WHERE 
    pe.name = 'Kate'
ORDER BY 
    1, 2, 3;
