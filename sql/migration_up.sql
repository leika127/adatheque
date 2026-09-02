-- =====================================================================
--  adatheque
--  migration_up.sql — création complète
-- =====================================================================

CREATE TYPE support_enum AS ENUM ('dvd', 'bluray', 'numerique');

CREATE TABLE genre (
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE film (
    id SERIAL PRIMARY KEY,
    titre VARCHAR(150) NOT NULL,
    annee INTEGER,
    duree INTEGER,
    support support_enum NOT NULL DEFAULT 'dvd',
    disponible BOOLEAN NOT NULL DEFAULT TRUE,
    genre_id INTEGER NOT NULL REFERENCES genre(id)
);
