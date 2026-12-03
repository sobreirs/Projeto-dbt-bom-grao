# Data Discovery — Pedidos

**Projeto:** Bom Grão  
**Tabela de origem:** `raw_itens_pedidos`

## 1. Visão geral

**Quantidade de registros:** 171  
**Quantidade de colunas:** 5 
**Período dos dados:** Não informado
**Granularidade:** Uma linha representa um produto associado a um pedido.   
**Observações:**

**Chave primária (PK):**
- Coluna(s): id_item

**Chave estrangeira (FK):**
- Coluna(s): id_pedido
- Tabela de referência: raw_pedidos
- Coluna referenciada: id_pedido

- Coluna(s): id_produto
- Tabela de referência: raw_produtos
- Coluna referenciada: id_produto

## 2. Inconsistências encontradas

**Inconsistência 1:**

- Coluna: Preco_unitario
- Problema: Dados no tipo 'double precision'
- Quantidade de registros: 171
- Observações:

## 3. Possíveis tratamentos

- Alterar o tipo de dado da coluna Preco_unitario de DOUBLE PRECISION para NUMERIC(10,2)
- 
- 