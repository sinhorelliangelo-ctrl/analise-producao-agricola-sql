-- 01 - Exploração inicial da tabela producao_agricola
-- Objetivo: entender o tamanho, as colunas e os valores possíveis antes de analisar.

-- Primeiras linhas da tabela
SELECT *
FROM producao_agricola
LIMIT 10;

-- Quantidade total de linhas (esperado: 840 = 28 UFs x 5 anos x 6 culturas)
SELECT COUNT(*) AS total_linhas
FROM producao_agricola;

-- Culturas presentes na base
SELECT DISTINCT Produto
FROM producao_agricola;

-- Anos presentes na base
SELECT DISTINCT Ano
FROM producao_agricola
ORDER BY Ano;

-- Quantos estados/UFs aparecem
SELECT COUNT(DISTINCT Estado) AS total_estados
FROM producao_agricola;
