-- Petstore — seeds from the design's NAMED EXAMPLES.
-- IDEMPOTENT: ON CONFLICT DO NOTHING everywhere.








-- named example: an admin User
INSERT INTO "user" ("email", "status", "password")
VALUES ('admin@example.com', 'active', 'seed-password-3-xxxxxxxxxxxx')
ON CONFLICT DO NOTHING;









