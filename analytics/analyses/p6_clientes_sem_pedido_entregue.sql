-- Quantos clientes cadastrados nunca tiveram um pedido entregue?
SELECT
    COUNT(*) AS clientes_sem_pedido_entregue
FROM {{ ref('dim_clientes') }}
WHERE qtd_pedidos_entregues = 0;