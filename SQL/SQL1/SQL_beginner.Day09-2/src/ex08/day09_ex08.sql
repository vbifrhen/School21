CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop INTEGER DEFAULT 10)
RETURNS TABLE(fibonacci_number INTEGER) AS $$
DECLARE
    a INTEGER := 0;
    b INTEGER := 1;
    next INTEGER;
BEGIN
    RETURN QUERY SELECT a AS fibonacci_number;
    RETURN QUERY SELECT b AS fibonacci_number;
    
    LOOP
        next := a + b;
        IF next >= pstop THEN
            EXIT;
        END IF;
        RETURN QUERY SELECT next AS fibonacci_number;
        a := b;
        b := next;
    END LOOP;
END;
$$ LANGUAGE plpgsql;

select * from fnc_fibonacci(20);
select * from fnc_fibonacci();