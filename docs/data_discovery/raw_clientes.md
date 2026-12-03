# Data Discovery — Clientes

**Projeto:** Bom Grão  
**Tabela de origem:** `raw_clientes`

## 1. Visão geral

**Quantidade de registros:** 22
**Quantidade de colunas:** 5
**Período dos dados:** 13/06/2025 - 13/03/2026
**Granularidade:** Uma linha representa um cliente cadastrado
**Observações:**

**Chave primária (PK):**
- Coluna(s): id_cliente

**Chave estrangeira (FK):**
- Coluna(s):
- Tabela de referência:
- Coluna referenciada:

## 2. Inconsistências encontradas

**Inconsistência 1:**

- Coluna: Email
- Problema: Dados cadastrados com inconsistência no uso de letras maiúsculas e minúsculas.
- Quantidade de registros: 22
- Observações:

**Inconsistência 2:**

- Coluna: Estado
- Problema: Dados cadastrados com inconsistência no uso de letras maiúsculas e minúsculas.
- Quantidade de registros: 22
- Observações:

## 3. Possíveis tratamentos

- Padronização de texto: e-mail em minúsculas; estado (UF) em maiúsculas.