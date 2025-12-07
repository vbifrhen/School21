-- 1 User, 2 User--
BEGIN;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- 1 User --
SELECT sum(rating) FROM pizzeria;

-- 2 User --
INSERT INTO pizzeria(id, name, rating) VALUES (11, 'Kazan Pizza 2', 4);
COMMIT;

-- 1 User --
SELECT sum(rating) FROM pizzeria;
COMMIT;

-- 1 User, 2 User--
SELECT sum(rating) FROM pizzeria;

