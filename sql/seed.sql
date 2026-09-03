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
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Alien', 1979, 117, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Aliens', 1986, 137, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('2001: A Space Odyssey', 1968, 149, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('E.T. the Extra-Terrestrial', 1982, 115, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Terminator', 1984, 107, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Terminator 2: Judgment Day', 1991, 137, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Minority Report', 2002, 145, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('District 9', 2009, 112, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Ex Machina', 2014, 108, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Her', 2013, 126, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Martian', 2015, 144, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Gravity', 2013, 91, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Edge of Tomorrow', 2014, 113, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Jurassic Park', 1993, 127, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Back to the Future', 1985, 116, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Children of Men', 2006, 109, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Snowpiercer', 2013, 126, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Akira', 1988, 124, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Ghost in the Shell', 1995, 83, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Total Recall', 1990, 113, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('RoboCop', 1987, 102, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Fifth Element', 1997, 126, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Twelve Monkeys', 1995, 129, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Star Wars: Episode IV - A New Hope', 1977, 121, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Star Wars: Episode V - The Empire Strikes Back', 1980, 124, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Science Fiction'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Avengers', 2012, 143, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Gladiator', 2000, 155, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Bourne Identity', 2002, 119, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Skyfall', 2012, 143, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Casino Royale', 2006, 144, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Mission: Impossible - Fallout', 2018, 147, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Top Gun: Maverick', 2022, 130, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Raid', 2011, 101, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Kill Bill: Vol. 1', 2003, 111, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Lethal Weapon', 1987, 110, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Speed', 1994, 116, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Fugitive', 1993, 130, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Taken', 2008, 90, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Braveheart', 1995, 178, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Matrix Reloaded', 2003, 138, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Point Break', 1991, 122, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Crouching Tiger, Hidden Dragon', 2000, 120, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Dark Knight Rises', 2012, 164, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Batman Begins', 2005, 140, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Iron Man', 2008, 126, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Black Panther', 2018, 134, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Spider-Man: Into the Spider-Verse', 2018, 117, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Action'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Airplane!', 1980, 88, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Big Lebowski', 1998, 117, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Monty Python and the Holy Grail', 1975, 91, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Superbad', 2007, 113, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Bridesmaids', 2011, 125, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Hangover', 2009, 100, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Ferris Bueller''s Day Off', 1986, 103, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Ghostbusters', 1984, 105, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Groundhog Day', 1993, 101, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Annie Hall', 1977, 93, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Duck Soup', 1933, 69, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Pink Panther', 1963, 115, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Dr. Strangelove', 1964, 95, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Life of Brian', 1979, 94, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Truman Show', 1998, 103, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Shaun of the Dead', 2004, 99, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Hot Fuzz', 2007, 121, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Intouchables', 2011, 112, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Amélie', 2001, 122, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Artist', 2011, 100, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Comedy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Silence of the Lambs', 1991, 118, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('No Country for Old Men', 2007, 122, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Zodiac', 2007, 157, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Prisoners', 2013, 153, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Nightcrawler', 2014, 117, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Shutter Island', 2010, 138, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Sixth Sense', 1999, 107, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Parasite', 2019, 132, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Oldboy', 2003, 120, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Vertigo', 1958, 128, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Rear Window', 1954, 112, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Psycho', 1960, 109, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('North by Northwest', 1959, 136, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Usual Suspects', 1995, 106, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Thriller'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Heat', 1995, 170, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Departed', 2006, 151, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('City of God', 2002, 130, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Godfather Part II', 1974, 202, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Scarface', 1983, 170, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Casino', 1995, 178, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('L.A. Confidential', 1997, 138, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The French Connection', 1971, 104, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Training Day', 2001, 122, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Fargo', 1996, 98, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Crime'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('12 Angry Men', 1957, 96, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('One Flew Over the Cuckoo''s Nest', 1975, 133, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('A Beautiful Mind', 2001, 135, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Green Mile', 1999, 189, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Whiplash', 2014, 106, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Pursuit of Happyness', 2006, 117, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Good Will Hunting', 1997, 126, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Dead Poets Society', 1989, 128, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Rain Man', 1988, 133, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Pianist', 2002, 150, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('There Will Be Blood', 2007, 158, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('No Country for Old Men', 2007, 122, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Boyhood', 2014, 165, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Moonlight', 2016, 111, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Manchester by the Sea', 2016, 137, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Nomadland', 2020, 107, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Everything Everywhere All at Once', 2022, 139, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Oppenheimer', 2023, 180, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Revenant', 2015, 156, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Birdman', 2014, 119, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Wolf of Wall Street', 2013, 180, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('A Clockwork Orange', 1971, 136, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Taxi Driver', 1976, 114, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Raging Bull', 1980, 129, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Drama'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Exorcist', 1973, 122, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Halloween', 1978, 91, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('A Nightmare on Elm Street', 1984, 91, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Thing', 1982, 109, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Alien', 1979, 117, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Conjuring', 2013, 112, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('It', 2017, 135, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Hereditary', 2018, 127, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Us', 2019, 116, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Babadook', 2014, 94, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('28 Days Later', 2002, 113, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Dawn of the Dead', 1978, 127, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Ring', 2002, 115, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Rosemary''s Baby', 1968, 137, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Jaws', 1975, 124, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Horror'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Casablanca', 1942, 102, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Before Sunrise', 1995, 101, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Eternal Sunshine of the Spotless Mind', 2004, 108, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Notebook', 2004, 123, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Pride and Prejudice', 2005, 129, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Brokeback Mountain', 2005, 134, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Call Me by Your Name', 2017, 132, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Amélie', 2001, 122, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Notting Hill', 1999, 124, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('When Harry Met Sally...', 1989, 96, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Pretty Woman', 1990, 119, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Princess Diaries', 2001, 111, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Romance'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Finding Nemo', 2003, 100, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Up', 2009, 96, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Inside Out', 2015, 95, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('WALL-E', 2008, 98, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Monsters, Inc.', 2001, 92, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Ratatouille', 2007, 111, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Incredibles', 2004, 115, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Shrek', 2001, 90, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('How to Train Your Dragon', 2010, 98, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Lion King', 1994, 88, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Beauty and the Beast', 1991, 84, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Princess Mononoke', 1997, 134, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('My Neighbor Totoro', 1988, 86, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Nausicaä of the Valley of the Wind', 1984, 117, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Your Name', 2016, 106, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Klaus', 2019, 96, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Iron Giant', 1999, 86, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Persepolis', 2007, 96, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Animation'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Adventures of Tintin', 2011, 107, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Jurassic World', 2015, 124, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Goonies', 1985, 114, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Romancing the Stone', 1984, 106, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Cast Away', 2000, 143, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Into the Wild', 2007, 148, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Revenant', 2015, 156, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Pirates of the Caribbean: The Curse of the Black Pearl', 2003, 143, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('King Kong', 2005, 187, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Avatar', 2009, 162, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Hunger Games', 2012, 142, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Mad Max', 1979, 88, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Adventure'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Lord of the Rings: The Two Towers', 2002, 179, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Lord of the Rings: The Return of the King', 2003, 201, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Harry Potter and the Philosopher''s Stone', 2001, 152, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Harry Potter and the Prisoner of Azkaban', 2004, 142, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Chronicles of Narnia: The Lion, the Witch and the Wardrobe', 2005, 143, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Pan''s Labyrinth', 2006, 118, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Shape of Water', 2017, 123, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Willow', 1988, 126, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Labyrinth', 1986, 101, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Edward Scissorhands', 1990, 105, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Big Fish', 2003, 125, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Fantasy'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Chinatown', 1974, 131, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Mulholland Drive', 2001, 147, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Prestige', 2006, 130, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Identity', 2003, 90, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Game', 1997, 129, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Sherlock Holmes', 2009, 128, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('In the Heat of the Night', 1967, 110, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Girl with the Dragon Tattoo', 2011, 158, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Gattaca', 1997, 106, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Big Sleep', 1946, 114, 'numerique', true, (SELECT id FROM genre WHERE libelle = 'Mystery'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Bohemian Rhapsody', 2018, 134, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Biography'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The King''s Speech', 2010, 118, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Biography'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('12 Years a Slave', 2013, 134, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Biography'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Imitation Game', 2014, 114, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Biography'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('Catch Me If You Can', 2002, 141, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Biography'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('A Beautiful Mind', 2001, 135, 'dvd', true, (SELECT id FROM genre WHERE libelle = 'Biography'));
INSERT INTO film (titre, annee, duree, support, disponible, genre_id)
VALUES ('The Theory of Everything', 2014, 123, 'bluray', true, (SELECT id FROM genre WHERE libelle = 'Biography'));
