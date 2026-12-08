# E-commerce Analytics — PostgreSQL & BI

Projeto de portfólio ponta a ponta simulando a operação de um e-commerce, desde a modelagem relacional em banco de dados na nuvem até a construção de camadas analíticas em SQL para consumo em dashboard.

## Objetivo de Negócio

Estruturar uma base relacional confiável e criar visões analíticas capazes de responder às principais perguntas gerenciais da operação:

- Qual o faturamento bruto, líquido e a **margem de lucro** por categoria de produto?
- Qual o **ticket médio** por estado e por cliente?
- Qual a **taxa de atraso nas entregas** (comparando data prevista vs. data real)?
- Qual o índice de **cancelamento** e a **taxa de recorrência** dos clientes?

## Tecnologias Utilizadas

- **Banco de Dados:** PostgreSQL (hospedado em nuvem via [Neon](https://neon.tech))
- **Linguagem:** SQL (DDL, DML, Views, CTEs e agregações)
- **Visualização de Dados:** Power BI / Looker Studio _(em construção)_
- **Versionamento:** Git & GitHub

## Estrutura do Projeto

```text
├── sql/
│   ├── 01_schema.sql   # Criação das tabelas, PKs, FKs e constraints
│   ├── 02_seed.sql     # Carga inicial de dados simulados
│   └── 03_views.sql    # Views analíticas prontas para o dashboard
└── assets/             # Imagens da modelagem e telas do dashboard
```
