CREATE OR REPLACE FUNCTION fnc_person_visits_and_eats_on_date(
    IN pperson VARCHAR DEFAULT 'Dmitriy',
    IN pprice NUMERIC DEFAULT 500,
    IN pdate DATE DEFAULT '2022-01-08'
)
RETURNS TABLE (
    pizzeria_name VARCHAR,
    pizza_name VARCHAR,
    pizza_price NUMERIC
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        p.name AS pizzeria_name,
        m.pizza_name AS pizza_name,
        m.price AS pizza_price
    FROM 
        person_visits pv
    INNER JOIN 
        pizzeria p ON pv.pizzeria_id = p.id
    INNER JOIN 
        menu m ON p.id = m.pizzeria_id
    WHERE 
        pv.person_id = (SELECT id FROM person WHERE name = pperson)
        AND m.price < pprice
        AND pv.visit_date = pdate;
END;
$$ LANGUAGE plpgsql;


SELECT * FROM fnc_person_visits_and_eats_on_date(pprice := 800);

SELECT * FROM fnc_person_visits_and_eats_on_date(pperson := 'Anna', pprice := 1300, pdate := '2022-01-01');
