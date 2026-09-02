-- =====================================================================
--  adatheque
--  queries.sql — quelques requêtes utiles pour explorer/tester la base
-- =====================================================================

-- Nombre total de films
SELECT COUNT(*) FROM film;

-- Liste des films avec le libellé de leur genre (jointure)
SELECT f.titre, f.annee, g.libelle AS genre
FROM film f
JOIN genre g ON g.id = f.genre_id
ORDER BY f.titre;

-- Films disponibles uniquement
SELECT titre, annee FROM film WHERE disponible = TRUE;

-- Nombre de films par genre
SELECT g.libelle, COUNT(f.id) AS nombre_de_films
FROM genre g
LEFT JOIN film f ON f.genre_id = g.id
GROUP BY g.libelle
ORDER BY nombre_de_films DESC;

-- Films les plus récents
SELECT titre, annee FROM film ORDER BY annee DESC LIMIT 5;
