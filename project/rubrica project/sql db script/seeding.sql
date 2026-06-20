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
INSERT INTO gruppo (id, rubrica_id, nome_gruppo, descrizione) 
VALUES (seq_gruppo_id.NEXTVAL, 1, 'Amici Stupidi', 'Gruppo di amici molto molto stupidi per test');

INSERT INTO gruppo (id, rubrica_id, nome_gruppo, descrizione) 
VALUES (seq_gruppo_id.NEXTVAL, 1, 'Lavoro Academy', 'Colleghi della Converger Academy');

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


