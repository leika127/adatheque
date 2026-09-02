const API_URL = "http://localhost:3000"; // adapte le port à ton API

const liste = document.getElementById("liste");
const etat = document.getElementById("etat");
const compteur = document.getElementById("compteur");
const filtreGenre = document.getElementById("filtre-genre");
const rechercheTitre = document.getElementById("recherche-titre");
const triAnnee = document.getElementById("tri-annee");

let filmsRecus = []; // films tels que reçus du serveur (déjà filtrés par genre + triés par année)

// ---------- Affichage : liste + compteur ----------
function afficherFilms(films) {
  // Exercice 4 (piège) : on vide la liste avant de la reconstruire → 1er endroit
  liste.innerHTML = "";

  if (films.length === 0) {
    // Exercice 3 : cas "Aucun film"
    etat.textContent = "Aucun film";
    // Exercice 5 (piège) : mise à jour du compteur → 1er endroit
    compteur.textContent = "0 film affiché";
    return;
  }

  etat.textContent = "";

  films.forEach(film => {
    const li = document.createElement("li");
    li.textContent = `${film.titre} — ${film.genre} — ${film.annee}`;
    liste.appendChild(li);
  });

  // Exercice 5 (piège) : mise à jour du compteur → 2e endroit
  compteur.textContent = `${films.length} film${films.length > 1 ? "s" : ""} affiché${films.length > 1 ? "s" : ""}`;
}

// ---------- Exercice 9 : recherche par titre, appliquée sur les films déjà reçus ----------
// Combine la recherche (client) avec ce que le serveur a déjà filtré/trié (genre + année)
function appliquerRecherche() {
  const texte = rechercheTitre.value.trim().toLowerCase();

  const filmsFiltres = texte
    ? filmsRecus.filter(film => film.titre.toLowerCase().includes(texte))
    : filmsRecus;

  afficherFilms(filmsFiltres);
}

// ---------- Exercice 3 + 4 + 10 : chargement des films (genre + tri gérés par le serveur) ----------
// ⚠️ Une seule déclaration de chargerFilms dans tout le fichier.
async function chargerFilms() {
  etat.textContent = "Chargement...";
  // Exercice 4 (piège) : on vide aussi ici pour éviter d'afficher l'ancienne liste pendant le chargement → 2e endroit
  liste.innerHTML = "";
  compteur.textContent = "";

  const genreId = filtreGenre.value;
  const sens = triAnnee.value; // "", "asc" ou "desc"

  const params = new URLSearchParams();
  if (genreId) params.set("genre_id", genreId);
  if (sens) params.set("tri", "annee"); // l'API trie par année en ordre croissant

  const url = params.toString() ? `${API_URL}/films?${params}` : `${API_URL}/films`;

  try {
    const reponse = await fetch(url);
    if (!reponse.ok) {
      throw new Error(`Erreur serveur : ${reponse.status}`);
    }
    let films = await reponse.json();

    // Exercice 10 : l'API ne trie qu'en croissant, on inverse côté client pour "desc"
    if (sens === "desc") {
      films = films.reverse();
    }

    filmsRecus = films;
    appliquerRecherche(); // réapplique aussi la recherche titre en cours, s'il y en a une
  } catch (erreur) {
    // Cas "serveur injoignable" (API arrêtée, mauvais port, etc.)
    etat.textContent = "Impossible de contacter le serveur. Réessaie plus tard.";
    console.error(erreur);
  }
}

// ---------- Exercice 4 : charger les genres pour le select ----------
async function chargerGenres() {
  try {
    const reponse = await fetch(`${API_URL}/genres`);
    if (!reponse.ok) {
      throw new Error(`Erreur serveur : ${reponse.status}`);
    }
    const genres = await reponse.json();

    genres.forEach(genre => {
      const option = document.createElement("option");
      option.value = genre.id;
      option.textContent = genre.libelle;
      filtreGenre.appendChild(option);
    });
  } catch (erreur) {
    console.error("Impossible de charger les genres :", erreur);
  }
}

// ---------- Écouteurs ----------
filtreGenre.addEventListener("change", chargerFilms);
triAnnee.addEventListener("change", chargerFilms);
rechercheTitre.addEventListener("input", appliquerRecherche); // pas besoin de re-fetch, juste refiltrer

// ---------- Initialisation ----------
chargerGenres();
chargerFilms();
