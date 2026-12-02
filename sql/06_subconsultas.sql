-- 06 - Subconsultas

-- Média de rendimento da soja entre os estados em 2024 (referência para a pergunta 3)
SELECT AVG(Rendimento_medio) AS media_rendimento_soja_2024
FROM producao_agricola
WHERE Produto = 'Soja (em grão)'
  AND Ano = '2024';

-- Pergunta 3: quantos estados têm rendimento de soja acima dessa média?
SELECT COUNT(*) AS estados_acima_da_media
FROM producao_agricola
WHERE Produto = 'Soja (em grão)'
  AND Ano = '2024'
  AND Rendimento_medio > (
      SELECT AVG(Rendimento_medio)
      FROM producao_agricola
      WHERE Produto = 'Soja (em grão)'
        AND Ano = '2024'
  );

-- Lista desses estados, do maior para o menor rendimento
SELECT Estado, Rendimento_medio
FROM producao_agricola
WHERE Produto = 'Soja (em grão)'
  AND Ano = '2024'
  AND Rendimento_medio > (
      SELECT AVG(Rendimento_medio)
      FROM producao_agricola
      WHERE Produto = 'Soja (em grão)'
        AND Ano = '2024'
  )
ORDER BY Rendimento_medio DESC;
