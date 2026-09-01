import { useState, useEffect } from "react";

const API_URL = "http://localhost:3000"; // adapte le port à ton API

function ListeFilms() {
  const [films, setFilms] = useState([]);
  const [genres, setGenres] = useState([]);
  const [genreSelectionne, setGenreSelectionne] = useState("");
  const [etat, setEtat] = useState("Chargement...");

  // Chargement des genres : une seule fois au montage → tableau de dépendances vide []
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

  // Exercice 7 : chargement des films, relancé à chaque changement de genreSelectionne
  useEffect(() => {
    async function chargerFilms() {
      setEtat("Chargement...");
      setFilms([]);

      const url = genreSelectionne
        ? `${API_URL}/films?genre_id=${genreSelectionne}`
        : `${API_URL}/films`;

      try {
        const reponse = await fetch(url);
        if (!reponse.ok) throw new Error(`Erreur serveur : ${reponse.status}`);
        const data = await reponse.json();
        setFilms(data);
        setEtat(data.length === 0 ? "Aucun film" : "");
      } catch (erreur) {
        setEtat("Impossible de contacter le serveur. Réessaie plus tard.");
        console.error(erreur);
      }
    }
    chargerFilms();
  }, [genreSelectionne]);
  // ⚠️ Exercice 7 — piège du tableau de dépendances :
  // Avec [] ici (au lieu de [genreSelectionne]), le useEffect ne se relance
  // jamais quand on change le select : la valeur de genreSelectionne utilisée
  // dans l'effet reste "figée" sur sa valeur du premier rendu (closure).
  // Résultat : le filtre ne fait rien.
  //
  // À l'inverse, si on OUBLIE le tableau de dépendances entièrement (pas de
  // deuxième argument à useEffect), l'effet se relance après CHAQUE rendu.
  // Comme il appelle setFilms/setEtat, qui provoquent un nouveau rendu,
  // qui relance l'effet, etc. → boucle infinie de requêtes.
  // Ce que j'avais oublié : le tableau de dépendances est ce qui dit à React
  // "ne relance cet effet que quand CETTE valeur change" — sans lui, pas de
  // condition, donc ça tourne en boucle.

  return (
    <>
      <h1>Liste des films</h1>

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

      <p>
        {films.length} film{films.length > 1 ? "s" : ""} affiché
        {films.length > 1 ? "s" : ""}
      </p>

      <div>{etat}</div>

      <ul>
        {films.map((film) => (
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
  Exercice 8 — comparer (réponse en commentaire)
  ================================

  a. Nombre de lignes de chaque version :
     - Vanilla (index.html + script.js) : 54 + 89 = 143 lignes
     - React (ce fichier ListeFilms.jsx, sans ce bloc de commentaire) : 97 lignes
     → La version React est plus courte, malgré une fonctionnalité identique.

  b. Dans la version React, combien de fois ai-je écrit
     "vider la liste" ou "mettre à jour le compteur" ?
     → 0 fois. Il n'y a nulle part un `liste.innerHTML = ""` ni un calcul
       manuel du texte du compteur : le compteur est directement dérivé de
       `films.length` dans le JSX, et la liste affichée est toujours le
       reflet exact du tableau `films` en mémoire — pas besoin de la vider
       "à la main" avant de la reconstruire.

  c. En une phrase, ce que React fait à ma place :
     → React garde le DOM synchronisé avec l'état à chaque changement,
       donc je décris seulement CE QUE l'écran doit montrer à partir de
       l'état, jamais COMMENT le modifier étape par étape.
*/
