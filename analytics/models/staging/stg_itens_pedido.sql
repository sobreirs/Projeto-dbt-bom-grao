-- SOURCE
WITH source AS (
    SELECT *
    FROM {{ ref('raw_itens_pedido') }}
),

-- RENAMED
renamed AS (
    SELECT 
        id_item,
        id_pedido,
        id_produto,
        quantidade AS quantidade_produtos,
        CAST(preco_unitario AS NUMERIC(10, 2)) AS preco_unitario
    FROM 
        source
)

-- SELECT
SELECT *
FROM renamed