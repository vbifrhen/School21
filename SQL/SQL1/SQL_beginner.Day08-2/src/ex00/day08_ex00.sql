-- 1 User --
BEGIN;
UPDATE pizzeria SET rating = 5 WHERE name = 'Pizza Hut';
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- 2 User --
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- 1 User --
COMMIT;

-- 2 User --
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';