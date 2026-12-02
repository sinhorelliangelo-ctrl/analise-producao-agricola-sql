# 🌾 Análise de Produção Agrícola com SQL — PAM/IBGE

Projeto de portfólio em Análise de Dados, com direcionamento para o setor **Agrotech**, utilizando dados reais e públicos do IBGE sobre produção agrícola no Brasil.

## 🎯 Objetivo

Responder perguntas de negócio sobre produção agrícola brasileira (área plantada, área colhida, rendimento médio e valor da produção) usando **SQL** como ferramenta principal de análise, a partir de dados oficiais do IBGE.

Este é meu segundo projeto de portfólio em Dados — o primeiro foi uma [classificação da base Iris com KNN](https://github.com/sinhorelliangelo-ctrl) (Machine Learning). Aqui o foco é consulta e interpretação de dados estruturados com SQL.

## 📊 Fonte dos dados

- **Fonte:** IBGE/SIDRA — Tabela [5457](https://sidra.ibge.gov.br/tabela/5457) (Produção Agrícola Municipal — PAM)
- **Recorte territorial:** Unidade da Federação (estado)
- **Período:** 2020 a 2024
- **Culturas analisadas:** Algodão arbóreo, Café, Cana-de-açúcar, Laranja, Milho e Soja
- **Variáveis:** Área plantada (ha), área colhida (ha), quantidade produzida, rendimento médio (kg/ha) e valor da produção (**percentual** do valor total das lavouras de cada estado, como o SIDRA entrega nessa tabela)

> Dados públicos, oficiais e sem tratamento prévio pelo IBGE além da apuração estatística da pesquisa PAM.

## 🛠️ Tecnologias

- **Python** (pandas) — limpeza e transformação dos dados brutos
- **SQLite** — armazenamento e consultas SQL
- **DB Browser for SQLite** — execução das queries
- **Git/GitHub** — versionamento e portfólio

## 🧠 Conceitos praticados

SELECT, FROM, WHERE, AND, OR, ORDER BY, LIMIT, DISTINCT, funções de agregação (SUM, AVG), GROUP BY, HAVING, subconsultas, CASE, modelagem de dados em formato longo (*tidy data*), tratamento de valores ausentes e inconsistências de formatação regional (vírgula decimal, símbolos de sigilo estatístico).

## 🔬 Metodologia

1. **Coleta:** download do CSV diretamente do SIDRA (Tabela 5457), com 5 anos e 6 culturas selecionadas.
2. **Limpeza e transformação (Python/pandas):**
   - O arquivo bruto do SIDRA vem com 5 blocos de dados empilhados no mesmo CSV (um por variável), cada um com seu próprio cabeçalho — foi necessário processar cada bloco separadamente.
   - Transformação do formato "largo" (uma coluna por ano/produto) para formato "longo" (uma linha por Estado/Ano/Produto), usando `melt()`.
   - Tratamento dos símbolos especiais do IBGE: `-` (zero absoluto) → `0`; `..`, `...`, `X` (sem informação/sigilo) → valor nulo.
   - Conversão de números com vírgula decimal (padrão BR) para ponto (padrão numérico).
   - Os 5 blocos foram unidos (`merge`) em uma única tabela, por Estado + Ano + Produto.
3. **Armazenamento:** os dados tratados (840 linhas) foram carregados em um banco **SQLite** (`dados/pam.db`), na tabela `producao_agricola`.
4. **Análise:** consultas SQL progressivas, da exploração inicial até subconsultas e classificação condicional, documentadas na pasta `sql/`.

## 📁 Estrutura do projeto

```text
analise-producao-agricola-sql/
├── README.md
├── dados/
│   ├── tabela5457.csv       # dado bruto, como baixado do SIDRA
│   └── pam.db                # banco SQLite com os dados tratados
├── src/
│   └── limpar_dados.py       # script de limpeza e transformação
├── sql/
│   ├── 01_exploracao.sql
│   ├── 02_filtros.sql
│   ├── 03_agregacoes.sql
│   ├── 04_group_by.sql
│   ├── 05_having.sql
│   ├── 06_subconsultas.sql
│   ├── 07_case.sql
│   └── 08_evolucao_temporal.sql
└── resultados/
    └── resultado de cada consulta em CSV (ex.: 05_having_1.csv)
```

## ❓ Perguntas de negócio e resultados

### 1. Qual cultura ocupa mais área plantada no Brasil?
A **Soja** domina, com **46,2 milhões de hectares** plantados em 2024 — mais que o dobro da segunda colocada, o Milho (21,4 milhões de hectares).

### 2. Quais culturas ultrapassam 5 milhões de hectares de área plantada?
Apenas três: **Soja** (46,2 mi ha), **Milho** (21,4 mi ha) e **Cana-de-açúcar** (10,1 mi ha). As demais culturas analisadas ficam bem abaixo desse patamar.

### 3. Quantos estados têm rendimento médio de soja acima da média nacional?
**19 dos 28** estados/unidades da federação analisados em 2024 superam a média nacional de rendimento (2.828,44 kg/ha) — indício de que poucos estados com produção baixa ou residual puxam a média geral para baixo.

### 4. Quais estados têm alta produtividade em soja (acima de 3.500 kg/ha)?
**Bahia** (3.894 kg/ha), **Roraima** (3.555 kg/ha), **Piauí** (3.528 kg/ha) e **Rondônia** (3.504 kg/ha). Estados sem cultivo relevante de soja (valores nulos ou zerados) foram excluídos dessa análise para não distorcer o resultado.

### 5. Como a área plantada de soja evoluiu entre 2020 e 2024?
Crescimento constante, de **37,2 para 46,2 milhões de hectares** (**+24,2%**), sem nenhum recuo no período analisado.

## 💡 Principais insights

- A soja é, disparadamente, a cultura que mais ocupa área agrícola no Brasil entre as analisadas, e sua área plantada segue em expansão ano após ano.
- A maioria dos estados produtores de soja opera acima da média nacional de rendimento — a média é puxada para baixo por poucos estados com produção mais marginal.
- Estados fora do eixo tradicional do agronegócio (como Bahia, Roraima e Piauí) aparecem entre os de maior produtividade em soja, sugerindo uma fronteira agrícola mais distribuída do que o senso comum sugere.

> As interpretações acima são leituras próprias sobre os dados extraídos, não afirmações oficiais do IBGE.

## 🧗 Desafios enfrentados (e o que aprendi)

Esse projeto teve bastante fricção técnica real, que documento aqui porque faz parte do processo de aprendizado:

- **CSV com múltiplos blocos empilhados:** o arquivo do SIDRA não é uma tabela simples — são 5 tabelas (uma por variável) dentro do mesmo arquivo, cada uma com seu próprio cabeçalho. Resolvido processando cada bloco separadamente com `pandas.read_csv` e `skiprows` calculado por bloco.
- **Cabeçalho de duas linhas com colunas desalinhadas:** a linha de "anos" tinha menos colunas que a linha de "produtos" (mesclagem de células do Excel original não preservada no CSV), o que impedia usar `header=[0,1]`. Resolvido nomeando as colunas manualmente.
- **Símbolos de valor ausente do IBGE:** `-`, `..`, `...` e `X` têm significados diferentes (zero vs. sem informação vs. sigilo estatístico) e precisam ser tratados de forma diferente, não todos como zero.
- **Vírgula decimal:** valores como rendimento médio vêm no padrão brasileiro (`15,48`), quebrando a conversão direta para número.
- **Valores nulos/zerados distorcendo análises de produtividade:** o estado histórico da Guanabara (extinto em 1975) e estados sem cultivo relevante de soja apareciam incorretamente classificados como "baixa produtividade" até o filtro `Rendimento_medio > 0` ser aplicado.

## ▶️ Como rodar o projeto

```bash
# 1. Clonar o repositório
git clone https://github.com/sinhorelliangelo-ctrl/analise-producao-agricola-sql.git
cd analise-producao-agricola-sql

# 2. Instalar dependências
pip install pandas

# 3. Gerar o banco de dados a partir do CSV bruto
python src/limpar_dados.py

# 4. Abrir dados/pam.db no DB Browser for SQLite (https://sqlitebrowser.org)
#    e executar as queries da pasta sql/, na ordem numerada
```

## 👨‍💻 Autor

**Angelo Victor S Sinhorelli**

Projeto desenvolvido como parte da minha transição de carreira para Análise de Dados / Business Analytics, unindo vivência em gestão empresarial (Administração) com habilidades técnicas em Python e SQL.
