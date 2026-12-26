---  ex1 
--Para cada equipa: jogos em casa, vitórias em casa, empates em casa e derrotas em casa.

select * from jogos


select  e.nome, count(*) as jogos_casa,
SUM(CASE WHEN j.golos_casa > j.golos_fora THEN 1 ELSE 0 END) AS vitorias_casa,
SUM(CASE WHEN j.golos_casa = j.golos_fora THEN 1 ELSE 0 END) AS empates_casa,
SUM(CASE WHEN j.golos_casa < j.golos_fora THEN 1 ELSE 0 END) AS derrotas_casa
from equipas e
left join jogos j on j.casa_id = e.equipa_id
group by e.nome

