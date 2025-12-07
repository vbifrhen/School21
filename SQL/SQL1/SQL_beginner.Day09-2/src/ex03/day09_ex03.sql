DROP TRIGGER IF EXISTS trg_person_insert_audit ON person;
DROP TRIGGER IF EXISTS trg_person_update_audit ON person;	
DROP TRIGGER IF EXISTS trg_person_delete_audit ON person;
-- DROP TRIGGER IF EXISTS trg_person_audit ON person;

DROP FUNCTION IF EXISTS fnc_trg_person_insert_audit();
DROP FUNCTION IF EXISTS fnc_trg_person_update_audit();
DROP FUNCTION IF EXISTS fnc_trg_person_delete_audit();
-- DROP FUNCTION IF EXISTS fnc_trg_person_audit();


TRUNCATE TABLE person_audit;

CREATE OR REPLACE FUNCTION fnc_trg_person_audit()
RETURNS TRIGGER AS $$
DECLARE
    audit_type CHAR(1);  
    person_id BIGINT;   
    person_name VARCHAR; 
    person_age INTEGER; 
    person_gender VARCHAR; 
    person_address VARCHAR;
BEGIN
    -- Установка значений в зависимости от типа операции
    IF (TG_OP = 'INSERT') THEN
        audit_type := 'I';
        person_id := NEW.id;
        person_name := NEW.name;
        person_age := NEW.age;
        person_gender := NEW.gender;
        person_address := NEW.address;
    ELSE
		person_id := OLD.id;
        person_name := OLD.name;
        person_age := OLD.age;
        person_gender := OLD.gender;
        person_address := OLD.address;
		IF (TG_OP = 'UPDATE') THEN
        	audit_type := 'U';
    	ELSIF (TG_OP = 'DELETE') THEN
        	audit_type := 'D';
		END IF;
    END IF;

    INSERT INTO person_audit (
        created, 
        type_event, 
        row_id, 
        name, 
        age, 
        gender, 
        address
    ) VALUES (
        NOW(),              
        audit_type,         
        person_id,          
        person_name,        
        person_age,         
        person_gender,      
        person_address      
    );

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_person_audit
AFTER INSERT OR UPDATE OR DELETE ON person
FOR EACH ROW
EXECUTE FUNCTION fnc_trg_person_audit();

-- SELECT * FROM person_audit;

INSERT INTO person(id, name, age, gender, address)  
VALUES (10,'Damir', 22, 'male', 'Irkutsk');

UPDATE person SET name = 'Bulat' WHERE id = 10;
UPDATE person SET name = 'Damir' WHERE id = 10;

DELETE FROM person WHERE id = 10;
