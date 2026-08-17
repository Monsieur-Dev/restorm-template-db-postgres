# restorm-template-db-postgres

The official Restorm template deriving a **PostgreSQL schema + CRUD
scripts** from an API design: tables from the models (inheritance
flattened, CREATEs in TOPOLOGICAL order), enum types, NOT NULL from
required, CHECK constraints from the validations, defaults, foreign
keys from the relations (guarded, added after every table), junction
tables for n-n relations, `created_at`/`updated_at` and soft-delete
columns from the design toggles, indexes from the *searchable*
intention, and seeds from the named examples.

**Every script is IDEMPOTENT** — the CI plays the DDL and the seeds
TWICE in a row against a real PostgreSQL before anything ships. Only
scripts are produced: Restorm never connects to a database itself.

Generated files: `schema.sql` (types + tables + constraints + indexes),
`seed.sql` (named examples, `ON CONFLICT DO NOTHING`), `crud.sql`
(executable INSERT/SELECT/UPDATE/DELETE examples per model).

## Fork this repo

Same recipe as the server templates
([typescript](https://github.com/Monsieur-Dev/restorm-template-server-typescript),
[dotnet](https://github.com/Monsieur-Dev/restorm-template-server-dotnet)):
fork, edit `template/`, keep `restorm-template.json` accurate, point
Restorm's Code section at your fork. MySQL / SQLite / SQL Server /
MongoDB variants are forks of this one. The context shape is documented
by `docs/design-codegen-context.schema.json`.
