import pandas as pd
import sqlite3

caminho = "dados/tabela5457.csv"

produtos = [
    "Algodão arbóreo (em caroço)",
    "Café (em grão) Total",
    "Cana-de-açúcar",
    "Laranja",
    "Milho (em grão)",
    "Soja (em grão)",
]
anos = ["2020", "2021", "2022", "2023", "2024"]
colunas = ["Estado"] + [f"{ano}_{produto}" for ano in anos for produto in produtos]


def carregar_bloco(skiprows, nome_variavel):
    """Lê um bloco do CSV da PAM/IBGE e devolve em formato longo (uma linha por Estado/Ano/Produto)."""
    df = pd.read_csv(
        caminho,
        sep=";",
        skiprows=skiprows,
        nrows=28,
        header=None,
        names=colunas,
        encoding="utf-8-sig"
    )

    df_longo = df.melt(id_vars=["Estado"], var_name="Ano_Produto", value_name=nome_variavel)
    df_longo[["Ano", "Produto"]] = df_longo["Ano_Produto"].str.split("_", n=1, expand=True)
    df_longo = df_longo.drop(columns=["Ano_Produto"])

    # Trata os símbolos especiais do IBGE (ver legenda do CSV original)
    substituicoes = {"-": 0, "..": None, "...": None, "X": None}
    df_longo[nome_variavel] = df_longo[nome_variavel].replace(substituicoes)

    # Troca vírgula decimal (padrão BR) por ponto (padrão que o Python entende)
    df_longo[nome_variavel] = df_longo[nome_variavel].astype(str).str.replace(",", ".", regex=False)

    # errors="coerce": qualquer valor que ainda não reconhecermos vira NaN em vez de quebrar o script
    df_longo[nome_variavel] = pd.to_numeric(df_longo[nome_variavel], errors="coerce")

    return df_longo


# Cada bloco no CSV ocupa 35 linhas (5 de cabeçalho + 28 de dados + 1 "Fonte" + 1 em branco).
# skiprows de cada bloco = onde o cabeçalho dele termina.
df_area_plantada = carregar_bloco(skiprows=5, nome_variavel="Area_plantada")
df_area_colhida = carregar_bloco(skiprows=40, nome_variavel="Area_colhida")
df_quantidade = carregar_bloco(skiprows=75, nome_variavel="Quantidade_produzida")
df_rendimento = carregar_bloco(skiprows=110, nome_variavel="Rendimento_medio")
df_valor = carregar_bloco(skiprows=145, nome_variavel="Valor_producao")

# Junta os 5 blocos num só, casando pelas 3 colunas em comum (Estado, Ano, Produto)
df_final = df_area_plantada
for outro in [df_area_colhida, df_quantidade, df_rendimento, df_valor]:
    df_final = df_final.merge(outro, on=["Estado", "Ano", "Produto"], how="outer")

print(df_final.shape)
print(df_final.head(10))
print(df_final.dtypes)
print(df_final.isna().sum())

# Salva no SQLite
conn = sqlite3.connect("dados/pam.db")
df_final.to_sql("producao_agricola", conn, if_exists="replace", index=False)
conn.close()

print("Banco de dados 'pam.db' criado com sucesso!")