SELECT DISTINCT
    COALESCE(u.name, 'not defined') AS name,
    COALESCE(u.lastname, 'not defined') AS lastname,
    c.name AS currency_name,
    b.money * 
    (CASE 
		WHEN multiplier_t1_date IS NULL 
		THEN table1.multiplier_t2 
		ELSE table1.multiplier_t1
    END) AS currency_in_usd 
FROM 
	(SELECT 
        b.currency_id,
		b.updated AS bal_updated,
        (	SELECT c.updated
            FROM currency c
            WHERE c.id = b.currency_id AND b.updated < c.updated
            ORDER BY c.updated
            LIMIT 1
        ) AS multiplier_t2_date,
	    (	SELECT c.rate_to_usd
            FROM currency c
            WHERE c.id = b.currency_id AND b.updated < c.updated
            ORDER BY c.updated
            LIMIT 1
        ) AS multiplier_t2,
        (	SELECT c.updated
            FROM currency c
            WHERE c.id = b.currency_id AND b.updated > c.updated
            ORDER BY c.updated DESC
            LIMIT 1
        ) AS multiplier_t1_date,
	    (	SELECT c.rate_to_usd
            FROM currency c
            WHERE c.id = b.currency_id AND b.updated > c.updated
            ORDER BY c.updated DESC
            LIMIT 1
        ) AS multiplier_t1
    FROM currency c
    INNER JOIN balance b ON c.id = b.currency_id
    GROUP BY b.currency_id, b.updated
	) AS table1
INNER JOIN balance b ON table1.currency_id = b.currency_id AND table1.bal_updated = b.updated
INNER JOIN currency c on c.id = b.currency_id
LEFT JOIN "user" u ON u.id = b.user_id
ORDER BY 1 DESC, 2, 3;
