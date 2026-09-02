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
VALUES ('Die Hard', 1988, 132, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Mad Max: Fury Road', 2015, 120, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('John Wick', 2014, 101, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Some Like It Hot', 1959, 121, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Groundhog Day', 1993, 101, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Forrest Gump', 1994, 142, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Shawshank Redemption', 1994, 142, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Fight Club', 1999, 139, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Godfather', 1972, 175, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Shining', 1980, 146, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Get Out', 2017, 104, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Titanic', 1997, 195, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('La La Land', 2016, 128, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Se7en', 1995, 127, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Gone Girl', 2014, 149, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Spirited Away', 2001, 125, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Toy Story', 1995, 81, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Coco', 2017, 105, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Indiana Jones and the Raiders of the Lost Ark', 1981, 115, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Life of Pi', 2012, 127, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Lord of the Rings: The Fellowship of the Ring', 2001, 178, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Princess Bride', 1987, 98, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Knives Out', 2019, 130, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Memento', 2000, 113, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Pulp Fiction', 1994, 154, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Goodfellas', 1990, 145, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Social Network', 2010, 120, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Biography'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Schindler''s List', 1993, 195, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Biography'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Saving Private Ryan', 1998, 169, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'War'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('1917', 2019, 119, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'War'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Good, the Bad and the Ugly', 1966, 178, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Western'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Home Alone', 1990, 103, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Family'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Rocky', 1976, 120, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Sport'));
