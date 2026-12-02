-- 05 - HAVING (filtro depois do agrupamento)

-- Pergunta 2: quais culturas ultrapassam 5 milhões de hectares de área plantada em 2024?
SELECT Produto, SUM(Area_plantada) AS area_plantada_ha
FROM producao_agricola
WHERE Ano = '2024'
GROUP BY Produto
HAVING SUM(Area_plantada) > 5000000
ORDER BY area_plantada_ha DESC;
