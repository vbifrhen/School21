-- 1 User, 2 User --
BEGIN;

-- 1 User --
UPDATE pizzeria SET rating = 5 WHERE id = 1;

-- 2 User --
UPDATE pizzeria SET rating = 5 WHERE id = 2;

-- 1 User --
UPDATE pizzeria SET rating = 2 WHERE id = 2;

-- 2 User --
UPDATE pizzeria SET rating = 2 WHERE id = 1;

-- 1 User, 2 User --
COMMIT;
