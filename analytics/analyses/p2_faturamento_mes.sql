-- Qual foi o faturamento por mês? (janeiro a maio de 2026)
SELECT
    DATE_TRUNC('month', data_pedido) AS mes,
    SUM(valor_pedido) AS faturamento
FROM {{ ref('fct_pedidos') }}
WHERE status = 'entregue'
    AND data_pedido >= '2026-01-01'
    AND data_pedido < '2026-06-01'
GROUP BY
    DATE_TRUNC('month', data_pedido)
ORDER BY
    mes;