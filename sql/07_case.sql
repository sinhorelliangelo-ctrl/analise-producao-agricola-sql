-- 07 - CASE (classificação condicional)

-- Classifica os estados produtores de soja em 2024 por faixa de produtividade.
-- Estados sem cultivo (rendimento nulo ou zero, como a extinta Guanabara) ficam de fora
-- para não aparecerem como "baixa produtividade".
SELECT
    Estado,
    Rendimento_medio,
    CASE
        WHEN Rendimento_medio > 3500 THEN 'Alta'
        WHEN Rendimento_medio >= 3000 THEN 'Média'
        ELSE 'Baixa'
    END AS faixa_produtividade
FROM producao_agricola
WHERE Produto = 'Soja (em grão)'
  AND Ano = '2024'
  AND Rendimento_medio > 0
ORDER BY Rendimento_medio DESC;
