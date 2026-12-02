-- 04 - GROUP BY

-- Pergunta 1: qual cultura ocupa mais área plantada no Brasil em 2024?
SELECT Produto, SUM(Area_plantada) AS area_plantada_ha
FROM producao_agricola
WHERE Ano = '2024'
GROUP BY Produto
ORDER BY area_plantada_ha DESC;

-- Área plantada total por estado em 2024, somando as 6 culturas analisadas
-- Observação: Valor_producao nesta base é o PERCENTUAL do valor total das lavouras
-- de cada estado (não é valor em reais), por isso não é somado entre estados.
SELECT Estado, SUM(Area_plantada) AS area_plantada_ha
FROM producao_agricola
WHERE Ano = '2024'
GROUP BY Estado
ORDER BY area_plantada_ha DESC
LIMIT 10;
