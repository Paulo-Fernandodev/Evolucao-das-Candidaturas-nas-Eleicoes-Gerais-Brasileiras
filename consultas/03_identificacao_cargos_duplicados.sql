
SELECT ano, titulo_eleitoral, COUNT(DISTINCT cargo) AS quantidade_cargos
FROM `basedosdados.br_tse_eleicoes.candidatos`
WHERE ano IN (2014, 2018) AND titulo_eleitoral IS NOT NULL AND cargo IN ('deputado federal','senador','governador','deputado estadual','presidente')
GROUP BY ano, titulo_eleitoral
HAVING COUNT(DISTINCT cargo) > 1
ORDER BY ano;