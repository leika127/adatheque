import { useState, useEffect } from "react";

const API_URL = "http://localhost:3000"; // adapte le port à ton API

function ListeFilms() {
  const [films, setFilms] = useState([]);
  const [genres, setGenres] = useState([]);
  const [genreSelectionne, setGenreSelectionne] = useState("");
  const [recherche, setRecherche] = useState("");
  const [triAnnee, setTriAnnee] = useState("");
  const [etat, setEtat] = useState("Chargement...");

  // ---------- Exercice 4 : état du formulaire contrôlé ----------
  // Chaque champ a son propre state : c'est lui qui pilote value + onChange.
  const [titreFormulaire, setTitreFormulaire] = useState("");
  const [anneeFormulaire, setAnneeFormulaire] = useState("");
  const [dureeFormulaire, setDureeFormulaire] = useState("");
  const [supportFormulaire, setSupportFormulaire] = useState("dvd");
  const [genreFormulaire, setGenreFormulaire] = useState("");

  // Exercice 7 : erreurs par champ, telles que renvoyées par l'API
  // Forme : { annee: "doit être entre 1888 et 2027", titre: "..." }
  const [erreursChamps, setErreursChamps] = useState({});

  useEffect(() => {
    const chargerGenres = async () => {
      try {
        const reponse = await fetch(`${API_URL}/genres`);
        if (!reponse.ok) {
          throw new Error(`Erreur serveur : ${reponse.status}`);
        }
        setGenres(await reponse.json());
      } catch (erreur) {
        console.error("Impossible de charger les genres :", erreur);
      }
    };
    chargerGenres();
  }, []);

  // Déclarée AVANT le useEffect qui l'appelle (voir erreur ESLint plus bas)
  const chargerFilms = async () => {
    setEtat("Chargement...");
    setFilms([]);

    const params = new URLSearchParams();
    if (genreSelectionne) {
      params.set("genre_id", genreSelectionne);
    }
    if (triAnnee) {
      params.set("tri", "annee");
    }

    const url = params.toString() ? `${API_URL}/films?${params}` : `${API_URL}/films`;

    try {
      const reponse = await fetch(url);
      if (!reponse.ok) {
        throw new Error(`Erreur serveur : ${reponse.status}`);
      }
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
  };

  useEffect(() => {
    // Pattern de chargement de données classique (loading -> fetch -> résultat),
    // recommandé par React lui-même ; ce n'est pas une vraie cascade de rendus ici.
    // eslint-disable-next-line react-hooks/set-state-in-effect
    chargerFilms();
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [genreSelectionne, triAnnee]);

  // ---------- Exercice 5, 6, 7 : soumission du formulaire ----------
  const gererSoumissionFormulaire = async (evenement) => {
    evenement.preventDefault(); // Exercice 4 : indispensable, sinon rechargement de page
    setErreursChamps({});

    // Exercice 6 — Number() côté front ET côté serveur, pourquoi les deux ?
    // Côté front : e.target.value est TOUJOURS une chaîne (même pour un
    // <input type="number">). Si on envoie la chaîne telle quelle dans le
    // JSON, l'API reçoit "2020" et pas 2020. On convertit ici pour envoyer
    // un JSON propre, avec de vrais nombres.
    // Côté serveur : on reconvertit quand même avec Number(), car on ne
    // fait jamais confiance à ce qu'envoie le client — n'importe qui peut
    // appeler l'API directement (Postman, curl, un autre front, un script
    // malveillant) en contournant complètement ce formulaire React. Le
    // serveur est le dernier rempart, donc il doit re-valider par lui-même.
    const corpsRequete = {
      titre: titreFormulaire,
      annee: Number(anneeFormulaire),
      duree: Number(dureeFormulaire),
      support: supportFormulaire,
      genre_id: Number(genreFormulaire),
    };

    try {
      const reponse = await fetch(`${API_URL}/films`, {
        method: "POST", // Exercice 5, élément 1/3
        headers: { "Content-Type": "application/json" }, // Exercice 5, élément 2/3
        // Sans ce header, Express (express.json()) ne parse pas le corps :
        // req.body est vide côté serveur, donc TOUTES les validations
        // "champ obligatoire" se déclenchent, même si tu as bien tout rempli.
        body: JSON.stringify(corpsRequete), // Exercice 5, élément 3/3
      });

      // Exercice 7 : fetch ne lève PAS d'exception sur un 400/500,
      // seulement sur une panne réseau. Il faut tester reponse.ok soi-même.
      if (!reponse.ok) {
        const erreurJson = await reponse.json();
        setErreursChamps(erreurJson.champs || {});
        return;
      }

      const filmCree = await reponse.json();
      void filmCree; // utilisée uniquement par la méthode B, laissée en commentaire plus bas

      // Réinitialise le formulaire après succès
      setTitreFormulaire("");
      setAnneeFormulaire("");
      setDureeFormulaire("");
      setSupportFormulaire("dvd");
      setGenreFormulaire("");

      // ---------- Exercice 8 : rafraîchir la liste ----------
      // MÉTHODE A (utilisée ici) : refetch complet.
      chargerFilms();

      // MÉTHODE B (alternative, commentée) : mise à jour locale directe,
      // sans nouvel appel réseau :
      //
      // setFilms((filmsActuels) => [...filmsActuels, filmCree]);
      //
      // Différence observée :
      // - Le refetch (A) redemande TOUT à l'API, qui refait la jointure
      //   avec `genre` : le nouveau film arrive avec le bon libellé de
      //   genre (`film.genre`). Il respecte aussi automatiquement le
      //   filtre et le tri en cours (si le film ne correspond pas au
      //   genre filtré, l'API elle-même ne le renverra pas).
      // - La mise à jour locale (B) est plus rapide (pas d'aller-retour
      //   réseau supplémentaire), MAIS `filmCree` ne contient que les
      //   colonnes brutes de la table `film` (genre_id, pas de libellé
      //   `genre`) — il faudrait aller chercher le libellé soi-même dans
      //   le state `genres`. Elle ignore aussi le filtre/tri en cours :
      //   le film s'ajouterait à la liste même s'il ne correspond pas au
      //   genre actuellement filtré.
      //
      // Choix pour un projet à quatre : je choisirais A (refetch). Sur un
      // projet à plusieurs personnes, la source de vérité unique (la base,
      // via l'API) évite les bugs de désynchronisation quand quelqu'un
      // d'autre modifie la logique de filtrage/tri sans toucher au code
      // d'ajout. B est une optimisation prématurée ici : le gain de
      // rapidité ne vaut pas le risque de state qui diverge de la BDD à
      // plusieurs personnes qui touchent le même fichier.
    } catch (erreur) {
      console.error("Impossible d'ajouter le film :", erreur);
    }
  };

  const filmsAffiches = recherche
    ? films.filter((film) => {
        return film.titre.toLowerCase().includes(recherche.toLowerCase());
      })
    : films;

  return (
    <>
      <h1>Liste des films</h1>

      {/* ---------- Exercice 4 : formulaire d'ajout ---------- */}
      <form onSubmit={gererSoumissionFormulaire}>
        <div>
          <input
            type="text"
            placeholder="Titre du film"
            value={titreFormulaire}
            onChange={(e) => setTitreFormulaire(e.target.value)}
          />
          {erreursChamps.titre && <span> {erreursChamps.titre}</span>}
        </div>

        <div>
          <input
            type="number"
            placeholder="Année"
            value={anneeFormulaire}
            onChange={(e) => setAnneeFormulaire(e.target.value)}
          />
          {erreursChamps.annee && <span> {erreursChamps.annee}</span>}
        </div>

        <div>
          <input
            type="number"
            placeholder="Durée (minutes)"
            value={dureeFormulaire}
            onChange={(e) => setDureeFormulaire(e.target.value)}
          />
          {erreursChamps.duree && <span> {erreursChamps.duree}</span>}
        </div>

        <div>
          <select
            value={supportFormulaire}
            onChange={(e) => setSupportFormulaire(e.target.value)}
          >
            <option value="dvd">DVD</option>
            <option value="bluray">Blu-ray</option>
            <option value="numerique">Numérique</option>
          </select>
          {erreursChamps.support && <span> {erreursChamps.support}</span>}
        </div>

        <div>
          <select
            value={genreFormulaire}
            onChange={(e) => setGenreFormulaire(e.target.value)}
          >
            <option value="">Choisir un genre</option>
            {genres.map((genre) => (
              <option key={genre.id} value={genre.id}>
                {genre.libelle}
              </option>
            ))}
          </select>
          {erreursChamps.genre_id && <span> {erreursChamps.genre_id}</span>}
        </div>

        <button type="submit">Ajouter le film</button>
      </form>

      {/* ---------- Recherche + filtre + tri ---------- */}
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
