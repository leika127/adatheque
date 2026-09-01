# Dictionnaire de données — adatheque

## Types personnalisés

### `support_enum`
Type énuméré définissant les supports physiques/numériques possibles pour un film.

| Valeur | Description |
|---|---|
| `dvd` | Support DVD |
| `bluray` | Support Blu-ray |
| `numerique` | Support numérique (dématérialisé) |

---

## Table `genre`

Référentiel des genres cinématographiques.

| Colonne | Type | Contraintes | Description |
|---|---|---|---|
| `id` | SERIAL | PRIMARY KEY | Identifiant unique auto-incrémenté du genre |
| `libelle` | VARCHAR(50) | NOT NULL, UNIQUE | Nom du genre (ex : "Action", "Comédie"). Ne peut pas être vide, ne peut pas être dupliqué |

---

## Table `film`

Catalogue des films de la médiathèque.

| Colonne | Type | Contraintes | Description |
|---|---|---|---|
| `id` | SERIAL | PRIMARY KEY | Identifiant unique auto-incrémenté du film |
| `titre` | VARCHAR(150) | NOT NULL | Titre du film |
| `annee` | INTEGER | — | Année de sortie du film (facultatif) |
| `duree` | INTEGER | — | Durée du film en minutes (facultatif) |
| `support` | support_enum | NOT NULL, DEFAULT `'dvd'` | Support physique/numérique du film (voir type `support_enum`) |
| `disponible` | BOOLEAN | NOT NULL, DEFAULT `TRUE` | Indique si le film est actuellement disponible à l'emprunt |
| `genre_id` | INTEGER | NOT NULL, FOREIGN KEY → `genre(id)` | Genre auquel le film est rattaché |

---

## Relations

- `film.genre_id` → `genre.id` : chaque film appartient à **un seul** genre (relation 1-N : un genre peut être associé à plusieurs films).