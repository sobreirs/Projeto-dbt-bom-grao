-- SOURCE
WITH source AS (
    SELECT *
    FROM {{ ref('raw_produtos') }}
),

-- RENAMED
renamed AS (
    SELECT
        id_produto,
        INITCAP(TRIM(nome_produto)) AS nome_produto,
        INITCAP(TRIM(categoria)) AS categoria,
        CAST(preco_tabela AS NUMERIC(10, 2)) AS preco_tabela
    FROM
        source
)

-- SELECT
SELECT *
FROM renamed

