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

-- Script di seeding per il database rubrica
-- Basato sui dati XML forniti

-- Inserimento della rubrica principale
INSERT INTO rubrica (id, data_ultima_modifica) 
VALUES (seq_rubrica_id.NEXTVAL, TIMESTAMP '2026-03-16 12:00:00.000');

-- Inserimento dei contatti
INSERT INTO contatto (id, rubrica_id, nome, cognome, numero_fisso, numero_cell, email) 
VALUES (seq_contatto_id.NEXTVAL, 1, 'Mario', 'Rossi', '06-12345678', '333-9876543', 'mario.rossi@email.it');

INSERT INTO contatto (id, rubrica_id, nome, cognome, numero_fisso, numero_cell, email) 
VALUES (seq_contatto_id.NEXTVAL, 1, 'Pinco', 'Pallino', '02-87654321', '349-1234567', 'pinco@example.org');

INSERT INTO contatto (id, rubrica_id, nome, cognome, numero_fisso, numero_cell, email) 
VALUES (seq_contatto_id.NEXTVAL, 1, 'Paperino', 'Paperone', '011-5555555', '320-7777777', 'paperino@paperopoli.com');

-- Inserimento dei gruppi
INSERT INTO gruppo (id, rubrica_id, nome_gruppo) 
VALUES (seq_gruppo_id.NEXTVAL, 1, 'Amici Stupidi');

INSERT INTO gruppo (id, rubrica_id, nome_gruppo) 
VALUES (seq_gruppo_id.NEXTVAL, 1, 'Lavoro Academy');

-- Associazioni contatti-gruppi (esempi)
-- Mario Rossi nel gruppo "Amici Stupidi"
INSERT INTO contatto_gruppo (contatto_id, gruppo_id) 
VALUES (1, 1);

-- Pinco Pallino nel gruppo "Lavoro Academy"
INSERT INTO contatto_gruppo (contatto_id, gruppo_id) 
VALUES (2, 2);

-- Paperino Paperone in entrambi i gruppi
INSERT INTO contatto_gruppo (contatto_id, gruppo_id) 
VALUES (3, 1);

INSERT INTO contatto_gruppo (contatto_id, gruppo_id) 
VALUES (3, 2);

-- Commit delle transazioni
COMMIT;


