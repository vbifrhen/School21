SELECT
    p.address AS address,
    pi.name AS name,
    COUNT(po.id) AS count_of_orders
FROM
    person p
INNER JOIN
    person_order po ON p.id = po.person_id
INNER JOIN
    menu m ON po.menu_id = m.id
INNER JOIN
    pizzeria pi ON m.pizzeria_id = pi.id
GROUP BY
    p.address, pi.name
ORDER BY
    1, 2;
