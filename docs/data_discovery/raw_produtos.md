# Data Discovery — Produtos

**Projeto:** Bom Grão  
**Tabela de origem:** `raw_produtos`

## 1. Visão geral

**Quantidade de registros:** 8 
**Quantidade de colunas:** 4
**Período dos dados:** Não informado  
**Granularidade:** Uma linha representa um produto diferente  
**Observações:**

**Chave primária (PK):**
- Coluna(s): id_produto

**Chave estrangeira (FK):**
- Coluna(s):
- Tabela de referência:
- Coluna referenciada:

## 2. Inconsistências encontradas

**Inconsistência 1:**

- Coluna: Preco_tabela
- Problema: Dados no tipo 'double precision'
- Quantidade de registros: 8
- Observações:


## 3. Possíveis tratamentos

- Alterar o tipo de dado da coluna Preco_tabela de DOUBLE PRECISION para NUMERIC(10,2)
- 
- 