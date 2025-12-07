-- 1 User --
SHOW TRANSACTION ISOLATION LEVEL;

-- 2 User --
SHOW TRANSACTION ISOLATION LEVEL;

-- 1 User --
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;

-- 2 User --
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;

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