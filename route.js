import pool from "./db.js";
import 'dotenv/config';
import express from "express"

export const router = express.Router();

router.get("/", async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT
      a.id,
      a.titre,
      a.realisateur,  
      a.annee_sortie,
      a.genre,
      a.duree
        FROM film`
    );
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Internal Server Error" });
  }
});


router.delete("/:id", async (req, res) => {
  const { film_id } = req.params;
try {
    const result = await pool.query(
      "DELETE FROM  WHERE id = $1 RETURNING *",
      [id]
    );

    if (result.rowCount === 0) {
      return res.status(404).json({ erreur: `Aucun film avec l'id ${id}` })

    }

        res.json({ message: "Film supprimé", film: result.rows[0] });
  }
   catch (err) {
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
    console.log("tri :", tri);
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
router.post('/films', async (req, res) => {
    const { titre, annee, duree, support, disponible, genre_id } = req.body;
    if (!titre || !genre_id) {
        return res.status(400).json({ error: 'Le titre et le genre sont obligatoires' });
    }
    try {
        const result = await pool.query(
            `INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
             VALUES ($1, $2, $3, COALESCE($4::support_enum, 'dvd'), COALESCE($5, TRUE), $6)
             RETURNING *`,
            [titre, annee, duree, support, disponible, genre_id]
        );
        res.status(201).json(result.rows[0]);
    } catch (err) {
        console.error(err);
        res.status(500).json({ error: 'Erreur serveur' });
    }
});
