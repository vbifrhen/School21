-- 1 User --
BEGIN;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- 2 User --
BEGIN;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- 1 User --
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- 2 User --
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- 1 User --
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';

-- 2 User --
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';

-- 1 User --
COMMIT;

-- 2 User --
COMMIT;

-- 1 User --
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- 2 User --
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';