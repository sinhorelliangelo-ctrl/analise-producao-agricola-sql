-- 08 - Evolução no tempo

-- Pergunta 5: como a área plantada de soja evoluiu entre 2020 e 2024?
SELECT Ano, SUM(Area_plantada) AS area_plantada_ha
FROM producao_agricola
WHERE Produto = 'Soja (em grão)'
GROUP BY Ano
ORDER BY Ano;

-- Crescimento percentual de 2020 para 2024
SELECT
    ROUND(
        (
            (SELECT SUM(Area_plantada) FROM producao_agricola
             WHERE Produto = 'Soja (em grão)' AND Ano = '2024')
          - (SELECT SUM(Area_plantada) FROM producao_agricola
             WHERE Produto = 'Soja (em grão)' AND Ano = '2020')
        ) * 100.0
        / (SELECT SUM(Area_plantada) FROM producao_agricola
           WHERE Produto = 'Soja (em grão)' AND Ano = '2020'),
        1
    ) AS crescimento_percentual;
