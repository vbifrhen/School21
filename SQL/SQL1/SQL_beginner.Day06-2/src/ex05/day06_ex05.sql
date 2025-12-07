
COMMENT ON TABLE person_discounts IS 'Table storing discounts for persons in specific pizzerias.';


COMMENT ON COLUMN person_discounts.id IS 'Primary key of the table. Unique identifier for each discount record.';
COMMENT ON COLUMN person_discounts.person_id IS 'Foreign key referring to the person table. Identifies the person receiving the discount.';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Foreign key referring to the pizzeria table. Identifies the pizzeria where the discount is applied.';
COMMENT ON COLUMN person_discounts.discount IS 'Discount value in percent applied to the person for the pizzeria. Must be between 0 and 100 percent.';

SELECT count(*) = 5 as check FROM pg_description WHERE objoid = 'person_discounts'::regclass