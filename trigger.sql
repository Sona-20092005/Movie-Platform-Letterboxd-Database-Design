use letterboxd;
drop trigger latest_review_score_insert
drop trigger latest_review_score_update
drop trigger ensure_watched_on_review_insert
drop trigger latest_review_like_consistency_insert
drop trigger latest_review_like_consistency_update
drop trigger trg_check_favorite_movies_insert
drop trigger trg_check_favorite_movies_update
drop trigger trg_movie_list_default_rank_insert
drop trigger trg_movie_list_default_rank_update
drop trigger trg_movie_list_shift_rank_insert
drop trigger trg_movie_list_shift_rank_update
drop trigger trg_movie_actor_default_role_insert
drop trigger trg_movie_actor_default_role_update
drop trigger trg_movie_crew_default_role_insert
drop trigger trg_movie_crew_default_role_update

DELIMITER $$

-- keep rating and latest review score consistent

-- insert 

CREATE TRIGGER latest_review_score_insert
BEFORE INSERT ON review
FOR EACH ROW
BEGIN
    DECLARE latest_datetime DATETIME;
    DECLARE new_review_datetime DATETIME;

    -- Combine date and time for comparison
    SET new_review_datetime = CONCAT(NEW.date, ' ', NEW.time);

    -- Find the latest existing review timestamp for the same user and movie
    SELECT MAX(CONCAT(date, ' ', time))
    INTO latest_datetime
    FROM review
    WHERE username = NEW.username
      AND movie_id = NEW.movie_id;

    -- If there is no existing review OR the new one is later
    IF latest_datetime IS NULL OR new_review_datetime > latest_datetime THEN
        -- Update user_rates_movie to match the latest review rating
        UPDATE user_rates_movie
        SET rating = NEW.rating
        WHERE user_id = NEW.username
          AND movie_id = NEW.movie_id;
    END IF;
END$$

-- update

CREATE TRIGGER latest_review_score_update
BEFORE UPDATE ON review
FOR EACH ROW
BEGIN
    DECLARE latest_datetime DATETIME;
    DECLARE new_review_datetime DATETIME;

    -- Combine new date and time for comparison
    SET new_review_datetime = CONCAT(NEW.date, ' ', NEW.time);

    -- Find the latest review datetime for this user & movie
    SELECT MAX(CONCAT(date, ' ', time))
    INTO latest_datetime
    FROM review
    WHERE username = NEW.username
      AND movie_id = NEW.movie_id;

    -- If there is no existing review OR this updated one is now the latest
    IF latest_datetime IS NULL OR new_review_datetime >= latest_datetime THEN
        UPDATE user_rates_movie
        SET rating = NEW.rating
        WHERE user_id = NEW.username
          AND movie_id = NEW.movie_id;
    END IF;
END$$

-- add movie to watched after reviewing

CREATE TRIGGER ensure_watched_on_review_insert
BEFORE INSERT ON review
FOR EACH ROW
BEGIN
    DECLARE watched_exists INT DEFAULT 0;

    SELECT COUNT(*)
    INTO watched_exists
    FROM user_watches_movie
    WHERE user_id = NEW.username
      AND movie_id = NEW.movie_id;

    IF watched_exists = 0 THEN
        INSERT INTO user_watches_movie (user_id, movie_id)
        VALUES (NEW.username, NEW.movie_id);
    END IF;
END$$

-- keep latest review and user likes movie consistent

-- insert

CREATE TRIGGER latest_review_like_consistency_insert
BEFORE INSERT ON review
FOR EACH ROW
BEGIN
    DECLARE latest_datetime DATETIME;
    DECLARE new_review_datetime DATETIME;
    DECLARE like_exists INT DEFAULT 0;

    -- Combine date and time for comparison
    SET new_review_datetime = CONCAT(NEW.date, ' ', NEW.time);

    -- Find the latest existing review timestamp for the same user and movie
    SELECT MAX(CONCAT(date, ' ', time))
    INTO latest_datetime
    FROM review
    WHERE username = NEW.username
      AND movie_id = NEW.movie_id;

    -- If there is no existing review OR the new one is the latest
    IF latest_datetime IS NULL OR new_review_datetime > latest_datetime THEN

        -- Check if user already likes this movie
        SELECT COUNT(*) INTO like_exists
        FROM user_likes_movie
        WHERE user_id = NEW.username
          AND movie_id = NEW.movie_id;

        -- Case 1: isLiking = TRUE → ensure exists
        IF NEW.isLiking = TRUE AND like_exists = 0 THEN
            INSERT INTO user_likes_movie (user_id, movie_id)
            VALUES (NEW.username, NEW.movie_id);

        -- Case 2: isLiking = FALSE → ensure removed
        ELSEIF NEW.isLiking = FALSE AND like_exists > 0 THEN
            DELETE FROM user_likes_movie
            WHERE user_id = NEW.username
              AND movie_id = NEW.movie_id;
        END IF;

    END IF;
END$$

-- update


CREATE TRIGGER latest_review_like_consistency_update
BEFORE UPDATE ON review
FOR EACH ROW
BEGIN
    DECLARE latest_datetime DATETIME;
    DECLARE new_review_datetime DATETIME;
    DECLARE like_exists INT DEFAULT 0;

    -- Combine new date and time for comparison
    SET new_review_datetime = CONCAT(NEW.date, ' ', NEW.time);

    -- Find the latest existing review timestamp for the same user and movie
    SELECT MAX(CONCAT(date, ' ', time))
    INTO latest_datetime
    FROM review
    WHERE username = NEW.username
      AND movie_id = NEW.movie_id;

    -- If there is no existing review OR the updated one is now the latest
    IF latest_datetime IS NULL OR new_review_datetime >= latest_datetime THEN

        -- Check if the user already likes this movie
        SELECT COUNT(*) INTO like_exists
        FROM user_likes_movie
        WHERE user_id = NEW.username
          AND movie_id = NEW.movie_id;

        -- Case 1: isLiking = TRUE → ensure (user, movie) exists
        IF NEW.isLiking = TRUE AND like_exists = 0 THEN
            INSERT INTO user_likes_movie (user_id, movie_id)
            VALUES (NEW.username, NEW.movie_id);

        -- Case 2: isLiking = FALSE → ensure (user, movie) removed
        ELSEIF NEW.isLiking = FALSE AND like_exists > 0 THEN
            DELETE FROM user_likes_movie
            WHERE user_id = NEW.username
              AND movie_id = NEW.movie_id;
        END IF;

    END IF;
END$$

-- not allowing user to put the same movies as favorite twice

-- insert

CREATE TRIGGER trg_check_favorite_movies_insert
    BEFORE INSERT ON user
    FOR EACH ROW
BEGIN
    -- Check duplicates among the four favorite movie fields
    IF (NEW.favorite_movie1_id IS NOT NULL AND NEW.favorite_movie1_id = NEW.favorite_movie2_id) OR
       (NEW.favorite_movie1_id IS NOT NULL AND NEW.favorite_movie1_id = NEW.favorite_movie3_id) OR
       (NEW.favorite_movie1_id IS NOT NULL AND NEW.favorite_movie1_id = NEW.favorite_movie4_id) OR
       (NEW.favorite_movie2_id IS NOT NULL AND NEW.favorite_movie2_id = NEW.favorite_movie3_id) OR
       (NEW.favorite_movie2_id IS NOT NULL AND NEW.favorite_movie2_id = NEW.favorite_movie4_id) OR
       (NEW.favorite_movie3_id IS NOT NULL AND NEW.favorite_movie3_id = NEW.favorite_movie4_id)
    THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'A user cannot have duplicate favorite movies.';
    END IF;
END$$

-- update

CREATE TRIGGER trg_check_favorite_movies_update
    BEFORE UPDATE ON user
    FOR EACH ROW
BEGIN
    IF (NEW.favorite_movie1_id IS NOT NULL AND NEW.favorite_movie1_id = NEW.favorite_movie2_id) OR
       (NEW.favorite_movie1_id IS NOT NULL AND NEW.favorite_movie1_id = NEW.favorite_movie3_id) OR
       (NEW.favorite_movie1_id IS NOT NULL AND NEW.favorite_movie1_id = NEW.favorite_movie4_id) OR
       (NEW.favorite_movie2_id IS NOT NULL AND NEW.favorite_movie2_id = NEW.favorite_movie3_id) OR
       (NEW.favorite_movie2_id IS NOT NULL AND NEW.favorite_movie2_id = NEW.favorite_movie4_id) OR
       (NEW.favorite_movie3_id IS NOT NULL AND NEW.favorite_movie3_id = NEW.favorite_movie4_id)
    THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'A user cannot have duplicate favorite movies.';
    END IF;
END$$


-- set default list rank as last unoccupied

-- insert

CREATE TRIGGER trg_movie_list_default_rank_insert
    BEFORE INSERT ON movie_list
    FOR EACH ROW
BEGIN
    DECLARE last_rank INT;

    SELECT MAX(rank_number)
    INTO last_rank
    FROM movie_list
    WHERE list_id = NEW.list_id;

    IF last_rank IS NULL THEN
        SET last_rank = 0;
    END IF;

    IF NEW.rank_number IS NULL THEN
        SET NEW.rank_number = last_rank + 1;
    END IF;
END$$


-- update

CREATE TRIGGER trg_movie_list_default_rank_update
    BEFORE UPDATE ON movie_list
    FOR EACH ROW
BEGIN
    DECLARE last_rank INT;

    IF NEW.rank_number IS NULL THEN

        UPDATE movie_list
        SET rank_number = rank_number - 1
        WHERE list_id = OLD.list_id
          AND rank_number > OLD.rank_number
          AND movie_id <> OLD.movie_id;

        SELECT MAX(rank_number)
        INTO last_rank
        FROM movie_list
        WHERE list_id = OLD.list_id AND movie_id <> OLD.movie_id;

        IF last_rank IS NULL THEN
            SET last_rank = 0;
        END IF;

        -- 3. Assign this movie the new last rank
        SET NEW.rank_number = last_rank + 1;

    END IF;

END$$

-- shift ranks to accommodate new rank insertion

CREATE TRIGGER trg_movie_list_shift_rank_insert
    BEFORE INSERT ON movie_list
    FOR EACH ROW
BEGIN
    IF NEW.rank_number IS NOT NULL THEN

        IF EXISTS (
            SELECT 1
            FROM movie_list
            WHERE list_id = NEW.list_id
              AND rank_number = NEW.rank_number
        ) THEN

            UPDATE movie_list
            SET rank_number = rank_number + 1
            WHERE list_id = NEW.list_id
              AND rank_number >= NEW.rank_number;

        END IF;

    END IF;
END$$


CREATE TRIGGER trg_movie_list_shift_rank_update
    BEFORE UPDATE ON movie_list
    FOR EACH ROW
BEGIN
    IF NEW.rank_number IS NOT NULL AND NEW.rank_number <> OLD.rank_number THEN

        UPDATE movie_list
        SET rank_number = rank_number - 1
        WHERE list_id = OLD.list_id
          AND rank_number > OLD.rank_number
          AND movie_id <> OLD.movie_id;

        UPDATE movie_list
        SET rank_number = rank_number + 1
        WHERE list_id = NEW.list_id
          AND rank_number >= NEW.rank_number
          AND movie_id <> OLD.movie_id;

    END IF;
END$$



-- actor, crew role default value

CREATE TRIGGER trg_movie_actor_default_role_insert
    BEFORE INSERT ON movie_actor
    FOR EACH ROW
BEGIN
    IF NEW.role_name IS NULL OR NEW.role_name = '' THEN
        SET NEW.role_name = 'Unknown';
    END IF;
END$$

CREATE TRIGGER trg_movie_actor_default_role_update
    BEFORE UPDATE ON movie_actor
    FOR EACH ROW
BEGIN
    IF NEW.role_name IS NULL OR NEW.role_name = '' THEN
        SET NEW.role_name = 'Unknown';
    END IF;
END$$

CREATE TRIGGER trg_movie_crew_default_role_insert
    BEFORE INSERT ON movie_crew
    FOR EACH ROW
BEGIN
    IF NEW.role IS NULL OR NEW.role = '' THEN
        SET NEW.role = 'Crew Member';
    END IF;
END$$

CREATE TRIGGER trg_movie_crew_default_role_update
    BEFORE UPDATE ON movie_crew
    FOR EACH ROW
BEGIN
    IF NEW.role IS NULL OR NEW.role = '' THEN
        SET NEW.role = 'Crew Member';
    END IF;
END$$


-- keep primary langauge and movie_language consistent

CREATE TRIGGER ensure_primary_language_in_movie_language
AFTER INSERT ON movie
FOR EACH ROW
BEGIN
    DECLARE exists_count INT DEFAULT 0;

    -- Check if the primary language already exists for this movie
    SELECT COUNT(*) INTO exists_count
    FROM movie_language
    WHERE movie_id = NEW.movie_id
      AND language = NEW.primary_language;

    -- If not, insert it automatically
    IF exists_count = 0 AND NEW.primary_language IS NOT NULL THEN
        INSERT INTO movie_language (movie_id, language)
        VALUES (NEW.movie_id, NEW.primary_language);
    END IF;
END$$

DELIMITER ;
