DROP TABLE contatto_gruppo;
DROP TABLE contatto;
DROP TABLE gruppo;
DROP TABLE rubrica;
DROP SEQUENCE seq_rubrica_id;
DROP SEQUENCE seq_contatto_id;
DROP SEQUENCE seq_gruppo_id;



CREATE SEQUENCE seq_rubrica_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_contatto_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_gruppo_id START WITH 1 INCREMENT BY 1;

CREATE TABLE rubrica (
    id                    NUMBER NOT NULL,
    data_ultima_modifica  TIMESTAMP NOT NULL,
    CONSTRAINT pk_rubrica PRIMARY KEY (id)
);

CREATE TABLE contatto (
    id             NUMBER NOT NULL,
    rubrica_id     NUMBER NOT NULL,
    nome           VARCHAR2(255) NOT NULL,
    cognome        VARCHAR2(100),
    numero_fisso   VARCHAR2(20),
    numero_cell    VARCHAR2(20),
    email          VARCHAR2(255),
    CONSTRAINT pk_contatto PRIMARY KEY (id),
    CONSTRAINT fk_contatto_rubrica FOREIGN KEY (rubrica_id) 
        REFERENCES rubrica(id) ON DELETE CASCADE
);

CREATE TABLE gruppo (
    id           NUMBER NOT NULL,
    rubrica_id   NUMBER NOT NULL,
    nome_gruppo  VARCHAR2(255) NOT NULL,
    descrizione  VARCHAR2(1000),
    CONSTRAINT pk_gruppo PRIMARY KEY (id),
    CONSTRAINT fk_gruppo_rubrica FOREIGN KEY (rubrica_id) 
        REFERENCES rubrica(id) ON DELETE CASCADE
);

CREATE TABLE contatto_gruppo (
    contatto_id  NUMBER NOT NULL,
    gruppo_id    NUMBER NOT NULL,
    CONSTRAINT pk_contatto_gruppo PRIMARY KEY (contatto_id, gruppo_id),
    CONSTRAINT fk_cg_contatto FOREIGN KEY (contatto_id) 
        REFERENCES contatto(id) ON DELETE CASCADE,
    CONSTRAINT fk_cg_gruppo FOREIGN KEY (gruppo_id) 
        REFERENCES gruppo(id) ON DELETE CASCADE
);