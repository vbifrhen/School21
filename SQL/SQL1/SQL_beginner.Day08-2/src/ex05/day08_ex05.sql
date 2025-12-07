
-- User 1, User 2--
BEGIN;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

-- User 1 --
SELECT sum(rating) FROM pizzeria;

-- User 2 --
INSERT INTO pizzeria(id, name, rating) VALUES (10, 'Kazan Pizza', 5);
COMMIT;

-- User 1 --
SELECT sum(rating) FROM pizzeria;
COMMIT;

-- User 1, User 2--
SELECT sum(rating) FROM pizzeria;

