---- ex 2

-- Para cada tipo de evento: total, certos, falhados e percentagem de certos com 1 casa decimal, da maior percentagem para a menor.

select * from eventos

select e.tipo, count(*) as total, 
SUM(case when sucesso = 1 then 1 else 0 end) as certos,
SUM(case when sucesso = 0 then 1 else 0 end) as falhados,
round((SUM(case when sucesso = 1 then 1 else 0 end) * 100.0 / count(*)),1) as percentagem_certos
from eventos e
group by e.tipo
order by percentagem_certos desc