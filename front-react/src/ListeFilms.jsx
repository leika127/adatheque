import { useState, useEffect } from "react";

const API_URL = "http://localhost:3000"; // adapte le port à ton API

function ListeFilms() {
  const [films, setFilms] = useState([]);
  const [genres, setGenres] = useState([]);
  const [genreSelectionne, setGenreSelectionne] = useState("");
  const [recherche, setRecherche] = useState(""); // Exercice 9
  const [triAnnee, setTriAnnee] = useState(""); // Exercice 10 : "", "asc" ou "desc"
  const [etat, setEtat] = useState("Chargement...");

  // Genres : une seule fois au montage
  useEffect(() => {
    async function chargerGenres() {
      try {
        const reponse = await fetch(`${API_URL}/genres`);
        if (!reponse.ok) throw new Error(`Erreur serveur : ${reponse.status}`);
        setGenres(await reponse.json());
      } catch (erreur) {
        console.error("Impossible de charger les genres :", erreur);
      }
    }
    chargerGenres();
  }, []);

  // Films : relancé quand le genre OU le tri changent (pas la recherche, gérée en local)
  useEffect(() => {
    async function chargerFilms() {
      setEtat("Chargement...");
      setFilms([]);

      const params = new URLSearchParams();
      if (genreSelectionne) params.set("genre_id", genreSelectionne);
      if (triAnnee) params.set("tri", "annee"); // l'API trie en croissant

      const url = params.toString() ? `${API_URL}/films?${params}` : `${API_URL}/films`;

      try {
        const reponse = await fetch(url);
        if (!reponse.ok) throw new Error(`Erreur serveur : ${reponse.status}`);
        let data = await reponse.json();

        if (triAnnee === "desc") {
          data = data.reverse();
        }

        setFilms(data);
        setEtat(data.length === 0 ? "Aucun film" : "");
      } catch (erreur) {
        setEtat("Impossible de contacter le serveur. Réessaie plus tard.");
        console.error(erreur);
      }
    }
    chargerFilms();
  }, [genreSelectionne, triAnnee]);
  // ⚠️ Exercice 9/10 — piège du tableau de dépendances, suite :
  // `recherche` n'est PAS dans ce tableau, volontairement : la recherche ne
  // nécessite pas un nouvel appel serveur, juste un nouveau filtrage de
  // `films` déjà en mémoire. Si on l'avait mise ici, ça aurait déclenché un
  // fetch réseau à chaque frappe clavier — inutile et lent.

  // Exercice 9 : la liste affichée = films (déjà filtrés/triés par le serveur)
  // + recherche appliquée en local. Calculée à chaque rendu, jamais stockée
  // dans un state séparé : pas de désynchronisation possible.
  const filmsAffiches = recherche
    ? films.filter((film) =>
        film.titre.toLowerCase().includes(recherche.toLowerCase())
      )
    : films;

  return (
    <>
      <h1>Liste des films</h1>

      <input
        type="text"
        placeholder="Rechercher un titre..."
        value={recherche}
        onChange={(e) => setRecherche(e.target.value)}
      />

      <select
        value={genreSelectionne}
        onChange={(e) => setGenreSelectionne(e.target.value)}
      >
        <option value="">Tous les genres</option>
        {genres.map((genre) => (
          <option key={genre.id} value={genre.id}>
            {genre.libelle}
          </option>
        ))}
      </select>

      <select value={triAnnee} onChange={(e) => setTriAnnee(e.target.value)}>
        <option value="">Pas de tri</option>
        <option value="asc">Année ↑</option>
        <option value="desc">Année ↓</option>
      </select>

      <p>
        {filmsAffiches.length} film{filmsAffiches.length > 1 ? "s" : ""} affiché
        {filmsAffiches.length > 1 ? "s" : ""}
      </p>

      <div>{etat}</div>

      <ul>
        {filmsAffiches.map((film) => (
          <li key={film.id}>
            {film.titre} — {film.genre} — {film.annee}
          </li>
        ))}
      </ul>
    </>
  );
}

export default ListeFilms;

/*
  ================================
  La question de fin
  ================================

  À partir de quel moment React devient-il rentable ?

  Sur ce TP, la différence de lignes reste modeste (~100 vs ~150 lignes),
  mais la vraie bascule ne se voit pas au nombre de lignes : elle se voit
  au nombre d'ÉTATS QUI SE COMBINENT. Avec un seul filtre (genre), le
  vanilla restait gérable. Dès qu'on a ajouté recherche + tri + genre,
  chaque nouvel état en vanilla oblige à revérifier tous les endroits où
  la liste est reconstruite et le compteur mis à jour, pour être sûr que
  rien n'a été oublié. En React, ajouter `recherche` et `triAnnee` n'a
  demandé aucune modification de la logique d'affichage existante : le
  JSX se contente de refléter les nouveaux states. Je dirais que React
  devient rentable dès qu'un écran a plus de deux filtres/contrôles
  combinables, ou dès qu'on prévoit d'en ajouter d'autres plus tard.
*/
