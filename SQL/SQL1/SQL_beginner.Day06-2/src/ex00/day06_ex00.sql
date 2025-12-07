CREATE TABLE person_discounts (
    id SERIAL PRIMARY KEY,
    person_id INT CONSTRAINT fk_person_discounts_person_id REFERENCES person(id),
    pizzeria_id INT CONSTRAINT fk_person_discounts_pizzeria_id REFERENCES pizzeria(id),
    discount NUMERIC(5, 2)
);



select count(*) = 1 as check from pg_tables where tablename = 'person_discounts'