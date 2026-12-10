# Data Dictionary – Movie Ratings and Genre Analysis System

**Student:** Umwari Pamella  
**Student ID:** 20251SEN151  
**Group:** D  
**Project:** Movie Ratings and Genre Analysis System  
**Phase:** IV – Tables, Data Loading and Validation

---

## 1. Overview of Tables

The database contains five tables in Third Normal Form (3NF):

| Table          | Purpose                                              |
|----------------|------------------------------------------------------|
| MOVIES         | Stores movie information                             |
| GENRES         | Stores the list of available genres                  |
| MOVIE_GENRE    | Junction table linking movies to genres (many-to-many) |
| USER_ACCOUNT   | Stores user demographic information                 |
| RATING         | Stores ratings given by users to movies              |

---

## 2. MOVIES Table

**Purpose:** Stores basic information about each movie.  
**Normalization:** Movie attributes depend only on `movie_id`. Genre information was removed to eliminate repeating groups and many-to-many relationships.

| Column        | Data type     | Null? | Constraint                  | Why / description |
|---------------|---------------|-------|-----------------------------|-------------------|
| movie_id      | NUMBER(10)    | No    | PK (pk_movies)              | Unique identifier for each movie (from MovieLens) |
| title         | VARCHAR2(200) | No    | NOT NULL                    | Full title of the movie (includes year in original data) |
| release_date  | DATE          | Yes   | —                           | Official release date of the movie |
| imdb_url      | VARCHAR2(300) | Yes   | —                           | Link to the movie on IMDb (optional) |

---

## 3. GENRES Table

**Purpose:** Stores the master list of movie genres.  
**Normalization:** Genre names are stored only once to avoid redundancy.

| Column      | Data type    | Null? | Constraint                          | Why / description |
|-------------|--------------|-------|-------------------------------------|-------------------|
| genre_id    | NUMBER(3)    | No    | PK (pk_genres)                      | Unique identifier for each genre |
| genre_name  | VARCHAR2(50) | No    | NOT NULL, UNIQUE (uq_genres_name)   | Name of the genre (Action, Drama, Comedy, etc.) |

---

## 4. MOVIE_GENRE Table (Junction Table)

**Purpose:** Resolves the many-to-many relationship between movies and genres.  
**Normalization:** Created to eliminate repeating genre indicators that existed in the original `u.item` file.

| Column    | Data type  | Null? | Constraint                              | Why / description |
|-----------|------------|-------|-----------------------------------------|-------------------|
| movie_id  | NUMBER(10) | No    | PK (part), FK → MOVIES (fk_movie_genre_movies) | References the movie |
| genre_id  | NUMBER(3)  | No    | PK (part), FK → GENRES (fk_movie_genre_genres) | References the genre |

**Composite Primary Key:** `(movie_id, genre_id)`

---

## 5. USER_ACCOUNT Table

**Purpose:** Stores demographic information about users who rate movies.  
**Normalization:** All attributes depend only on `user_id`.

| Column      | Data type    | Null? | Constraint                              | Why / description |
|-------------|--------------|-------|-----------------------------------------|-------------------|
| user_id     | NUMBER(10)   | No    | PK (pk_user_account)                    | Unique identifier of the user |
| age         | NUMBER(3)    | Yes   | CHECK (age BETWEEN 1 AND 120) (ck_user_age) | Age of the user |
| gender      | CHAR(1)      | Yes   | CHECK (gender IN ('M','F')) (ck_user_gender) | Gender of the user |
| occupation  | VARCHAR2(50) | Yes   | —                                       | Occupation of the user |
| zip_code    | VARCHAR2(10) | Yes   | —                                       | ZIP / postal code of the user |

---

## 6. RATING Table

**Purpose:** Stores every rating given by a user to a movie.  
**Normalization:** Rating value and date depend on the full composite key `(user_id, movie_id)`.

| Column       | Data type   | Null? | Constraint                                      | Why / description |
|--------------|-------------|-------|-------------------------------------------------|-------------------|
| user_id      | NUMBER(10)  | No    | PK (part), FK → USER_ACCOUNT (fk_rating_user)   | User who gave the rating |
| movie_id     | NUMBER(10)  | No    | PK (part), FK → MOVIES (fk_rating_movie)        | Movie that was rated |
| rating       | NUMBER(2,1) | No    | CHECK (rating BETWEEN 1 AND 5) (ck_rating_value)| Rating value (1 to 5) |
| rating_date  | DATE        | Yes   | —                                               | Date when the rating was given |

**Composite Primary Key:** `(user_id, movie_id)`

---

## 7. Foreign Key Decision Table

| Foreign Key Name          | Child Table  | Parent Table  | Rule Chosen       | Why this rule |
|---------------------------|--------------|---------------|-------------------|---------------|
| fk_movie_genre_movies     | MOVIE_GENRE  | MOVIES        | ON DELETE CASCADE | If a movie is deleted, its genre links should also be removed |
| fk_movie_genre_genres     | MOVIE_GENRE  | GENRES        | ON DELETE CASCADE | If a genre is deleted, the links to movies should be removed |
| fk_rating_user            | RATING       | USER_ACCOUNT  | ON DELETE CASCADE | If a user is deleted, all ratings given by that user should also be deleted |
| fk_rating_movie           | RATING       | MOVIES        | ON DELETE CASCADE | If a movie is deleted, all ratings for that movie should also be deleted |

**Note:**  
All foreign keys use `ON DELETE CASCADE` because ratings and genre assignments have no meaning without their parent movie or user.  
Oracle does not support `ON UPDATE CASCADE`. Key updates will be handled carefully in application logic or by updating child records manually before changing a parent key.
