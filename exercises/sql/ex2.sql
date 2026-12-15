--exercicio 2  

select e.nome as equipa, 
case 
when ev.tipo = 'passe'  then count(*)
end as passes
from eventos ev 
left join jogos j on j.jogo_id = ev.jogo_id
left join equipas e on e.equipa_id = j.casa_id
where ev.tipo = 'passe' and sucesso = 1
group by e.nome, ev.tipo
