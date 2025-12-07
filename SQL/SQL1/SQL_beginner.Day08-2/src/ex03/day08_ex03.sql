-- 1 User --
BEGIN;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

-- 2 User --
BEGIN;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

-- 1 User --
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- 2 User --
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
COMMIT;

-- 1 User --
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
COMMIT;

-- 1 User --
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- 2 User --
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
