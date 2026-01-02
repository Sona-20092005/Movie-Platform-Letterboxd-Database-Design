use letterboxd;

create index title on movie(title);
create index release_year on movie(release_year);
create index movie on movie_genre(movie_id);
create index genre on movie_genre(genre_name);
create index crew_movie on movie_crew(crew_id);
create index actor_movie on movie_actor(actor_id);
create index review_us_movie on review(username, movie_id);
