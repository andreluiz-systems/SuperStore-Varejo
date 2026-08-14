# 📊 Análise Exploratória de Dados (EDA) — Quedas de Vendas em Varejo

Projeto de portfólio em Análise de Dados, simulando o cenário de uma varejista que precisa entender por que suas vendas caem em determinados meses e regiões.

## 🎯 Problema de Negócio

Uma rede varejista percebeu queda de vendas em certos meses/regiões e não sabia identificar a causa. Este projeto investiga:

- Existe sazonalidade nas vendas?
- Alguma região puxa a queda geral para baixo?
- Existem produtos/categorias com comportamento atípico?
- Há valores extremos (outliers) distorcendo a análise?


## 🗂️ Dataset

[Superstore Dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final) (Kaggle) — 9.994 registros de vendas de varejo, com data do pedido, região, categoria, desconto e lucro.


## 🛠️ Tecnologias utilizadas

- **SQL Server** — armazenamento e queries de agregação (incluindo funções de janela)

- **Python** (Pandas, Matplotlib, Seaborn) — tratamento, exploração e visualização

- **SQLAlchemy / pyodbc** — conexão entre Python e SQL Server

- **Jupyter Notebook** (via VSCode) — documentação do processo


## 🔍 Processo

1. **Preparação dos dados**: importação do CSV para o SQL Server, diagnóstico e correção de um bug de parsing decimal na importação, e tradução das colunas para português (`sql/01_preparacao_dados.sql`).

2. **Agregações em SQL**: vendas por mês/ano, por região, por categoria/subcategoria, ticket médio e comparativo mês a mês usando `LAG()` e CTEs (`sql/02_analise.sql`).

3. **Tratamento em Python**: checagem de nulos/duplicados, conversão de tipos de data (`notebooks/dados_superstore.ipynb`).

4. **Identificação de outliers**: via regra do IQR, calculada por categoria.

5. **Visualização**: gráficos de série temporal, distribuição, barras, dispersão e heatmap mês × região.

## 📌 Principais Achados

- **Sazonalidade forte e recorrente**: queda média de ~68% em janeiro em relação a dezembro, repetida nos 4 anos analisados.

- **Queda de volume, não de ticket**: o ticket médio se mantém estável (~R$400-500); a queda é no número de pedidos, não no valor gasto por cliente.

- **Região South estruturalmente mais fraca**: menor total de vendas e menor volume de pedidos, de forma consistente ao longo do tempo.

- **Furniture é sensível a desconto**: Tables e Bookcases são as únicas subcategorias com prejuízo, e ambas têm desconto médio acima de 20% — outras categorias sustentam desconto ainda maior sem prejuízo.

- **Outliers são legítimos**: concentrados em produtos de ticket alto reais (Copiers, Machines, Binders), não erros de importação.


## 💡 Recomendações

1. Planejar estoque considerando o ciclo sazonal, evitando capital parado em janeiro/fevereiro.
2. Campanhas de aquisição de clientes no período de baixa (o problema é volume, não ticket).
3. Investigar a operação da região South (cobertura logística, densidade de clientes).
4. Revisar o teto de desconto autorizado especificamente para a categoria Furniture.


## 📁 Estrutura do repositório

```
Projeto_SueperStore/
|
├── notebooks/
│   └── dados_superstore.ipynb    # Notebook completo (tratamento, EDA e gráficos)
|
├── sql/
│   ├── 01_preparacao_dados.sql   # Criação do banco, correção de dados, tradução de colunas
│   └── 02_analise.sql            # Queries de agregação e análise
|
├── .gitignore
├── requirements.txt
└── README.md

```

## ▶️ Como rodar

```bash

pip install -r requirements.txt

```

Depois, abra `notebooks/dados_superstore.ipynb` no VSCode ou Jupyter, ajustando a string de conexão do SQL Server para o seu ambiente.

---

*Projeto desenvolvido como parte de estudos em Análise de Dados.*