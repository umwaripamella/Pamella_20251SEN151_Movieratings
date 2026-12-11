
-- PHASE IV: CREATE DATABASE TABLES
-- Movie Ratings and Genre Analysis System

SET ECHO ON;

-- 1. MOVIES TABLE
CREATE TABLE MOVIES (
    movie_id NUMBER(10),
    title VARCHAR2(200) NOT NULL,
    release_date DATE,
    imdb_url VARCHAR2(300),
    CONSTRAINT pk_movies PRIMARY KEY (movie_id)
        USING INDEX TABLESPACE MOVIE_IDX
) TABLESPACE MOVIE_DATA;


-- 2. GENRES TABLE
CREATE TABLE GENRES (
    genre_id NUMBER(3),
    genre_name VARCHAR2(50) NOT NULL,
    CONSTRAINT pk_genres PRIMARY KEY (genre_id)
        USING INDEX TABLESPACE MOVIE_IDX,
    CONSTRAINT uq_genres_name UNIQUE (genre_name)
        USING INDEX TABLESPACE MOVIE_IDX
) TABLESPACE MOVIE_DATA;


-- 3. USER_ACCOUNT TABLE
CREATE TABLE USER_ACCOUNT (
    user_id NUMBER(10),
    age NUMBER(3),
    gender CHAR(1),
    occupation VARCHAR2(50),
    zip_code VARCHAR2(10),
    CONSTRAINT pk_user_account PRIMARY KEY (user_id)
        USING INDEX TABLESPACE MOVIE_IDX,
    CONSTRAINT ck_user_age CHECK (age BETWEEN 1 AND 120),
    CONSTRAINT ck_user_gender CHECK (gender IN ('M', 'F'))
) TABLESPACE MOVIE_DATA;


-- 4. MOVIE_GENRE TABLE
CREATE TABLE MOVIE_GENRE (
    movie_id NUMBER(10),
    genre_id NUMBER(3),
    CONSTRAINT pk_movie_genre PRIMARY KEY (movie_id, genre_id)
        USING INDEX TABLESPACE MOVIE_IDX,
    CONSTRAINT fk_movie_genre_movies
        FOREIGN KEY (movie_id)
        REFERENCES MOVIES(movie_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_movie_genre_genres
        FOREIGN KEY (genre_id)
        REFERENCES GENRES(genre_id)
        ON DELETE CASCADE
) TABLESPACE MOVIE_DATA;


-- 5. RATING TABLE
CREATE TABLE RATING (
    user_id NUMBER(10),
    movie_id NUMBER(10),
    rating NUMBER(2,1) NOT NULL,
    rating_date DATE,
    CONSTRAINT pk_rating PRIMARY KEY (user_id, movie_id)
        USING INDEX TABLESPACE MOVIE_IDX,
    CONSTRAINT fk_rating_user
        FOREIGN KEY (user_id)
        REFERENCES USER_ACCOUNT(user_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_rating_movie
        FOREIGN KEY (movie_id)
        REFERENCES MOVIES(movie_id)
        ON DELETE CASCADE,
    CONSTRAINT ck_rating_value CHECK (rating BETWEEN 1 AND 5)
) TABLESPACE MOVIE_DATA;


-- VERIFY TABLE CREATION
SELECT TABLE_NAME
FROM USER_TABLES
WHERE TABLE_NAME IN (
    'MOVIES',
    'GENRES',
    'MOVIE_GENRE',
    'USER_ACCOUNT',
    'RATING'
)
ORDER BY TABLE_NAME;
