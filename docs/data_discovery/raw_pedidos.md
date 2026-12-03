# Data Discovery — Pedidos

**Projeto:** Bom Grão  
**Tabela de origem:** `raw_pedidos`

## 1. Visão geral

**Quantidade de registros:** 70  
**Quantidade de colunas:** 4
**Período dos dados:** 01/01/2026 - 31/05/2026
**Granularidade:** Uma linha para cada pedido realizado
**Observações:**

**Chave primária (PK):**
- Coluna(s): id_pedido

**Chave estrangeira (FK):**
- Coluna(s): id_cliente
- Tabela de referência: raw_clientes
- Coluna referenciada: id_cliente

## 2. Inconsistências encontradas

**Inconsistência 1:**

- Coluna: Status
- Problema: Dados cadastrados com inconsistência no uso de letras maiúsculas e minúsculas.
- Quantidade de registros: 70
- Observações:

## 3. Possíveis tratamentos

- Padronização de texto: status em minúsculo
- 
- 