DECLARE
    v_target_job_id     VARCHAR2(10) := 'AD_PRES';  
    
    CURSOR c_employees IS
        SELECT * 
        FROM hr.employees 
        WHERE job_id = v_target_job_id;
    
    emp_rec             hr.employees%ROWTYPE;
    v_new_salary        hr.employees.salary%TYPE;
    v_new_commission    hr.employees.commission_pct%TYPE;
    v_dati_invalidi     BOOLEAN;
    v_count_elaborati   NUMBER := 0;
    v_count_errori      NUMBER := 0;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== ELABORAZIONE DIPENDENTI CON JOB_ID = ' || v_target_job_id || ' ===');
    DBMS_OUTPUT.PUT_LINE(' ');
    
    OPEN c_employees;
    
    LOOP
        FETCH c_employees INTO emp_rec;
        EXIT WHEN c_employees%NOTFOUND;
        
        v_dati_invalidi := FALSE;
        
        DBMS_OUTPUT.PUT_LINE('--- DIPENDENTE: ' || emp_rec.first_name || ' ' || emp_rec.last_name || ' (ID: ' || emp_rec.employee_id || ') ---');

        IF emp_rec.first_name IS NULL OR TRIM(emp_rec.first_name) = '' THEN
            DBMS_OUTPUT.PUT_LINE('ERRORE: Il nome del dipendente è NULL o vuoto.');
            v_dati_invalidi := TRUE;
        END IF;
        
        IF emp_rec.last_name IS NULL OR TRIM(emp_rec.last_name) = '' THEN
            DBMS_OUTPUT.PUT_LINE('ERRORE: Il cognome del dipendente è NULL o vuoto.');
            v_dati_invalidi := TRUE;
        END IF;
        
        IF emp_rec.salary IS NULL OR emp_rec.salary = 0 THEN
            DBMS_OUTPUT.PUT_LINE('ERRORE: Il salario del dipendente è NULL o uguale a zero.');
            v_dati_invalidi := TRUE;
        END IF;

        IF v_dati_invalidi THEN
            DBMS_OUTPUT.PUT_LINE('OPERAZIONE SALTATA per dipendente ' || emp_rec.first_name || ' ' || emp_rec.last_name || ' (ID: ' || emp_rec.employee_id || '): Dati non validi.');
            v_count_errori := v_count_errori + 1;
        ELSE
            v_new_salary := emp_rec.salary * 1.05; 
            v_new_commission := NVL(emp_rec.commission_pct, 0) + 0.03;

            DBMS_OUTPUT.PUT_LINE('=== DATI ORIGINALI ===');
            DBMS_OUTPUT.PUT_LINE('Nome: ' || emp_rec.first_name || ' ' || emp_rec.last_name);
            DBMS_OUTPUT.PUT_LINE('Salario originale: ' || emp_rec.salary);
            DBMS_OUTPUT.PUT_LINE('Commissione originale: ' || NVL(TO_CHAR(emp_rec.commission_pct), 'Nessuna Commisione'));

            DBMS_OUTPUT.PUT_LINE(' ');
            DBMS_OUTPUT.PUT_LINE('=== DATI AGGIORNATI ===');
            DBMS_OUTPUT.PUT_LINE('Nome: ' || emp_rec.first_name || ' ' || emp_rec.last_name);
            DBMS_OUTPUT.PUT_LINE('Nuovo salario (+5%): ' || v_new_salary);
            DBMS_OUTPUT.PUT_LINE('Nuova commissione: ' || v_new_commission);

            
            DBMS_OUTPUT.PUT_LINE('Elaborazione completata per questo dipendente.');
            v_count_elaborati := v_count_elaborati + 1;
        END IF;
        
        DBMS_OUTPUT.PUT_LINE(' '); 
    END LOOP;
    
    CLOSE c_employees;
    
    DBMS_OUTPUT.PUT_LINE('=== RIEPILOGO ELABORAZIONE ===');
    DBMS_OUTPUT.PUT_LINE('Dipendenti elaborati con successo: ' || v_count_elaborati);
    DBMS_OUTPUT.PUT_LINE('Dipendenti con errori (saltati): ' || v_count_errori);
    DBMS_OUTPUT.PUT_LINE('Totale dipendenti esaminati: ' || (v_count_elaborati + v_count_errori));
    
    IF (v_count_elaborati + v_count_errori) = 0 THEN
        DBMS_OUTPUT.PUT_LINE('ATTENZIONE: Nessun dipendente trovato con job_id = ' || v_target_job_id);
    END IF;
    

        
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            IF c_employees%ISOPEN THEN
            CLOSE c_employees;
        END IF;
        DBMS_OUTPUT.PUT_LINE('ERRORE: Nessun dipendente trovato con i criteri specificati.');
        
        WHEN TOO_MANY_ROWS THEN
            IF c_employees%ISOPEN THEN
            CLOSE c_employees;
        END IF;
        DBMS_OUTPUT.PUT_LINE('ERRORE: Trovati più dipendenti con i criteri specificati.');
        
END;
/