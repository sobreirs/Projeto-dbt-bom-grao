-- Qual estado (UF) gerou mais faturamento?
SELECT
	estado,
	SUM(faturamento_total) AS faturamento
FROM {{ ref('dim_clientes') }}
GROUP BY
	estado
ORDER BY faturamento DESC
LIMIT 1;