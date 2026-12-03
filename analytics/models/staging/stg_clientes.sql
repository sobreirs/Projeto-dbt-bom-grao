-- SOURCE
WITH source AS (
    SELECT *
    FROM {{ ref('raw_clientes') }}
),

-- RENAMED
renamed AS (
    SELECT
        id_cliente,
        INITCAP(TRIM(nome_cliente)) AS nome_cliente,
        TRIM(LOWER(email)) AS email,
        TRIM(UPPER(estado)) AS uf,
        data_cadastro
    FROM source
)

-- SELECT
SELECT * 
FROM renamed