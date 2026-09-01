-- =====================================================================
--  adateque
--  migration_down.sql — suppression complète
--
--  Ordre inverse exact du up : niveau 3 → 2 → 1 → 0, PUIS les types.
--  IF EXISTS partout : le script doit passer même si rien n'existe.
-- =====================================================================

DROP TABLE IF EXISTS movie;
DROP TABLE IF EXISTS genre;
DROP TYPE IF EXISTS support_enum;
