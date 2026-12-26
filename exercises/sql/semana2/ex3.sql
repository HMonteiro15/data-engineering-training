--- ex3

-- Para cada jogador: remates, remates certos e percentagem de certos. Só jogadores com pelo menos 10 remates, da maior percentagem para a menor.

select * from jogadores
select * from eventos

select j.nome, count(case when e.tipo= 'remate' then 1 end) as remates,
count(case when e.tipo= 'remate' and e.sucesso = 1 then 1 end) as remates_certos,
round((count(case when e.tipo = 'remate' and e.sucesso = 1 then 1 end)* 100.0/count(case when e.tipo= 'remate' then 1 end))
,1) as remates_percentagem
from jogadores j
left join eventos e on e.jogador_id = j.jogador_id
group by j.nome
having count(case when e.tipo= 'remate' then 1 end) > 10
order by remates_percentagem desc
