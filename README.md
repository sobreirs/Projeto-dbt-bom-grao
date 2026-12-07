# Projeto dbt: Vendas do Bom Grão Café

Projeto de estudo em **dbt Core + PostgreSQL**, simulando uma contratação de Analytics Engineer pelo Bom Grão Café (loja online fictícia de cafés e acessórios). O objetivo é transformar 4 arquivos CSV brutos em modelos limpos, testados e documentados, e responder a perguntas do time comercial.

## Stack

- dbt Core com o adaptador `dbt-postgres`
- PostgreSQL
- Python gerenciado com [uv](https://docs.astral.sh/uv/) (`pyproject.toml` e `uv.lock`)
- Pacote `dbt_utils` (versão 1.3.0)

## Estrutura do projeto

```
Projeto-dbt-bom-grao/
  pyproject.toml, uv.lock
  docs/
    data_discovery/        análise exploratória de cada tabela bruta
    linhagem.png           grafo de linhagem gerado pelo dbt docs
  analytics/               projeto dbt
    dbt_project.yml
    packages.yml
    seeds/                 4 CSVs brutos (schema raw)
    models/
      staging/             stg_*.sql + schema.yml (views, schema staging)
      marts/               fct_pedidos, dim_clientes + schema.yml (tabelas, schema marts)
    macros/                generate_schema_name.sql
    tests/                 teste singular
    analyses/              SQL das perguntas de negócio + respostas.md
```

## Como rodar o projeto do zero

### 1. Pré-requisitos

- Python 3.14 ou superior (conforme o `pyproject.toml`)
- [uv](https://docs.astral.sh/uv/) instalado
- Um servidor PostgreSQL acessível e um banco de dados vazio para o projeto

### 2. Clonar e instalar as dependências

```bash
git clone https://github.com/sobreirs/Projeto-dbt-bom-grao.git
cd Projeto-dbt-bom-grao
uv sync
```

Ative o ambiente virtual criado pelo uv:

```bash
# Windows
.venv\Scripts\activate

# Linux/macOS
source .venv/bin/activate
```

### 3. Configurar a conexão com o banco

O projeto usa o profile `analytics`. Crie (ou edite) o arquivo `profiles.yml` em `~/.dbt/` (no Windows, `C:\Users\SEU-USUARIO\.dbt\profiles.yml`). **Esse arquivo não vai para o repositório**, pois contém credenciais.

```yaml
analytics:
  target: dev
  outputs:
    dev:
      type: postgres
      host: localhost
      port: 5432
      user: SEU_USUARIO
      password: SUA_SENHA
      dbname: NOME_DO_BANCO
      schema: public
      threads: 4
```

### 4. Instalar os pacotes e testar a conexão

```bash
cd analytics
dbt deps
dbt debug
```

O `dbt debug` deve terminar com `All checks passed!`.

### 5. Executar

```bash
dbt build
```

O `dbt build` roda, em ordem de dependência, os seeds, os modelos e os testes. Também é possível rodar por etapas:

```bash
dbt seed    # carrega os 4 CSVs no schema raw
dbt run     # cria staging (views) e marts (tabelas)
dbt test    # executa os testes
```

### 6. Gerar a documentação

```bash
dbt docs generate
dbt docs serve
```

O site de documentação abre no navegador, normalmente em `http://localhost:8080`.

### 7. Rodar as análises

As consultas das perguntas de negócio estão em `analytics/analyses/`. Para compilá-las:

```bash
dbt compile
```

O SQL compilado fica em `analytics/target/compiled/analytics/analyses/`. Copie e execute no seu cliente SQL.

## Organização no banco de dados

O macro `generate_schema_name` usa o nome do schema configurado no `dbt_project.yml`, sem prefixo. As tabelas ficam assim:

| Schema | Conteúdo | Materialização |
|---|---|---|
| `raw` | Seeds (CSVs brutos) | tabela |
| `staging` | `stg_clientes`, `stg_produtos`, `stg_pedidos`, `stg_itens_pedido` | view |
| `marts` | `fct_pedidos`, `dim_clientes` | tabela |

## Linhagem dos modelos

![Linhagem dos modelos](docs/linhagem.png)

## Modelos

- **`fct_pedidos`**: uma linha por pedido, com `qtd_itens` e `valor_pedido` (soma de `quantidade × preco_unitario`). Traz pedidos de todos os status.
- **`dim_clientes`**: uma linha por cliente, com datas do primeiro e do último pedido, `qtd_pedidos_entregues` e `faturamento_total`. Clientes sem pedido entregue aparecem com 0 nas duas métricas. As datas de primeiro e último pedido consideram pedidos de todos os status.

## Regras de negócio

- O **faturamento** considera apenas pedidos com status `entregue`.
- O valor de um item é `quantidade × preco_unitario` (o preço praticado na venda, que pode diferir do `preco_tabela`).
- O valor do pedido é a soma dos seus itens.

## Decisões de limpeza dos dados

Os dados brutos tinham inconsistências de digitação. Os tratamentos foram feitos na camada de staging:

| Tabela | Problema encontrado | Tratamento |
|---|---|---|
| `raw_pedidos` | `status` com mistura de maiúsculas/minúsculas e espaços ("ENTREGUE", " Entregue ") | `TRIM(LOWER(status))` |
| `raw_clientes` | `estado` com variações de caixa ("SP", "Sp", "sp") | `TRIM(UPPER(estado))`, a coluna passa a se chamar `uf` no staging |
| `raw_clientes` | `email` com letras maiúsculas | `TRIM(LOWER(email))` |
| `raw_clientes` / `raw_produtos` | Nomes sem padronização de capitalização | `INITCAP(TRIM(...))` |
| `raw_itens_pedido` / `raw_produtos` | Valores monetários sem tipo definido | `CAST(... AS NUMERIC(10, 2))` |

Mais detalhes da exploração de cada tabela estão em [`docs/data_discovery/`](docs/data_discovery/).

## Testes

- **Genéricos** (`schema.yml`): `unique` e `not_null` nas chaves primárias; `relationships` entre pedidos, clientes, itens e produtos; `accepted_values` para o status do pedido; `dbt_utils.expression_is_true` para valores positivos.
- **Singular** (`analytics/tests/assert_valor_pedido_positivo.sql`): nenhum pedido pode ter `valor_pedido` menor ou igual a zero.

## Perguntas de negócio

As consultas estão em `analytics/analyses/` e as respostas em [`analytics/analyses/respostas.md`](analytics/analyses/respostas.md):

1. Faturamento total e ticket médio por pedido
2. Faturamento por mês (janeiro a maio de 2026)
3. Os 3 clientes que mais geraram faturamento
4. Estado (UF) com maior faturamento
5. Produto que vendeu mais unidades
6. Clientes que nunca tiveram um pedido entregue
