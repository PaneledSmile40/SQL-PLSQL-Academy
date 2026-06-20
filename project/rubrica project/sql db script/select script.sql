select * from rubrica order BY id;
select * from contatto order BY id;
select * from gruppo order BY id;

select r.id as rubrica_id, c.id as contatto_id, c.nome, c.cognome, c.numero_fisso, c.numero_cell, c.email, g.id as gruppo_id, g.nome_gruppo
from contatto c
join contatto_gruppo cg on c.id = cg.contatto_id
join gruppo g on cg.gruppo_id = g.id
join rubrica r on c.rubrica_id = r.id
order by c.id;