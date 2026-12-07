-- Qual foi o faturamento total e o ticket médio por pedido?
SELECT
    SUM(CASE
        WHEN status = 'entregue' THEN valor_pedido
        ELSE 0
    END) AS faturamento_total,

    ROUND(
        SUM(CASE
            WHEN status = 'entregue' THEN valor_pedido
            ELSE 0
        END)
        /
        NULLIF(COUNT(CASE
            WHEN status = 'entregue' THEN 1
        END), 0),
        2
    ) AS ticket_medio
FROM {{ ref('fct_pedidos') }};