-- ====================================================================
-- ESEMPIO SEMPLICE DI UTILIZZO DEL PACKAGE
-- ====================================================================

-- Esegue lo script originale per job_id 'AD_PRES' (default)
BEGIN
    employee_management_pkg.update_employees();
END;
/

-- Esegue lo script per un job_id specifico
BEGIN
    employee_management_pkg.update_employees('IT_PROG');
END;
/

-- Controlla un salario specifico
DECLARE
    v_salario_regolato NUMBER;
BEGIN
    v_salario_regolato := employee_management_pkg.salary_limit_check('IT_PROG', 15000);
    DBMS_OUTPUT.PUT_LINE('Salario regolato: ' || v_salario_regolato);
END;
/