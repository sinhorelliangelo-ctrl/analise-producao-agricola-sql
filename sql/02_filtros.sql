-- 02 - Filtros com WHERE, AND, OR e ORDER BY

-- Produção de soja em São Paulo, ano a ano
SELECT Ano, Area_plantada, Quantidade_produzida, Rendimento_medio
FROM producao_agricola
WHERE Estado = 'São Paulo'
  AND Produto = 'Soja (em grão)'
ORDER BY Ano;

-- Cana-de-açúcar ou laranja em São Paulo em 2024
SELECT Produto, Area_plantada, Quantidade_produzida, Valor_producao
FROM producao_agricola
WHERE Estado = 'São Paulo'
  AND Ano = '2024'
  AND (Produto = 'Cana-de-açúcar' OR Produto = 'Laranja');

-- Pergunta 4: estados com alta produtividade em soja (acima de 3.500 kg/ha) em 2024
SELECT Estado, Rendimento_medio
FROM producao_agricola
WHERE Produto = 'Soja (em grão)'
  AND Ano = '2024'
  AND Rendimento_medio > 3500
ORDER BY Rendimento_medio DESC;
