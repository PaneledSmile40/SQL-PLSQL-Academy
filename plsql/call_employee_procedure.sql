DECLARE
    v_job_id VARCHAR2(10);
BEGIN
    v_job_id := 'AD_PRES';
    DBMS_OUTPUT.PUT_LINE('Chiamando la procedure per job_id: ' || v_job_id);
    employee_management_pkg.update_employees(v_job_id);
END;
/

DECLARE
    v_job_id VARCHAR2(10);
BEGIN
    v_job_id := 'IT_PROG';
    DBMS_OUTPUT.PUT_LINE('Chiamando la procedure per job_id: ' || v_job_id);
    employee_management_pkg.update_employees(v_job_id);
END;
/

DECLARE
    v_job_id VARCHAR2(10);
BEGIN
    v_job_id := 'SA_MAN';
    DBMS_OUTPUT.PUT_LINE('Chiamando la procedure per job_id: ' || v_job_id);
    employee_management_pkg.update_employees(v_job_id);
END;
/

BEGIN
    employee_management_pkg.update_employees('ST_CLERK');
END;
/

BEGIN
    employee_management_pkg.update_employees('AC_ACCOUNT');
END;
/