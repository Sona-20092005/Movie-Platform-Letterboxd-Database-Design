use letterboxd;

-- Find the most popular genre (most movies with)

SELECT
    genre_name, COUNT(mg.movie_id) AS number_of_movies
FROM movie_genre mg
GROUP BY mg.genre_name
ORDER BY number_of_movies DESC
limit 1;

-- sort language by the number of movies it is primary for the movies

SELECT
    primary_language, COUNT(movie_id) AS number_of_movies
FROM movie m
GROUP BY m.primary_language
ORDER BY number_of_movies DESC;

-- Find movies that have more than one languages

SELECT
    movie.movie_id, movie.title, COUNT(*) AS number_of_languages
FROM (movie_language ml join language l on ml.language = l.language) join movie on ml.movie_id = movie.movie_id
GROUP BY movie_id
HAVING number_of_languages > 1;

-- How many movies did each user review/log

SELECT username, COUNT(distinct movie.movie_id) as number_of_movies
FROM (user left join review using(username)) left join movie on review.movie_id = movie.movie_id
group by username
order by number_of_movies DESC;

-- How many friends (follow each other) does each user have


SELECT
    u.username,
    IFNULL(f.number_of_friends, 0)
FROM user u
        LEFT JOIN (
    SELECT userA, COUNT(*) AS number_of_friends
    FROM (
            (SELECT user_id AS userA, follower_id AS userB
            FROM following)
            INTERSECT
            (SELECT follower_id AS userA, user_id AS userB
            FROM following)
        ) AS mutuals
    GROUP BY userA
) AS f ON u.username = f.userA
ORDER BY f.number_of_friends DESC, u.username;

-- Find standalone movies (not in series)

select m.movie_id, m.title
from movie m
where m.movie_id not in (select distinct ms.movie_id from movie_series ms);

-- Find languages that don’t have any movies released

select language
from language l
where not exists (select 1 from movie_language ml where l.language = ml.language);


-- Find the number of users who haven’t reviewed any movies

select count(*)
from user u
where not exists (select 1 from review r where r.username = u.username);

-- Find Directors that have at least one movie in the top 250 movies, in descending order

SELECT
    c.crew_id,
    concat(a.first_name,' ',a.last_name),
    COUNT(mc.movie_id) AS movies_count
FROM crew c
    JOIN artist a ON c.crew_id = a.artist_id
    JOIN movie_crew mc ON c.crew_id = mc.crew_id
    JOIN top250_movies t ON mc.movie_id = t.movie_id
WHERE mc.role = 'Director'
GROUP BY c.crew_id
ORDER BY movies_count DESC;




#1 Find the movie with the highest average rating

SELECT 
    movie.*, AVG(rating) AS average_rating
FROM
    review
        NATURAL JOIN
    movie
GROUP BY movie_id
ORDER BY average_rating DESC
LIMIT 1;


#2 Find the number of movies in the database

select count(*) as number_of_movies
from movie;


#3 Find users (top 10) with the highest total movie interaction(like, rate, watchlist)

SELECT 
    u.*,
    COALESCE(like_count, 0) + COALESCE(rate_count, 0) + COALESCE(watchlist_count, 0) AS total_interactions
FROM
    user u
        LEFT JOIN
    (SELECT 
        user_id, COUNT(*) AS like_count
    FROM
        user_likes_movie
    GROUP BY user_id) likes ON u.username = likes.user_id
        LEFT JOIN
    (SELECT 
        user_id, COUNT(*) AS rate_count
    FROM
        user_rates_movie
    GROUP BY user_id) rates ON u.username = rates.user_id
        LEFT JOIN
    (SELECT 
        user_id, COUNT(*) AS watchlist_count
    FROM
        user_watchlists_movie
    GROUP BY user_id) watchlists ON u.username = watchlists.user_id
ORDER BY total_interactions DESC
LIMIT 10;
    
#Find movies that don’t have a review ()

SELECT 
    m.*
FROM
    movie m
        LEFT JOIN
    review r ON m.movie_id = r.movie_id
WHERE
    review_id IS NULL;

#Find the average number of views of movies in the database

SELECT 
    AVG(views) AS average_views_of_all_movies
FROM
    (SELECT 
        m.*, COUNT(uwm.user_id) AS views
    FROM
        movie m
    LEFT JOIN user_watches_movie uwm ON m.movie_id = uwm.movie_id
    GROUP BY m.movie_id) views_table;

#Find countries and the number of movies produced there

#Option 1 (includes 0s)
SELECT 
    c.country,
    (SELECT 
            COUNT(*)
        FROM
            movie_country mc
        WHERE
            mc.country = c.country)
FROM
    country c;

#Option 2 (doesn't include 0s)
SELECT 
    c.country, COUNT(*)
FROM
    country c
        NATURAL JOIN
    movie_country mc
GROUP BY c.country;

#Set Comparison
#Find the first released movie

SELECT 
    *
FROM
    movie
WHERE
    (release_year) <= ALL (SELECT 
            release_year
        FROM
            movie);
     
     
# Find the highest rated movie by each genre
SELECT 
    g.genre_name,
    m.movie_id,
    m.title,
    AVG(urm.rating) AS avg_rating
FROM movie_genre g
JOIN movie m ON m.movie_id = g.movie_id
JOIN user_rates_movie urm ON urm.movie_id = m.movie_id
GROUP BY g.genre_name, m.movie_id
HAVING AVG(urm.rating) = (
    SELECT MAX(avg_rating)
    FROM (
        SELECT AVG(urm2.rating) AS avg_rating
        FROM movie_genre g2
        JOIN user_rates_movie urm2 ON urm2.movie_id = g2.movie_id
        WHERE g2.genre_name = g.genre_name
        GROUP BY g2.movie_id
    ) AS sub
);

# Find mutual friends
SELECT 
    f1.user_id AS user,
    f1.follower_id AS follows
FROM following f1
WHERE EXISTS (
    SELECT 1
    FROM following f2
    WHERE f2.user_id = f1.follower_id
      AND f2.follower_id = f1.user_id
);


-- Top 10 most liked reviews

select u.username, concat(u.given_name, ' ', u.family_name), r.review_id, r.rating, r.isLiking, r.reviewComment, count(ulr.user_id) as like_count
from (review r left join user_likes_review ulr using(review_id)) join user u on r.username = u.username
group by r.review_id
order by like_count desc
limit 10;

