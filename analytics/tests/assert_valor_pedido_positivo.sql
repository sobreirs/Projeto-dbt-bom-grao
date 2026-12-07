SELECT
    id_pedido,
    valor_pedido
FROM {{ ref('fct_pedidos') }}
WHERE valor_pedido <= 0
