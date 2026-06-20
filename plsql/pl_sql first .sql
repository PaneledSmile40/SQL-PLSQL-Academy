DECLARE
    v_employee          hr.employees%ROWTYPE;
    
    v_new_salary        hr.employees.salary%TYPE;
    v_new_commission    hr.employees.commission_pct%TYPE;
    
    v_dati_invalidi BOOLEAN := FALSE;
    
BEGIN
    
    SELECT *
    INTO v_employee
    FROM hr.employees
    WHERE employee_id = 100; 
    
    DBMS_OUTPUT.PUT_LINE('=== CONTROLLO VALIDITA'' DATI ===');
    
    IF v_employee.first_name IS NULL OR TRIM(v_employee.first_name) = '' THEN
        DBMS_OUTPUT.PUT_LINE('ERRORE: Il nome del dipendente è NULL o vuoto.');
        v_dati_invalidi := TRUE;
    END IF;
    
    IF v_employee.last_name IS NULL OR TRIM(v_employee.last_name) = '' THEN
        DBMS_OUTPUT.PUT_LINE('ERRORE: Il cognome del dipendente è NULL o vuoto.');
        v_dati_invalidi := TRUE;
    END IF;
    
    IF v_employee.salary IS NULL OR v_employee.salary = 0 THEN
        DBMS_OUTPUT.PUT_LINE('ERRORE: Il salario del dipendente è NULL o uguale a zero.');
        v_dati_invalidi := TRUE;
    END IF;
    
    IF v_dati_invalidi THEN
        DBMS_OUTPUT.PUT_LINE(' ');
        DBMS_OUTPUT.PUT_LINE('OPERAZIONE ANNULLATA: Correggere i dati prima di procedere.');
    ELSE
        v_new_salary := v_employee.salary * 1.05; 
        v_new_commission := NVL(v_employee.commission_pct, 0) + 0.03;
        
        DBMS_OUTPUT.PUT_LINE('Tutti i controlli superati. Procedendo con l''elaborazione...');
        DBMS_OUTPUT.PUT_LINE(' '); 
    
        DBMS_OUTPUT.PUT_LINE('=== DATI ORIGINALI ===');
        DBMS_OUTPUT.PUT_LINE('ID Dipendente: ' || v_employee.employee_id);
        DBMS_OUTPUT.PUT_LINE('Nome: ' || v_employee.first_name || ' ' || v_employee.last_name);
        DBMS_OUTPUT.PUT_LINE('Salario originale: ' || v_employee.salary);
        DBMS_OUTPUT.PUT_LINE('Commissione originale: ' || NVL(TO_CHAR(v_employee.commission_pct), 'Nessuna Commisione'));
        
        DBMS_OUTPUT.PUT_LINE(' ');
        DBMS_OUTPUT.PUT_LINE('=== DATI AGGIORNATI ===');
        DBMS_OUTPUT.PUT_LINE('Nome: ' || v_employee.first_name || ' ' || v_employee.last_name);
        DBMS_OUTPUT.PUT_LINE('Nuovo salario: ' || v_new_salary);
        DBMS_OUTPUT.PUT_LINE('Nuova commissione: ' || v_new_commission);
        
        DBMS_OUTPUT.PUT_LINE(' ');
        DBMS_OUTPUT.PUT_LINE('Operazione completata con successo.');
    END IF;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('ERRORE: Nessun dipendente trovato con i criteri specificati.');
        DBMS_OUTPUT.PUT_LINE('Verificare ID dipendente nella clausola WHERE.');
        
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('ERRORE: Trovati più dipendenti con i criteri specificati.');
  
END;