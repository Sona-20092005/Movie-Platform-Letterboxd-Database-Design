use letterboxd;
drop view if exists top10_users_most_watched;
drop view if exists top250_movies;
drop view if exists upcoming_movies;
drop view if exists most_anticipated_movies;
drop view if exists movie_with_most_fans;
drop view if exists most_wached_movie;


-- User leaderboard (most watched movie)

CREATE VIEW top10_users_most_watched AS
SELECT
    u.username,
    COUNT(uw.movie_id) AS movies_watched
FROM user u
         LEFT JOIN user_watches_movie uw ON u.username = uw.user_id
GROUP BY u.username
ORDER BY movies_watched DESC
LIMIT 10;

-- Top 250 movies with highest average rating

CREATE VIEW top250_movies AS
SELECT
    movie_id, title, movie_average_rating(movie_id)
FROM movie m
where movie_average_rating(movie_id) IS NOT NULL
ORDER BY movie_average_rating(movie_id) DESC
LIMIT 250;

-- upcoming movies

CREATE VIEW upcoming_movies AS
SELECT
    m.movie_id,
    m.title,
    m.release_year
FROM movie m
WHERE m.release_year > YEAR(CURDATE()) or (m.release_year = YEAR(CURDATE()) and m.release_month >= MONTH(CURDATE()))
ORDER BY m.release_year, m.release_month;

-- most anticipated movies

CREATE VIEW most_anticipated_movies AS
SELECT
    m.movie_id,
    m.title,
    m.release_year,
    COUNT(uw.user_id) as number_of_people_antiticpate
FROM upcoming_movies m LEFT JOIN user_watchlists_movie uw ON m.movie_id = uw.movie_id
GROUP BY movie_id
ORDER BY number_of_people_antiticpate DESC;



#Movie with the most fans

CREATE VIEW movie_with_most_fans AS
    SELECT 
        m.movie_id, m.title, COUNT(ulm.user_id) AS fan_count
    FROM
        movie m
            LEFT JOIN
        user_likes_movie ulm ON m.movie_id = ulm.movie_id
    GROUP BY m.movie_id , m.title
    HAVING fan_count = (SELECT 
            MAX(fan_table.fan_count)
        FROM
            (SELECT 
                COUNT(user_id) AS fan_count
            FROM
                user_likes_movie
            GROUP BY movie_id) AS fan_table);




#Most watched movies

CREATE VIEW most_wached_movie AS
    SELECT 
        m.movie_id, m.title, COUNT(uwm.user_id) AS views
    FROM
        movie m
            LEFT JOIN
        user_watches_movie uwm ON m.movie_id = uwm.movie_id
    GROUP BY m.movie_id , m.title
    HAVING COUNT(uwm.user_id) = (SELECT 
            MAX(view_counter.views_count)
        FROM
            (SELECT 
                COUNT(user_id) AS views_count
            FROM
                user_watches_movie uwm
            GROUP BY movie_id) AS view_counter);