/*
exercice 10
*/
SELECT
    g.libelle AS genre,
    COUNT(f.id) AS nombre_films,
    ROUND(AVG(f.duree), 1) AS duree_moyenne
FROM genre g
JOIN film f ON f.genre_id = g.id
GROUP BY g.id, g.libelle
ORDER BY nombre_films DESC;