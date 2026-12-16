# Evolução das Candidaturas nas Eleições Gerais Brasileiras (1998–2022)

## Sobre o projeto

Este projeto analisa a evolução do número de candidaturas nas eleições gerais brasileiras entre 1998 e 2022, utilizando SQL no Google BigQuery.

O objetivo é identificar como o volume de candidaturas mudou ao longo dos anos e comparar os números entre os diferentes cargos disputados nas eleições.

## Objetivos da análise

- Analisar a evolução das candidaturas ao longo dos anos.
- Comparar o volume de candidaturas por cargo.
- Identificar tendências de crescimento ou redução.
- Organizar os resultados para futuras visualizações em dashboards.

## Fonte dos dados

Os dados foram obtidos por meio da plataforma [Base dos Dados](https://basedosdados.org/), utilizando a tabela de candidaturas do Tribunal Superior Eleitoral (TSE):

`basedosdados.br_tse_eleicoes.candidatos`

Foram considerados os seguintes cargos:

- Presidente
- Governador
- Senador
- Deputado Federal
- Deputado Estadual

O período analisado compreende as eleições gerais de 1998, 2002, 2006, 2010, 2014, 2018 e 2022.

Os anos de 1994 e 2026 foram excluídos do recorte.

## Metodologia

A análise foi realizada com SQL no Google BigQuery.

Para a contagem, foi utilizada a função `COUNT(DISTINCT titulo_eleitoral)`, considerando títulos eleitorais distintos para cada combinação de ano e cargo.

Essa escolha evita contar mais de uma vez o mesmo título eleitoral dentro de um mesmo cargo e ano.

Quando um mesmo título aparece associado a cargos diferentes no mesmo ano, ele é contabilizado em cada cargo correspondente. Por isso, a soma dos resultados por cargo pode apresentar pequenas diferenças em relação à contagem de títulos distintos agrupada somente por ano.

## Principais resultados

A soma das candidaturas contabilizadas por cargo apresentou a seguinte evolução:

| Ano | Total de candidatos |
|---|---:|
| 1998 | 13.791 |
| 2002 | 16.206 |
| 2006 | 17.873 |
| 2010 | 20.650 |
| 2014 | 24.401 |
| 2018 | 27.007 |
| 2022 | 27.562 |

Os resultados mostram um crescimento no volume de candidaturas ao longo do período analisado.

Entre 1998 e 2022, a soma das contagens por cargo passou de 13.791 para 27.562.

**Observação:** os valores representam títulos eleitorais distintos contabilizados por cargo, e não necessariamente o número de pessoas únicas em cada ano.

## Tecnologias e ferramentas

- SQL
- Google BigQuery
- Base dos Dados
- Git e GitHub



## Autor

Projeto desenvolvido como parte dos estudos em Análise e Desenvolvimento de Sistemas, com foco em SQL e análise de dados.
