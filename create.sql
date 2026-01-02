CREATE DATABASE  IF NOT EXISTS `Letterboxd` /*!40100 DEFAULT CHARACTER SET utf8 */;
USE `Letterboxd`;

-- -----------------------------------------------------

CREATE TABLE language(
    language varchar(50) primary key);

CREATE TABLE movie(
    movie_id int AUTO_INCREMENT PRIMARY KEY,
    title varchar(50) not null,
    release_month int not null,
    release_year int not null,
    runtime int,
    slogan text,
    description text,
    primary_language varchar(50),
    foreign key (primary_language) references language(language));


CREATE TABLE list(
    list_id int AUTO_INCREMENT PRIMARY KEY,
    name varchar(50) not null,
    bio text,
    status enum('public', 'private'),
    owner_username varchar(50) not null );


CREATE TABLE country(
    country varchar(50) primary key);

CREATE TABLE genre(
    genre_name varchar(50) primary key);

CREATE TABLE studio(
    studio_id int AUTO_INCREMENT primary key,
    name varchar(50) not null);


CREATE TABLE artist(
    artist_id int AUTO_INCREMENT PRIMARY KEY,
    first_name varchar(50),
    last_name varchar(50),
    bio text);

CREATE TABLE actor(
    actor_id int PRIMARY KEY,
    foreign key (actor_id) references artist(artist_id));

CREATE TABLE crew(
    crew_id int PRIMARY KEY,
    foreign key (crew_id) references artist(artist_id));

CREATE TABLE user(
    username varchar(20) PRIMARY KEY,
    given_name varchar(20),
    family_name varchar(20),
    email varchar(50) NOT NULL UNIQUE,
    location varchar(50),
    website varchar(100),
    bio text,
    favorite_movie1_id int,
    favorite_movie2_id int,
    favorite_movie3_id int,
    favorite_movie4_id int,
    foreign key (favorite_movie1_id) references movie(movie_id),
    foreign key (favorite_movie2_id) references movie(movie_id),
    foreign key (favorite_movie3_id) references movie(movie_id),
    foreign key (favorite_movie4_id) references movie(movie_id)
);

CREATE TABLE tag (
    username varchar(50),
    tag varchar(50),
    primary key ( username, tag),
    foreign key (username) references user(username));

CREATE TABLE series(
    series_id int AUTO_INCREMENT PRIMARY KEY,
    name varchar(50) NOT NULL,
    description text
);

CREATE TABLE review(
    review_id int AUTO_INCREMENT PRIMARY KEY,
    date date NOT NULL,
    time time NOT NULL,
    rating numeric(2,1),
    isLiking boolean,
    reviewComment text,
    isRewatching boolean,
    containsSpoiler boolean,
    username varchar(20) NOT NULL,
    movie_id int NOT NULL,
    foreign key (username) references user(username),
    foreign key (movie_id) references movie(movie_id)
);

CREATE TABLE email(
    email varchar(50) PRIMARY KEY,
    artist_id int NOT NULL,
    foreign key (artist_id) references artist(artist_id)
);

CREATE TABLE movie_series(
    movie_id int,
    series_id int,
    rank_number int,
    primary key (movie_id, series_id),
    foreign key (movie_id) references movie(movie_id),
    foreign key (series_id) references series(series_id));

CREATE TABLE movie_language(
    movie_id int,
    language varchar(50),
    primary key (movie_id, language),
    foreign key (movie_id) references movie(movie_id),
    foreign key (language) references language(language));

CREATE TABLE movie_studio(
    movie_id int,
    studio_id int,
    primary key(movie_id, studio_id),
    foreign key(movie_id) references movie(movie_id),
    foreign key(studio_id) references studio(studio_id));

CREATE TABLE movie_genre(
    movie_id int,
    genre_name varchar(50),
    primary key(movie_id, genre_name),
    foreign key(movie_id) references movie(movie_id),
    foreign key (genre_name) references genre(genre_name));

CREATE TABLE movie_country(
    movie_id int,
    country varchar(50),
    primary key (movie_id, country),
    foreign key (movie_id) references movie(movie_id),
    foreign key (country) references country(country));

CREATE TABLE movie_list(
    movie_id int,
    list_id int,
    rank_number int,
    primary key(movie_id, list_id),
    foreign key (movie_id) references movie(movie_id),
    foreign key (list_id) references list(list_id));

CREATE TABLE movie_crew(
    crew_id int,
    movie_id int,
    role varchar(50),
    primary key(crew_id, movie_id, role),
    foreign key (crew_id) references crew(crew_id),
    foreign key (movie_id) references movie(movie_id));

CREATE TABLE movie_actor(
    movie_id int,
    actor_id int,
    role_name varchar(50),
    primary key(movie_id, actor_id, role_name),
    foreign key (movie_id) references movie(movie_id),
    foreign key (actor_id) references actor(actor_id));


CREATE TABLE following(
    follower_id varchar(50),
    user_id varchar(50),
    primary key (user_id, follower_id),
    foreign key (follower_id) references user (username),
    foreign key (user_id) references user (username)
);

CREATE TABLE user_likes_movie(
    user_id varchar(50),
    movie_id int,
    primary key (user_id, movie_id),
    foreign key (user_id) references user(username),
    foreign key (movie_id) references movie(movie_id)
);


CREATE TABLE user_watchlists_movie(
    user_id varchar(50),
    movie_id int,
    primary key (user_id, movie_id),
    foreign key (user_id) references user(username),
    foreign key (movie_id) references movie(movie_id)
);

CREATE TABLE user_rates_movie(
    user_id varchar(50),
    movie_id int,
    rating numeric(2,1),
    primary key (user_id, movie_id),
    foreign key (user_id) references user(username),
    foreign key (movie_id) references movie(movie_id)
);


CREATE TABLE user_watches_movie(
    user_id varchar(50),
    movie_id int,
    primary key (user_id, movie_id),
    foreign key (user_id) references user(username),
    foreign key (movie_id) references movie(movie_id)
);

CREATE TABLE user_comments_list(
    user_id varchar(50),
    list_id int,
    date date,
    time time,
    comment text,
    primary key (user_id, list_id, date, time),
    foreign key (user_id) references user(username),
    foreign key (list_id) references list(list_id)
);

CREATE TABLE user_likes_list(
    user_id varchar(50),
    list_id int,
    primary key (user_id, list_id),
    foreign key (user_id) references user(username),
    foreign key (list_id) references list(list_id)
);

CREATE TABLE user_likes_review(
    user_id varchar(50),
    review_id int,
    primary key (user_id, review_id),
    foreign key (user_id) references user(username),
    foreign key (review_id) references review(review_id)
);

CREATE TABLE tag_list(
    username varchar(50),
    tag varchar(50),
    list_id int,
    primary key (username, tag, list_id),
    foreign key (username, tag) references tag(username, tag),
    foreign key (list_id) references list(list_id)
);

CREATE TABLE tag_review(
    username varchar(50),
    tag varchar(50),
    review_id int,
    primary key (username, tag, review_id),
    foreign key (username, tag) references tag(username, tag),
    foreign key (review_id) references review(review_id)
);


