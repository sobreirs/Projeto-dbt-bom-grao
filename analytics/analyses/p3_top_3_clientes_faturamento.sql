-- Quais são os 3 clientes que mais geraram faturamento?
SELECT
	id_cliente,
	nome_cliente,
	email,
	estado,
	faturamento_total
FROM {{ ref('dim_clientes') }}
ORDER BY faturamento_total DESC
LIMIT 3;