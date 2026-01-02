use letterboxd;


INSERT INTO language VALUES
                         ('English'), ('French'), ('Spanish'), ('German'), ('Japanese'),
                         ('Korean'), ('Mandarin'), ('Italian'), ('Russian'), ('Hindi');

INSERT INTO country VALUES
                        ('USA'), ('UK'), ('France'), ('Germany'), ('Japan'),
                        ('South Korea'), ('China'), ('Canada'), ('Italy'), ('India');

INSERT INTO genre VALUES
                      ('Drama'), ('Comedy'), ('Action'), ('Thriller'), ('Horror'),
                      ('Sci-Fi'), ('Fantasy'), ('Romance'), ('Documentary'), ('Adventure');

INSERT INTO studio(name) VALUES
                             ('A24'), ('Warner Bros'), ('Paramount'), ('Universal'),
                             ('Disney'), ('20th Century Studios'), ('Sony Pictures'),
                             ('Studio Ghibli'), ('Neon'), ('Lionsgate');

INSERT INTO artist(first_name, last_name, bio) VALUES
                                                   ('Leonardo','DiCaprio','American actor.'),
                                                   ('Scarlett','Johansson','American actress.'),
                                                   ('Brad','Pitt','American actor and producer.'),
                                                   ('Natalie','Portman','Actress and filmmaker.'),
                                                   ('Cillian','Murphy','Irish actor.'),
                                                   ('Florence','Pugh','English actress.'),
                                                   ('Timothée','Chalamet','American-French actor.'),
                                                   ('Robert','Downey Jr.','American actor.'),
                                                   ('Margot','Robbie','Australian actress.'),
                                                   ('Emma','Stone','American actress.'),
                                                   ('Christopher','Nolan','Director.'),
                                                   ('Denis','Villeneuve','Canadian filmmaker.'),
                                                   ('Greta','Gerwig','American director.'),
                                                   ('Quentin','Tarantino','American filmmaker.'),
                                                   ('Hayao','Miyazaki','Japanese animator.'),
                                                   ('Bong','Joon-ho','South Korean director.'),
                                                   ('Jordan','Peele','Director and comedian.'),
                                                   ('Steven','Spielberg','American filmmaker.'),
                                                   ('Martin','Scorsese','American director.'),
                                                   ('Sofia','Coppola','American filmmaker.');

INSERT INTO actor(actor_id) VALUES
                                (1),(2),(3),(4),(5),(6),(7),(8),(9),(10);

INSERT INTO crew(crew_id) VALUES
                              (11),(12),(13),(14),(15),(16),(17),(18),(19),(20);

INSERT INTO movie
(title, release_month, release_year, runtime, slogan, description, primary_language)
VALUES
    ('Oppenheimer',7,2030,180,'The world forever changes.','Biographical drama about J. Robert Oppenheimer.','English'),
    ('Barbie',7,2027,114,'She’s everything.','A surreal comedy adventure.','English'),
    ('Dune',10,2021,155,'Beyond fear, destiny awaits.','Sci-fi epic on Arrakis.','English'),
    ('Dune: Part Two',3,2024,166,'Power. Destiny. Betrayal.','Continuation of the Arrakis saga.','English'),
    ('La La Land',12,2016,128,'Here’s to the fools who dream.','Romantic musical drama.','English'),
    ('Parasite',5,2019,132,'Misplaced wealth.','Dark social satire.','Korean'),
    ('Spirited Away',7,2001,125,'Lose yourself in a world of spirits.','Ghibli animated fantasy.','Japanese'),
    ('The Dark Knight',7,2008,152,'Why so serious?','Batman faces the Joker.','English'),
    ('Interstellar',11,2014,169,'Mankind was born on Earth.','Space odyssey by Nolan.','English'),
    ('Pulp Fiction',10,1994,154,'Just because you are a character...','Crime anthology.','English'),
    ('The Social Network',10,2010,121,'500 million friends.','Story of Facebook.','English'),
    ('Her',2,2013,126,'A love story.','Man falls in love with an AI OS.','English'),
    ('The Grand Budapest Hotel',3,2014,99,'A picturesque tale.','Comedy-drama by Wes Anderson.','English'),
    ('Get Out',2,2017,104,'Just because you’re invited...','Horror-satire.','English'),
    ('No Country for Old Men',11,2007,122,'You can’t stop what’s coming.','Neo-western thriller.','English'),
    ('Call Me by Your Name',1,2017,132,'Somewhere in Northern Italy.','Coming-of-age romance.','Italian'),
    ('Oldboy',11,2003,120,'15 years of imprisonment.','Korean revenge thriller.','Korean'),
    ('Whiplash',10,2014,106,'No two words.','Jazz drama.','English'),
    ('The Wolf of Wall Street',12,2013,180,'More is never enough.','Biography of Jordan Belfort.','English'),
    ('Inception',7,2010,148,'Your mind is the scene of crime.','Dream-heist sci-fi.','English');

INSERT INTO user(username,given_name,family_name,email,location,website,bio)
VALUES
    ('sona','Sona','Grigoryan','sona@mail.com','Armenia',NULL,'Film lover'),
    ('edgar','Edgar','Kirakosyan','edgar@mail.com','Armenia',NULL,'Sci-fi geek'),
    ('maria','Maria','Lopez','maria@mail.com','Spain',NULL,'Loves romance films'),
    ('sam','Sam','Walker','sam@mail.com','UK',NULL,'Indie film addict'),
    ('hiro','Hiro','Tanaka','hiro@mail.com','Japan',NULL,'Animation fan'),
    ('lee','Lee','Park','lee@mail.com','South Korea',NULL,'Thriller enthusiast'),
    ('emma','Emma','Stone','emma_s@mail.com','USA',NULL,'Comedy fan'),
    ('luca','Luca','Bianchi','luca@mail.com','Italy',NULL,'European cinema lover'),
    ('olga','Olga','Kuznetsova','olga@mail.com','Russia',NULL,'Documentary watcher'),
    ('dan','Dan','Martin','dan@mail.com','Canada',NULL,'Everything A24');

INSERT INTO tag VALUES
                    ('sona','favorite'),
                    ('edgar','rewatch'),
                    ('sam','top10'),
                    ('hiro','animated'),
                    ('lee','thriller'),
                    ('dan','a24');

INSERT INTO series(name,description) VALUES
                                         ('Dune Saga','Film adaptation of Dune novels'),
                                         ('The Dark Knight Trilogy','Nolan’s Batman trilogy'),
                                         ('Ghibli World','Studio Ghibli films');

INSERT INTO movie_series VALUES
                             (3,1,1),
                             (4,1,2),
                             (8,2,2),
                             (7,3,1);

INSERT INTO movie_language VALUES
                               (6,'English');
						
INSERT INTO movie_genre VALUES
                            (1,'Drama'),
                            (1,'Thriller'),
                            (2,'Comedy'),
                            (3,'Sci-Fi'),
                            (4,'Sci-Fi'),
                            (6,'Thriller'),
                            (7,'Fantasy'),
                            (8,'Action'),
                            (9,'Sci-Fi'),
                            (14,'Horror'),
                            (16,'Romance'),
                            (19,'Comedy'),
                            (20,'Sci-Fi');

INSERT INTO movie_country VALUES
                              (1,'USA'),(2,'USA'),(3,'USA'),(4,'USA'),
                              (6,'South Korea'),(7,'Japan'),(16,'Italy'),(17,'South Korea');

INSERT INTO movie_studio VALUES
                             (1,1),(2,1),(3,7),(4,7),
                             (7,8),(9,1),(20,2);

INSERT INTO movie_actor VALUES
                            (1,5,'Oppenheimer'),
                            (1,8,'Lewis Strauss'),
                            (2,9,'Barbie'),
                            (3,7,'Paul Atreides'),
                            (4,7,'Paul Atreides'),
                            (7,4,'Chihiro (voice)'),
                            (20,1,null),
                            (20,3,'Arthur');

INSERT INTO movie_crew VALUES
                           (11,1,'Director'),
                           (13,2,'Director'),
                           (12,3,'Director'),
                           (12,4,'Director'),
                           (15,7,'Director'),
                           (11,20,'');

INSERT INTO list(name,bio,status,owner_username) VALUES
                                                ('My all-time favorites','Here are my all-time favorites','public','sona'),
                                                ('Best of sci-fi',null,'public','edgar'),
                                                ('Comfort movies',null,'private','maria');

INSERT INTO movie_list VALUES
                           (1,1,1),(7,1,2),(20,1,3),
                           (3,2,1),(9,2,2),(4,2,3),
                           (5,3,1),(12,3,2);

INSERT INTO user_watches_movie VALUES
                                 ('sona',1),
                                 ('sona',2),
                                 ('sona',5),
                                 ('edgar',3),
                                 ('edgar',4),
                                 ('sam',9),
                                 ('hiro',7),
                                 ('lee',17);

INSERT INTO user_likes_movie VALUES
                                 ('sona',1),
                                 ('edgar',3),
                                 ('sam',20),
                                 ('hiro',7),
                                 ('lee',17);

INSERT INTO user_watchlists_movie VALUES
                                      ('sona',4),
                                      ('edgar',7),
                                      ('emma',6),
                                      ('hiro',1);

INSERT INTO user_rates_movie VALUES
                                 ('sona',1,4),
                                 ('edgar',3,2.5),
                                 ('sam',9,4),
                                 ('hiro',1,4.5),
                                 ('lee',17,3.5);
                                 
INSERT INTO review(date, time, rating, isLiking, reviewComment, isRewatching, containsSpoiler, username, movie_id)
VALUES
    ('2024-01-12','20:15:00',5,true,'Masterpiece.',false,false,'sona',1),
    ('2024-03-01','20:15:00',5,false,'Masterpiece.',true,false,'sona',1),
    ('2024-02-10','14:20:00',4,true,'Loved the visuals.',true,false,'edgar',1),
    ('2024-02-10','14:20:00',4,true,'Loved the visuals.',true,false,'edgar',3),
    ('2024-03-01','19:00:00',3.5,false,'Complex but beautiful.',false,false,'sam',9);
                                 
INSERT INTO user_likes_review VALUES
                                 ('sona', 1),
                                 ('edgar',1),
                                 ('sam',2);

INSERT INTO tag_list VALUES
    ('sona','favorite',1);

INSERT INTO tag_review VALUES
    ('sam','top10',3);

INSERT INTO following VALUES
                          ('sona','edgar'),
                          ('edgar','sona'),
                          ('edgar','sam'),
                          ('sam','sona'),
                          ('maria','sona'),
                          ('hiro','lee');

INSERT INTO email VALUES
                      ('leo@mail.com',1),
                      ('scj@mail.com',2),
                      ('pitt@mail.com',3),
                      ('nolan@mail.com',11),
                      ('villeneuve@mail.com',12);