# 🎬 Adathèque

Catalogue de films d'une médiathèque : une base de données **PostgreSQL** (lancée avec **Docker**), une **API REST Node.js / Express** et deux interfaces pour la consulter, l'une en **JavaScript natif (DOM)** et l'autre en **React**.

Projet réalisé dans le cadre de ma formation à **Ada Tech School** (Titre Pro Concepteur Développeur d'Applications).

---

## ✨ Fonctionnalités

- Lister les films avec leur genre, leur année et leur durée
- **Filtrer** par genre et par disponibilité (filtres combinables)
- **Trier** par titre, par année ou par durée
- **Rechercher** un film par son titre (côté front)
- **Ajouter** un film avec un formulaire React contrôlé
- **Validation des données côté serveur** : champs obligatoires, liste blanche des supports (`dvd`, `bluray`, `numerique`), année comprise entre 1888 et l'année prochaine. Les erreurs sont renvoyées **champ par champ** et affichées sous chaque champ du formulaire
- Gérer les genres : liste et création
- Supprimer un film

## 🛠️ Stack technique

| Partie | Technologies |
|---|---|
| Base de données | PostgreSQL 16, Docker Compose |
| Back-end | Node.js, Express 5, `pg` (requêtes SQL paramétrées), dotenv, CORS |
| Front-end | React 19 + Vite, et une version JavaScript natif (DOM) |
| Documentation | Swagger (`swagger.json`), dictionnaire de données |

## 📁 Organisation du projet

```
adatheque/
├── conception/
│   └── dictionnaire.md      # Dictionnaire de données (tables, types, relations)
├── sql/
│   ├── migration_up.sql     # Création des tables et du type support_enum
│   ├── migration_down.sql   # Suppression (retour en arrière)
│   ├── seed.sql             # Jeu de données de départ (genres et films)
│   └── queries.sql          # Requêtes SQL d'entraînement
├── front-dom/               # Interface en JavaScript natif
├── front-react/             # Interface en React (Vite)
├── docker-compose.yml       # Conteneur PostgreSQL
├── db.js                    # Connexion à la base (pool pg)
├── route.js                 # Routes de l'API
├── server.js                # Point d'entrée du serveur Express
└── swagger.json             # Documentation de l'API
```

## 🗄️ Modèle de données

- **genre** (`id`, `libelle`)
- **film** (`id`, `titre`, `annee`, `duree`, `support`, `disponible`, `genre_id`)
- Relation **1-N** : un genre peut avoir plusieurs films, et chaque film a un seul genre.

Le détail se trouve dans [`conception/dictionnaire.md`](conception/dictionnaire.md).

## 🔌 Routes de l'API

| Méthode | Route | Description |
|---|---|---|
| GET | `/genres` | Liste des genres |
| POST | `/genres` | Créer un genre |
| GET | `/films` | Liste des films (paramètres facultatifs : `genre_id`, `disponible`, `tri=titre\|annee\|duree`) |
| GET | `/films/:id` | Détail d'un film |
| POST | `/films` | Créer un film (avec validation) |
| DELETE | `/films/:id` | Supprimer un film |

## 🚀 Lancer le projet en local

**Prérequis** : Node.js et Docker installés.

1. **Démarrer la base de données.** Au premier lancement, les tables sont créées et remplies automatiquement.
   ```bash
   docker compose up -d
   ```

2. **Créer un fichier `.env`** à la racine du projet :
   ```env
   PGUSER=adatheque
   PGPASSWORD=adatheque
   PGDATABASE=adatheque
   PGHOST=localhost
   PGPORT=5432
   PORT=3000
   ```

3. **Installer les dépendances et lancer l'API** :
   ```bash
   npm install
   npm run dev
   ```
   L'API répond sur `http://localhost:3000`.

4. **Lancer le front React** (dans un autre terminal) :
   ```bash
   cd front-react
   npm install
   npm run dev
   ```
