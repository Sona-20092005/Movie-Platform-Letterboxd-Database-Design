use letterboxd;
drop function if exists movie_average_rating;
drop procedure if exists movie_director;
drop procedure if exists movie_actor_list;
drop procedure if exists movie_crew_list;
drop procedure if exists show_list;
drop procedure if exists show_series;
drop procedure if exists movie_series_list;
drop procedure if exists in_lists;
drop procedure if exists search_movie;
drop procedure if exists search_artist;
drop procedure if exists search_user;
drop procedure if exists get_list_id_by_user_tag;
drop function if exists get_movie_diary;



DELIMITER $$


-- average movie rating

create function movie_average_rating (movie_id int)
    returns numeric(2,1)
    READS SQL DATA
    DETERMINISTIC
BEGIN
    declare average_rating numeric(2,1);

    SELECT
        avg(urm.rating)
    INTO average_rating
    FROM user_rates_movie urm
    WHERE urm.movie_id = movie_id;

    return average_rating;
END$$

-- get director(s)
create procedure movie_director(movie_id int)

begin
    select concat(artist.first_name, ' ', artist.last_name) as director_name
    from ((select * from movie_crew mc where movie_id = mc.movie_id) as filtered
        natural join crew) join artist on crew_id = artist.artist_id
    where filtered.role = 'Director';
end$$


-- get actor list
create procedure movie_actor_list (movie_id int)

begin
    select concat(artist.first_name,' ', artist.last_name) as actor_name, filtered.role_name
    from ((select * from movie_actor ma where movie_id = ma.movie_id) as filtered
        natural join actor) join artist on actor_id = artist.artist_id;
end$$



-- get crew list
create procedure movie_crew_list (movie_id int)

begin
    select concat(artist.first_name,' ', artist.last_name) as crew_name, filtered.role
    from ((select * from movie_crew ma where movie_id = ma.movie_id) as filtered
        natural join crew) join artist on crew_id = artist.artist_id;
end$$


-- get all series
create procedure movie_series_list (movie_id int)

begin
    select series.series_id, series.name, filtered.rank_number
    from ((select * from movie_series ms where movie_id = ms.movie_id) as filtered
        natural join series);
end$$

-- find list element titles
create procedure show_list (list_id int)

begin
    select m.movie_id, m.title, filtered.rank_number
    from (select * from movie_list ml where list_id = ml.list_id) as filtered
        natural join movie m;
end$$


-- find series element titles
create procedure show_series (series_id int)

begin
    select m.movie_id, m.title, filtered.rank_number
    from (select * from movie_series ms where series_id = ms.series_id) as filtered
             natural join movie m;
end$$

-- find all list that contain a movie

create procedure in_lists (movie_id int)

begin
    select l.*
    from (select * from movie_list ms where movie_id = ms.movie_id) as filtered
             natural join list l;
end$$


-- search movie
create procedure search_movie (name varchar(50))

begin
    select movie_id, title, release_year
    from movie
    where title like concat('%', name, '%')
    limit 10;
end$$

-- search artist
create procedure search_artist (name varchar(50))

begin
    select artist_id, concat(first_name, ' ', last_name) as artist_name
    from artist
    where concat(first_name, ' ', last_name) like concat('%', name, '%')
    limit 10;
end$$

-- search user
create procedure search_user (name varchar(50))

begin
    select username, concat(given_name, ' ', family_name) as name
    from user
    where concat(given_name, ' ', family_name) like concat('%', name, '%') or username like concat('%', name, '%')
    limit 10;
end$$


-- Get lists tagged by user 

CREATE procedure get_list_id_by_user_tag(p_username VARCHAR(50), p_tag VARCHAR(50))
BEGIN
    SELECT 
		tl.list_id, l.name
    FROM tag_list tl join list l on tl.list_id = l.list_id
    WHERE username = p_username
      AND tag = p_tag;

END$$

CREATE procedure get_movie_diary(p_user_id VARCHAR(20))
BEGIN
    SELECT m.movie_id, m.title, m.release_year, r.rating, r.isLiking, r.date
    FROM review r
    JOIN movie m ON r.movie_id = m.movie_id
    WHERE r.username = p_user_id;
END$$

call get_movie_diary('sona')$$

DELIMITER ;


