# EP4 - Implementação e Manipulação de Dados (Personal Trainer)
Este repositório contém scripts SQL para criação, povoamento e manipulação de um banco de dados relacional
referente ao minimundo **Sistema de Agendamento de Treinos – Personal Trainer**.

## Conteúdo
- `schema.sql` — DDL (CREATE TABLE) para PostgreSQL.
- `inserts.sql` — Exemplos de INSERT para povoar as tabelas principais.
- `selects.sql` — Consultas SELECT exemplares (JOIN, WHERE, ORDER BY, LIMIT).
- `updates_deletes.sql` — Exemplos de UPDATE e DELETE (mínimo 3 cada).

## Como executar
1. Crie um banco PostgreSQL (ex.: `ep4_pt_db`).
2. Execute `schema.sql` para criar o esquema:
   `psql -U seu_usuario -d ep4_pt_db -f schema.sql`
3. Execute `inserts.sql` para povoar os dados:
   `psql -U seu_usuario -d ep4_pt_db -f inserts.sql`
4. Teste as consultas em `selects.sql` e os comandos de `updates_deletes.sql`.

## Observações
- Os scripts foram elaborados para PostgreSQL; pequenos ajustes podem ser necessários para outros SGBDs.
- Controles de integridade (ON DELETE CASCADE/RESTRICT) foram aplicados nas FKs conforme justificativa no documento lógico.
- Se desejar, posso preparar um único script `full_setup.sql` que cria e popula tudo em sequência.
