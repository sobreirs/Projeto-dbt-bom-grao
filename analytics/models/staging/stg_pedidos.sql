-- SOURCE
WITH source AS (
    SELECT * 
    FROM {{ ref('raw_pedidos') }}
),

-- RENAMED
renamed AS (
    SELECT
        id_pedido,
        id_cliente,
        data_pedido,
        TRIM(LOWER(status)) AS status
    FROM 
        source
)

-- SELECT
SELECT *
FROM renamed