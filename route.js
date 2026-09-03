import pool from "./db.js";
import 'dotenv/config';
import express from "express";

export const router = express.Router();

// Suppression d'un film
router.delete("/films/:id", async (req, res) => {
  const { id } = req.params;
  try {
    const result = await pool.query(
      "DELETE FROM film WHERE id = $1 RETURNING *",
      [id]
    );

    if (result.rowCount === 0) {
      return res.status(404).json({ erreur: `Aucun film avec l'id ${id}` });
    }

    res.json({ message: "Film supprimé", film: result.rows[0] });
  } catch (err) {
    console.error(err);
    res.status(500).json({ erreur: "Impossible de supprimer le film" });
  }
});

// Liste des genres
router.get('/genres', async (req, res) => {
    try {
        const result = await pool.query('SELECT * FROM genre ORDER BY id');
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Erreur serveur' });
    }
});

// Création d'un genre
router.post('/genres', async (req, res) => {
    const { libelle } = req.body;
    if (!libelle) {
        return res.status(400).json({ error: 'Le libellé est obligatoire' });
    }
    try {
        const result = await pool.query(
            'INSERT INTO genre (libelle) VALUES ($1) RETURNING *',
            [libelle]
        );
        res.status(201).json(result.rows[0]);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Erreur serveur' });
    }
});

// Liste des films (avec filtres optionnels et combinables : genre_id, disponible)
router.get('/films', async (req, res) => {
    const { genre_id, disponible, tri } = req.query;
    const genreIdParam = genre_id ?? null;
    const disponibleParam = disponible ?? null;

    let tri_column = "id";
    if (tri === "titre") {
        tri_column = "titre";
    }
    if (tri === "annee") {
        tri_column = "annee";
    }
    if (tri === "duree") {
        tri_column = "duree";
    }
    try {
        const result = await pool.query(
            `SELECT f.id, f.titre, f.annee, f.duree, f.support, f.disponible, g.libelle AS genre
             FROM film f
             JOIN genre g ON g.id = f.genre_id
             WHERE f.genre_id = COALESCE($1::integer, f.genre_id)
               AND f.disponible = COALESCE($2::boolean, f.disponible)
             ORDER BY f.${tri_column}`,
            [genreIdParam, disponibleParam]
        );
        res.json(result.rows);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Erreur serveur' });
    }
});

// Détail d'un film
router.get('/films/:id', async (req, res) => {
    try {
        const result = await pool.query(
            'SELECT * FROM film WHERE id = $1',
            [req.params.id]
        );
        if (result.rows.length === 0) {
            return res.status(404).json({ error: 'Film introuvable' });
        }
        res.json(result.rows[0]);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Erreur serveur' });
    }
});

// Création d'un film
// Exercice 1 : on n'accepte volontairement pas "disponible" du client, il garde
// toujours sa valeur par défaut (TRUE) définie dans le schéma.
router.post('/films', async (req, res) => {
    const { titre, annee, duree, support, genre_id } = req.body;

    const champsEnErreur = {};

    // Exercice 2a : champs obligatoires présents et non vides
    if (!titre || String(titre).trim() === "") {
        champsEnErreur.titre = "le titre est obligatoire";
    }
    if (annee === undefined || annee === null || String(annee).trim() === "") {
        champsEnErreur.annee = "l'année est obligatoire";
    }
    if (duree === undefined || duree === null || String(duree).trim() === "") {
        champsEnErreur.duree = "la durée est obligatoire";
    }
    if (!genre_id || String(genre_id).trim() === "") {
        champsEnErreur.genre_id = "le genre est obligatoire";
    }

    // Exercice 2b : le support, s'il est fourni, doit être dans la liste blanche
    const supportsValides = ["dvd", "bluray", "numerique"];
    if (support !== undefined && support !== null && support !== "" && !supportsValides.includes(support)) {
        champsEnErreur.support = `doit être l'un de : ${supportsValides.join(", ")}`;
    }

    // Exercice 2c : année comprise entre 1888 et l'année prochaine
    // On ne fait ce contrôle que si le champ annee est présent (sinon déjà signalé en 2a)
    if (!champsEnErreur.annee) {
        const anneeNombre = Number(annee); // Exercice 6 : conversion aussi côté serveur, voir commentaire plus bas
        const anneeMax = new Date().getFullYear() + 1;
        if (Number.isNaN(anneeNombre) || anneeNombre < 1888 || anneeNombre > anneeMax) {
            champsEnErreur.annee = `doit être entre 1888 et ${anneeMax}`;
        }
    }

    // Exercice 3 : réponse 400 avec le détail par champ
    if (Object.keys(champsEnErreur).length > 0) {
        return res.status(400).json({ erreur: "Données invalides", champs: champsEnErreur });
    }

    try {
        const result = await pool.query(
            `INSERT INTO film (titre, annee, duree, support, genre_id)
             VALUES ($1, $2, $3, COALESCE($4::support_enum, 'dvd'), $5)
             RETURNING *`,
            [titre, Number(annee), Number(duree), support || null, Number(genre_id)]
        );
        res.status(201).json(result.rows[0]);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Erreur serveur' });
    }
});
