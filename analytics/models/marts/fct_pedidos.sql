-- SOURCES
WITH pedidos AS (
    SELECT *
    FROM {{ ref('stg_pedidos') }}
),

itens_pedido AS (
    SELECT *
    FROM {{ ref('stg_itens_pedido') }}
),

-- TRANSFORMED
itens_agrupados AS (
    SELECT
        id_pedido,
        SUM(quantidade_produtos) AS qtd_itens,
        SUM(quantidade_produtos * preco_unitario) AS valor_pedido
    FROM itens_pedido
    GROUP BY id_pedido
),

-- FACT
fct_pedidos AS (
    SELECT
        ped.id_pedido AS id_pedido,
        ped.id_cliente AS id_cliente,
        ped.data_pedido AS data_pedido,
        ped.status AS status,
        COALESCE(ip.qtd_itens, 0) AS qtd_itens,
        COALESCE(ip.valor_pedido, 0) AS valor_pedido
    FROM pedidos AS ped
    LEFT JOIN itens_agrupados AS ip
        ON ped.id_pedido = ip.id_pedido
)

-- SELECT
SELECT *
FROM fct_pedidos