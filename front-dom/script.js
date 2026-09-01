const API_URL = "http://localhost:3000"; // adapte le port à ton API

const liste = document.getElementById("liste");
const etat = document.getElementById("etat");
const compteur = document.getElementById("compteur");
const filtreGenre = document.getElementById("filtre-genre");

// ---------- Exercice 1 : afficher la liste ----------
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
    // Champs réels renvoyés par GET /films : titre, genre (libellé), annee
    li.textContent = `${film.titre} — ${film.genre} — ${film.annee}`;
    liste.appendChild(li);
  });

  // Exercice 5 (piège) : mise à jour du compteur → 2e endroit
  compteur.textContent = `${films.length} film${films.length > 1 ? "s" : ""} affiché${films.length > 1 ? "s" : ""}`;
}

// ---------- Exercice 3 : chargement des films avec gestion des 3 états ----------
// genreId optionnel : si fourni, on filtre côté serveur via ?genre_id=
async function chargerFilms(genreId = "") {
  etat.textContent = "Chargement...";
  // Exercice 4 (piège) : on vide aussi ici pour éviter d'afficher l'ancienne liste pendant le chargement → 2e endroit
  liste.innerHTML = "";
  compteur.textContent = "";

  const url = genreId ? `${API_URL}/films?genre_id=${genreId}` : `${API_URL}/films`;

  try {
    const reponse = await fetch(url);
    if (!reponse.ok) {
      throw new Error(`Erreur serveur : ${reponse.status}`);
    }
    const films = await reponse.json();
    afficherFilms(films);
  } catch (erreur) {
    // Cas "serveur injoignable" (API arrêtée, mauvais port, etc.)
    etat.textContent = "Impossible de contacter le serveur. Réessaie plus tard.";
    console.error(erreur);
  }
}

// ---------- Exercice 4 : charger les genres et filtrer ----------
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

filtreGenre.addEventListener("change", () => {
  // Filtrage délégué au serveur (?genre_id=...), car GET /films ne renvoie
  // pas le genre_id dans chaque film, seulement son libellé (genre).
  chargerFilms(filtreGenre.value);
  // Exercice 5 (piège) : le compteur n'est PAS mis à jour ici directement.
  // chargerFilms() rappelle afficherFilms(), qui contient déjà la logique du compteur.
  // → Au total, 1 seul endroit dans le code gère réellement le compteur.
});

// ---------- Initialisation ----------
chargerGenres();
chargerFilms();
