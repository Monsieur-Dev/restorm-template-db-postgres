-- Petstore — executable CRUD examples, one block per model.
-- IDEMPOTENT: inserts ON CONFLICT DO NOTHING, updates/deletes keyed on
-- an existing row. Adapt the literals — these are living documentation
-- of the schema, exercised by the template CI.





-- ── User ──

-- CREATE
INSERT INTO "user" ("email", "password", "status", "nicknames", "settings")
VALUES ('crud-1@example.com', 'crud-password-2xxxxxxxxxx', (SELECT enum_first(NULL::"userstatus")), '{}', '{}'::jsonb)
ON CONFLICT DO NOTHING;

-- READ (list, soft-deleted rows excluded)
SELECT * FROM "user" WHERE "deleted_at" IS NULL LIMIT 20;
-- READ (one)
SELECT * FROM "user" WHERE "id" = (SELECT "id" FROM "user" LIMIT 1);

-- UPDATE (touches updated_at)
UPDATE "user" SET "email" = 'crud-77@example.com', "updated_at" = now() WHERE "id" = (SELECT "id" FROM "user" LIMIT 1);


-- DELETE (soft — the design declares soft-delete)
UPDATE "user" SET "deleted_at" = now() WHERE "id" = (SELECT "id" FROM "user" WHERE "deleted_at" IS NULL LIMIT 1);







-- ── AdminUser ──

-- CREATE
INSERT INTO "adminuser" ("email", "password", "status", "nicknames", "settings", "scope")
VALUES ('crud-1@example.com', 'crud-password-2xxxxxxxxxx', (SELECT enum_first(NULL::"userstatus")), '{}', '{}'::jsonb, 'crud-scope-6xxxxxxxxxx')
ON CONFLICT DO NOTHING;

-- READ (list)
SELECT * FROM "adminuser" LIMIT 20;
-- READ (one)
SELECT * FROM "adminuser" WHERE "id" = (SELECT "id" FROM "adminuser" LIMIT 1);

-- UPDATE
UPDATE "adminuser" SET "email" = 'crud-77@example.com' WHERE "id" = (SELECT "id" FROM "adminuser" LIMIT 1);


-- DELETE (hard)
DELETE FROM "adminuser" WHERE "id" = (SELECT "id" FROM "adminuser" ORDER BY "id" DESC LIMIT 1);







-- ── Order ──

-- CREATE: every column is either the identifier or a relation — insert
-- through the relation-aware application layer instead.

-- READ (list)
SELECT * FROM "order" LIMIT 20;
-- READ (one)
SELECT * FROM "order" WHERE "id" = (SELECT "id" FROM "order" LIMIT 1);


-- DELETE (hard)
DELETE FROM "order" WHERE "id" = (SELECT "id" FROM "order" ORDER BY "id" DESC LIMIT 1);


