SELECT ano,cargo, COUNT(DISTINCT titulo_eleitoral) AS total_candidatos
FROM `basedosdados.br_tse_eleicoes.candidatos`
WHERE ano NOT IN (2026, 1994) AND cargo IN ('deputado federal', 'senador', 'governador', 'deputado estadual','presidente')
GROUP BY ano, cargo
ORDER BY ano DESC, cargo;
