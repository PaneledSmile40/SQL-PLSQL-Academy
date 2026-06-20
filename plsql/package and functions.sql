CREATE OR REPLACE PACKAGE giorni_lavorativi_pkg AS
    
    LAVORATIVO CONSTANT VARCHAR2(3) := 'LAV';
    FESTIVO CONSTANT VARCHAR2(3) := 'FES';
    
    FUNCTION is_lavorativo(p_data DATE) RETURN VARCHAR2;
    
    FUNCTION add_lavorativi(p_data DATE, p_giorni NUMBER) RETURN DATE;
    
    FUNCTION calc_lavorativi(p_data_inizio DATE, p_data_fine DATE) RETURN INTEGER;
    
END giorni_lavorativi_pkg;
/

CREATE OR REPLACE PACKAGE BODY giorni_lavorativi_pkg AS
    
    FUNCTION is_festivo(p_data DATE) RETURN BOOLEAN IS
        TYPE t_festivi IS TABLE OF DATE INDEX BY PLS_INTEGER;
        
        festivi_fissi t_festivi;
        
    BEGIN
        festivi_fissi(1) := DATE '2000-01-01';  -- Capodanno
        festivi_fissi(2) := DATE '2000-01-06';  -- Epifania
        festivi_fissi(3) := DATE '2000-04-25';  -- Liberazione
        festivi_fissi(4) := DATE '2000-05-01';  -- Festa del lavoro
        festivi_fissi(5) := DATE '2000-06-02';  -- Festa della Repubblica
        festivi_fissi(6) := DATE '2000-08-15';  -- Ferragosto
        festivi_fissi(7) := DATE '2000-11-01';  -- Ognissanti
        festivi_fissi(8) := DATE '2000-12-08';  -- Immacolata
        festivi_fissi(9) := DATE '2000-12-25';  -- Natale
        festivi_fissi(10) := DATE '2000-12-26'; -- Santo Stefano
        
        FOR i IN 1..festivi_fissi.COUNT LOOP
            IF TO_CHAR(p_data, 'MMDD') = TO_CHAR(festivi_fissi(i), 'MMDD') THEN
                RETURN TRUE; 
            END IF;
        END LOOP;
        
        RETURN FALSE; 
    END is_festivo;
    
    FUNCTION is_weekend(p_data DATE) RETURN BOOLEAN IS
    BEGIN
        RETURN TO_CHAR(p_data, 'D') IN ('1', '7');
    END is_weekend;
    
    FUNCTION is_lavorativo(p_data DATE) RETURN VARCHAR2 IS
    BEGIN
        IF is_weekend(p_data) OR is_festivo(p_data) THEN
            RETURN FESTIVO;
        ELSE
            RETURN LAVORATIVO;
        END IF;
    END is_lavorativo;
    
    FUNCTION add_lavorativi(p_data DATE, p_giorni NUMBER) RETURN DATE IS
        v_data DATE := p_data;
        v_aggiunti NUMBER := p_giorni;
    BEGIN
        WHILE v_aggiunti > 0 LOOP
            v_data := v_data + 1;
            IF is_lavorativo(v_data) = LAVORATIVO THEN
                v_aggiunti := v_aggiunti - 1;
            END IF;
        END LOOP;
        
        RETURN v_data;
    END add_lavorativi;
    
    FUNCTION calc_lavorativi(p_data_inizio DATE, p_data_fine DATE) RETURN INTEGER IS
        v_count INTEGER := 0;
        v_data DATE := p_data_inizio;
    BEGIN
        WHILE v_data <= p_data_fine LOOP
            IF is_lavorativo(v_data) = LAVORATIVO THEN
                v_count := v_count + 1;
            END IF;
            v_data := v_data + 1;
         END LOOP;
        
        RETURN v_count;
    END calc_lavorativi;
    
END giorni_lavorativi_pkg;
/
