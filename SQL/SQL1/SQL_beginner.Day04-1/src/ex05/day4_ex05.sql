CREATE VIEW v_price_with_discount AS
SELECT 
    p.name AS person_name,
    m.pizza_name,
    m.price,
    CAST
		(m.price - m.price * 0.1 AS INTEGER) AS discount_price
FROM 
    person_order po
INNER JOIN 
    person p ON po.person_id = p.id
INNER JOIN 
    menu m ON po.menu_id = m.id
ORDER BY 
    1, 2;

-- SELECT * FROM v_price_with_discount


