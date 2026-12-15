--- exercicio 1 diagnostico

select * from jogos

select e.nome as equipa, pontos_total as pontos (
select 
case pontos
	when golos_casa > golos_fora then pontos+=3
	when golos_casa = golos_fora then pontos+=1
	end as pontos_total
from equipas e
left join jogos j on j.casa_id = e.equipa_id;

union all

select 
case pontos
	when golos_casa > golos_fora then pontos+=3
	when golos_casa = golos_fora then pontos+=1
	end as pontos_total
from equipas e
left join jogos j on j.fora_id = e.equipa_id;
)
order by pontos_total

