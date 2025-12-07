SELECT 
    pe.name AS person_name,
    m.pizza_name,
    m.price,
    ROUND(m.price * (1 - pd.discount / 100), 0) AS discount_price,
    p.name AS pizzeria_name
FROM 
    person_order po
INNER JOIN 
    person pe ON po.person_id = pe.id
INNER JOIN 
    menu m ON po.menu_id = m.id
INNER JOIN 
    pizzeria p ON m.pizzeria_id = p.id
INNER JOIN 
    person_discounts pd ON pe.id = pd.person_id AND p.id = pd.pizzeria_id
ORDER BY 
    1, 2;
