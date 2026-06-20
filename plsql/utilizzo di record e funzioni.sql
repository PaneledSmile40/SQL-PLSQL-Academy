DECLARE
    v_target_job_id     VARCHAR2(10) := 'AD_PRES';  
    
    CURSOR c_employees ( p_job_id VARCHAR2 ) IS
        SELECT employee_id, first_name, last_name, salary, commission_pct, job_id
        FROM employees empl
        WHERE empl.job_id = p_job_id
        FOR UPDATE OF empl.salary, empl.commission_pct;
    
    TYPE t_statistiche IS RECORD (
        righe_esaminate     NUMBER := 0,
        righe_elaborate     NUMBER := 0,
        righe_con_errori    NUMBER := 0,
        righe_saltate       NUMBER := 0
    );
    
    stats               t_statistiche;
    v_new_salary        employees.salary%TYPE;
    v_new_commission    employees.commission_pct%TYPE;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== ELABORAZIONE DIPENDENTI CON JOB_ID = ' || v_target_job_id || ' ===');
    DBMS_OUTPUT.PUT_LINE(' ');
    
    FOR emp_rec IN c_employees(v_target_job_id) LOOP
        stats.righe_esaminate := stats.righe_esaminate + 1;
        
        BEGIN
            DBMS_OUTPUT.PUT_LINE('--- DIPENDENTE: ' || emp_rec.first_name || ' ' || emp_rec.last_name || ' (ID: ' || emp_rec.employee_id || ') ---');
            
            IF emp_rec.first_name IS NULL OR TRIM(emp_rec.first_name) = '' THEN
                RAISE_APPLICATION_ERROR(-20001, 'Il nome del dipendente è NULL o vuoto!');
            END IF;
            
            IF emp_rec.last_name IS NULL OR TRIM(emp_rec.last_name) = '' THEN
                RAISE_APPLICATION_ERROR(-20002, 'Il cognome del dipendente è NULL o vuoto!');
            END IF;
            
            IF emp_rec.salary IS NULL OR emp_rec.salary <= 0 THEN
                RAISE_APPLICATION_ERROR(-20003, 'Il salario del dipendente è NULL o non positivo!');
            END IF;
            
            v_new_salary := emp_rec.salary * 1.05;
            
            v_new_salary := salary_limit_check(v_target_job_id, v_new_salary);

            v_new_commission := CASE 
                WHEN emp_rec.commission_pct IS NULL OR emp_rec.commission_pct = 0 THEN 0.03
                ELSE emp_rec.commission_pct + 0.03
            END;
            
            DBMS_OUTPUT.PUT_LINE('=== DATI ORIGINALI ===');
            DBMS_OUTPUT.PUT_LINE('Nome: ' || emp_rec.first_name || ' ' || emp_rec.last_name);
            DBMS_OUTPUT.PUT_LINE('Salario originale: ' || emp_rec.salary);
            DBMS_OUTPUT.PUT_LINE('Commissione originale: ' || 
                CASE 
                    WHEN emp_rec.commission_pct IS NULL OR emp_rec.commission_pct = 0 THEN 'Nessuna Commissione'
                    ELSE TO_CHAR(emp_rec.commission_pct * 100, 'FM999.00') || '%'
                END);
            
            UPDATE employees
            SET salary = v_new_salary,
                commission_pct = v_new_commission
            WHERE CURRENT OF c_employees;

            DBMS_OUTPUT.PUT_LINE(' ');
            DBMS_OUTPUT.PUT_LINE('=== DATI AGGIORNATI ===');
            DBMS_OUTPUT.PUT_LINE('Nome: ' || emp_rec.first_name || ' ' || emp_rec.last_name);
            DBMS_OUTPUT.PUT_LINE('Nuovo salario: ' || v_new_salary);
            DBMS_OUTPUT.PUT_LINE('Nuova commissione: ' || TO_CHAR(v_new_commission * 100, 'FM999.00') || '%');
            
            DBMS_OUTPUT.PUT_LINE('Elaborazione completata per questo dipendente.');
            stats.righe_elaborate := stats.righe_elaborate + 1;
            
        EXCEPTION
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('Errore: ' || SQLERRM);
                DBMS_OUTPUT.PUT_LINE('Dipendente saltato a causa dell''errore.');
                stats.righe_con_errori := stats.righe_con_errori + 1;
                stats.righe_saltate := stats.righe_saltate + 1;
        END;
        
        DBMS_OUTPUT.PUT_LINE(' '); 
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('=== STATISTICHE DI ELABORAZIONE ===');
    DBMS_OUTPUT.PUT_LINE('Righe totali esaminate: ' || stats.righe_esaminate);
    DBMS_OUTPUT.PUT_LINE('Righe elaborate con successo: ' || stats.righe_elaborate);
    DBMS_OUTPUT.PUT_LINE('Righe con errori: ' || stats.righe_con_errori);
    DBMS_OUTPUT.PUT_LINE('Righe saltate: ' || stats.righe_saltate);
    DBMS_OUTPUT.PUT_LINE(' ');
    
    -- IF stats.righe_esaminate > 0 THEN
    --     DBMS_OUTPUT.PUT_LINE('=== PERCENTUALI DI ELABORAZIONE ===');
    --     DBMS_OUTPUT.PUT_LINE('Tasso di successo: ' || 
    --         ROUND((stats.righe_elaborate / stats.righe_esaminate) * 100, 2) || '%');
    --     DBMS_OUTPUT.PUT_LINE('Tasso di errore: ' || 
    --         ROUND((stats.righe_con_errori / stats.righe_esaminate) * 100, 2) || '%');
    -- ELSE
    --     DBMS_OUTPUT.PUT_LINE('ATTENZIONE: Nessuna riga esaminata con job_id = ' || v_target_job_id);
    -- END IF;
    
    -- IF stats.righe_esaminate != (stats.righe_elaborate + stats.righe_saltate) THEN
    --     DBMS_OUTPUT.PUT_LINE(' ');
    --     DBMS_OUTPUT.PUT_LINE('ATTENZIONE: Inconsistenza nelle statistiche rilevata!');
    --     DBMS_OUTPUT.PUT_LINE('Differenza: ' || 
    --         (stats.righe_esaminate - stats.righe_elaborate - stats.righe_saltate));
    -- END IF;
      
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Errore imprevisto durante l''elaborazione: ' || SQLERRM);

END;
/