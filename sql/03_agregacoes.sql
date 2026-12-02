-- 03 - Funções de agregação (SUM, AVG, MAX, MIN, COUNT)

-- Área plantada total de soja no Brasil em 2024 (hectares)
SELECT SUM(Area_plantada) AS area_plantada_soja_2024
FROM producao_agricola
WHERE Produto = 'Soja (em grão)'
  AND Ano = '2024';

-- Rendimento médio, máximo e mínimo da soja entre os estados em 2024
-- (apenas estados com cultivo: Rendimento_medio > 0)
SELECT
    AVG(Rendimento_medio) AS rendimento_medio_estados,
    MAX(Rendimento_medio) AS maior_rendimento,
    MIN(Rendimento_medio) AS menor_rendimento,
    COUNT(*)              AS estados_com_cultivo
FROM producao_agricola
WHERE Produto = 'Soja (em grão)'
  AND Ano = '2024'
  AND Rendimento_medio > 0;
