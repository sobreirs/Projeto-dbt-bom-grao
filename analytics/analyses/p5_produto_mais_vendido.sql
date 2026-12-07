-- Qual produto vendeu mais unidades?
SELECT
    prod.id_produto,
    prod.nome_produto,
    SUM(itens.quantidade_produtos) AS unidades_vendidas
FROM {{ ref('stg_itens_pedido') }} AS itens
INNER JOIN {{ ref('stg_produtos') }} AS prod
    ON itens.id_produto = prod.id_produto
INNER JOIN {{ ref('fct_pedidos') }} AS ped
    ON itens.id_pedido = ped.id_pedido
WHERE ped.status = 'entregue'
GROUP BY
    prod.id_produto,
    prod.nome_produto
ORDER BY
    unidades_vendidas DESC
LIMIT 1;