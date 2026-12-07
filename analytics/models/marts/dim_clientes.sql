-- SOURCES
WITH clientes AS (
    SELECT * 
    FROM {{ ref('stg_clientes') }}
),

pedidos AS (
    SELECT *
    FROM {{ ref('fct_pedidos') }}
),

-- DIM
dim_clientes AS (
    SELECT
        -- Dados do cliente
        cli.id_cliente,
        cli.nome_cliente,
        cli.email,
        cli.uf AS estado,

        -- Métricas dos Pedidos
        MIN(ped.data_pedido) AS data_primeiro_pedido,
        MAX(ped.data_pedido) AS data_ultimo_pedido,

        COUNT(
            CASE WHEN ped.status = 'entregue' THEN 1 END
        ) AS qtd_pedidos_entregues,

        COALESCE(
            SUM(
                CASE WHEN ped.status = 'entregue' THEN ped.valor_pedido
                    ELSE 0
                END            
            ), 0
        ) AS faturamento_total
    
    FROM clientes AS cli
    LEFT JOIN pedidos AS ped
        ON ped.id_cliente = cli.id_cliente
    GROUP BY
        cli.id_cliente,
        cli.nome_cliente,
        cli.email,
        cli.uf
)

-- SELECT
SELECT * 
FROM dim_clientes