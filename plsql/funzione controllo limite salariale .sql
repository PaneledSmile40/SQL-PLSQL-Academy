-- Funzione per controllare e regolare il salario entro i limiti
CREATE OR REPLACE FUNCTION salary_limit_check(
    p_job_id VARCHAR2,
    p_proposed_salary NUMBER
) RETURN NUMBER IS
    v_min_salary        jobs.min_salary%TYPE;
    v_max_salary        jobs.max_salary%TYPE;
    v_adjusted_salary   NUMBER;
BEGIN
    
    SELECT min_salary, max_salary
    INTO v_min_salary, v_max_salary
    FROM jobs
    WHERE job_id = p_job_id;
    
    IF p_proposed_salary > v_max_salary THEN
        v_adjusted_salary := v_max_salary;
        DBMS_OUTPUT.PUT_LINE('AVVISO: Salario superiore al massimo (' || v_max_salary || 
                           '), impostato il limite massimo.');
    ELSIF p_proposed_salary < v_min_salary THEN
        v_adjusted_salary := v_min_salary;
        DBMS_OUTPUT.PUT_LINE('AVVISO: Salario inferiore al minimo (' || v_min_salary || 
                           '), impostato il limite minimo.');
    ELSE
        v_adjusted_salary := p_proposed_salary;
    END IF;
    
    RETURN v_adjusted_salary;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20004, 'Job ID non trovato: ' || p_job_id);
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20006, 'Errore nella regolazione del salario: ' || SQLERRM);
END salary_limit_check;
/