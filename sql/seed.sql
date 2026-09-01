SELECT COUNT(*) FROM film;
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Science Fiction');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Action');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Comedy');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Drama');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Horror');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Romance');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Thriller');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Documentary');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Animation');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Adventure');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Fantasy');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Mystery');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Crime');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Musical');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Biography');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'War');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Western');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Family');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Sport');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'History');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Short');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Film-Noir');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Reality-TV');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Talk-Show');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Game-Show');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'News');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Music');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Adult');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Short Film');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Experimental');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Cult');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Silent');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Avant-Garde');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Epic');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Martial Arts');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Superhero');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Disaster');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Psychological');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Satire');
INSERT INTO genre (id, libelle) VALUES (DEFAULT, 'Parody');

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Inception', 2010, 148, 'bluray', TRUE, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Dark Knight', 2008, 152, 'bluray', TRUE, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Grand Budapest Hotel', 2014, 99, 'bluray', TRUE, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Blade Runner', 1982, 117, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Interstellar', 2014, 169, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Matrix', 1999, 136, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Arrival', 2016, 116, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Dune', 2021, 155, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Alien', 1979, 117, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('E.T. the Extra-Terrestrial', 1982, 115, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Minority Report', 2002, 145, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Die Hard', 1988, 132, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Mad Max: Fury Road', 2015, 120, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('John Wick', 2014, 101, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Dark Knight', 2008, 152, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Speed', 1994, 116, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Mission: Impossible', 1996, 110, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Terminator 2: Judgment Day', 1991, 137, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Gladiator', 2000, 155, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Action'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Some Like It Hot', 1959, 121, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Grand Budapest Hotel', 2014, 99, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Groundhog Day', 1993, 101, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Superbad', 2007, 113, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Bridesmaids', 2011, 125, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Hangover', 2009, 100, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Dumb and Dumber', 1994, 107, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Forrest Gump', 1994, 142, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Shawshank Redemption', 1994, 142, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Fight Club', 1999, 139, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Godfather', 1972, 175, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('American Beauty', 1999, 122, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('A Beautiful Mind', 2001, 135, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Whiplash', 2014, 106, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Parasite', 2019, 132, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Shining', 1980, 146, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Get Out', 2017, 104, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Hereditary', 2018, 127, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('A Nightmare on Elm Street', 1984, 91, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Exorcist', 1973, 122, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('It', 2017, 135, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Horror'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Pride and Prejudice', 2005, 129, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Titanic', 1997, 195, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('La La Land', 2016, 128, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Notting Hill', 1999, 124, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Notebook', 2004, 123, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Before Sunrise', 1995, 101, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Romance'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Se7en', 1995, 127, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Gone Girl', 2014, 149, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('No Country for Old Men', 2007, 122, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Shutter Island', 2010, 138, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Prisoners', 2013, 153, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Zodiac', 2007, 157, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('March of the Penguins', 2005, 80, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Documentary'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Free Solo', 2018, 100, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Documentary'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Won''t You Be My Neighbor?', 2018, 94, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Documentary'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('An Inconvenient Truth', 2006, 96, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Documentary'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Icarus', 2017, 121, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Documentary'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Spirited Away', 2001, 125, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Toy Story', 1995, 81, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Coco', 2017, 105, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Lion King', 1994, 88, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Wall-E', 2008, 98, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Your Name.', 2016, 106, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Animation'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Indiana Jones and the Raiders of the Lost Ark', 1981, 115, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Goonies', 1985, 114, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Jumanji', 1995, 104, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Life of Pi', 2012, 127, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Revenant', 2015, 156, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Lord of the Rings: The Fellowship of the Ring', 2001, 178, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Pan''s Labyrinth', 2006, 118, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Harry Potter and the Sorcerer''s Stone', 2001, 152, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Princess Bride', 1987, 98, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Edward Scissorhands', 1990, 105, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Knives Out', 2019, 130, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Sixth Sense', 1999, 107, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Rear Window', 1954, 112, 'bluray', false, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Memento', 2000, 113, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Pulp Fiction', 1994, 154, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Goodfellas', 1990, 145, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Departed', 2006, 151, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Heat', 1995, 170, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Reservoir Dogs', 1992, 99, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Crime'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Singin'' in the Rain', 1952, 103, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Musical'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Sound of Music', 1965, 172, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Musical'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Chicago', 2002, 113, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Musical'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Moulin Rouge!', 2001, 128, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Musical'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Social Network', 2010, 120, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Biography'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Bohemian Rhapsody', 2018, 134, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Biography'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Schindler''s List', 1993, 195, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Biography'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Imitation Game', 2014, 114, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Biography'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Saving Private Ryan', 1998, 169, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'War'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Full Metal Jacket', 1987, 116, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'War'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('1917', 2019, 119, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'War'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Apocalypse Now', 1979, 147, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'War'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Good, the Bad and the Ugly', 1966, 178, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Western'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Unforgiven', 1992, 130, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Western'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('True Grit', 2010, 110, 'dvd', false, (SELECT id FROM genre WHERE libelle = 'Western'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Home Alone', 1990, 103, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Family'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Paddington 2', 2017, 104, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Family'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Charlie and the Chocolate Factory', 2005, 115, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Family'));

INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Rocky', 1976, 120, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Sport'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Rush', 2013, 123, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Sport'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Moneyball', 2011, 133, 'numerique', false, (SELECT id FROM genre WHERE libelle = 'Sport'));