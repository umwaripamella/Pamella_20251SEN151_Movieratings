# Movie Ratings and Genre Analysis System
## Database Normalization: UNF, 1NF, 2NF, and 3NF

## 1. Introduction

The Movie Ratings and Genre Analysis System uses the MovieLens 100K dataset obtained from GroupLens Research. The dataset contains movie information, user information, ratings, timestamps, and genre information.

Database normalization is used to organize data into related tables, reduce data redundancy, prevent insertion, update, and deletion anomalies, and improve data integrity.

The database design is developed through the following stages:

- Unnormalized Form (UNF)
- First Normal Form (1NF)
- Second Normal Form (2NF)
- Third Normal Form (3NF)

The examples below use actual rating records from the original MovieLens `u.data` file.

---

## 2. Unnormalized Form (UNF)

### 2.1 Description

In Unnormalized Form, data may be stored in one large structure containing user details, movie details, ratings, timestamps, and genre information.

The original MovieLens dataset stores information in separate files. If these files were combined into one wide table, movie details, user details, and genre indicators could be repeated whenever a user rates a movie.

### 2.2 Example of UNF Structure

| User ID | User Details | Movie ID | Movie Details | Genre Indicators | Rating | Timestamp |
|---:|---|---:|---|---|---:|---:|
| 196 | User information | 242 | Movie information | Multiple genre indicators | 3 | 881250949 |
| 186 | User information | 302 | Movie information | Multiple genre indicators | 3 | 891717742 |
| 22 | User information | 377 | Movie information | Multiple genre indicators | 1 | 878887116 |
| 244 | User information | 51 | Movie information | Multiple genre indicators | 2 | 880606923 |
| 166 | User information | 346 | Movie information | Multiple genre indicators | 1 | 886397596 |

These records are taken from the actual ratings dataset. User details, movie details, and the genre indicators would be included in the wide structure if the separate files were combined.

### 2.3 Problems in UNF

- User information may be repeated for every rating submitted by the same user.
- Movie information may be repeated every time a movie receives a rating.
- Genre indicators may be repeated for movies.
- Updating repeated information could require changing multiple records.
- The structure may cause insertion, update, and deletion anomalies.

**Problem addressed in the next stage:** Repeating groups and non-atomic data are organized into individual fields and records.

---

## 3. First Normal Form (1NF)

### 3.1 Description

A table is in First Normal Form when:

- Each row represents one record.
- Each field contains one atomic value.
- Repeating groups are not stored inside a single field.
- Records can be identified using appropriate keys.

In the MovieLens ratings data, each record represents one user rating one movie.

### 3.2 Example of 1NF

The following five records are actual rows from `u.data`.

| User ID | Movie ID | Rating | Timestamp |
|---:|---:|---:|---:|
| 196 | 242 | 3 | 881250949 |
| 186 | 302 | 3 | 891717742 |
| 22 | 377 | 1 | 878887116 |
| 244 | 51 | 2 | 880606923 |
| 166 | 346 | 1 | 886397596 |

Each field contains one value, and each row represents a single rating.

### 3.3 Dependency and Improvement

The ratings are separated into individual records instead of being stored as repeating groups.

**Dependency/problem removed:** Repeating groups are removed by ensuring that each record represents one user-movie rating and each field contains an atomic value.

The rating information can now be organized into relational tables.

---

## 4. Second Normal Form (2NF)

### 4.1 Description

A table is in Second Normal Form when:

- It is already in 1NF.
- It has no partial dependencies.
- Every non-key attribute depends on the whole primary key.

In the RATING table, the composite key is:

**(user_id, movie_id)**

However, user information depends only on `user_id`, and movie information depends only on `movie_id`. These attributes do not depend on the complete composite key.

Therefore, user details and movie details are separated from the rating records.

### 4.2 RATING Table

The RATING table stores information about the rating itself.

| User ID | Movie ID | Rating | Timestamp |
|---:|---:|---:|---:|
| 196 | 242 | 3 | 881250949 |
| 186 | 302 | 3 | 891717742 |
| 22 | 377 | 1 | 878887116 |
| 244 | 51 | 2 | 880606923 |
| 166 | 346 | 1 | 886397596 |

**Primary Key:** `(user_id, movie_id)`

**Foreign Keys:**
- `user_id` references USER_ACCOUNT.
- `movie_id` references MOVIES.

### 4.3 USER_ACCOUNT Table

The USER_ACCOUNT table stores attributes that depend on the user identifier.

| Attribute | Description |
|---|---|
| user_id | Unique identifier for a user |
| age | User's age |
| gender | User's gender |
| occupation | User's occupation |
| zip_code | User's ZIP code |

**Primary Key:** `user_id`

User information is stored once instead of being repeated for every rating submitted by the user.

### 4.4 MOVIES Table

The MOVIES table stores movie attributes that depend on the movie identifier.

| Movie ID | Movie Title |
|---:|---|
| 242 | Kolya (1996) |
| 302 | L.A. Confidential (1997) |
| 377 | Heavyweights (1994) |
| 51 | Legends of the Fall (1994) |
| 346 | Jackie Brown (1997) |

**Primary Key:** `movie_id`

Movie details are stored once instead of being repeated for every rating received by a movie.

### 4.5 Dependency Removed in 2NF

The composite key of the rating table is `(user_id, movie_id)`.

The following partial dependencies are identified:

- User attributes depend on `user_id` only.
- Movie attributes depend on `movie_id` only.

**Dependency removed:** Partial dependencies are removed by separating USER_ACCOUNT and MOVIES from RATING. Rating attributes remain in RATING because they depend on the complete user-movie key.

---

## 5. Third Normal Form (3NF)

### 5.1 Description

A table is in Third Normal Form when:

- It is already in 2NF.
- Non-key attributes do not depend on other non-key attributes.
- Non-key attributes depend directly on the primary key.

Movie genres are separated from movie information because movies and genres have a many-to-many relationship:

- One movie can belong to multiple genres.
- One genre can describe multiple movies.

This relationship is resolved using the MOVIE_GENRE junction table.

### 5.2 GENRES Table

The GENRES table stores each genre once.

| Genre ID | Genre Name |
|---:|---|
| 0 | Unknown |
| 1 | Action |
| 2 | Adventure |
| 3 | Animation |
| 4 | Children's |
| 5 | Comedy |
| 6 | Crime |
| 7 | Documentary |
| 8 | Drama |
| 9 | Fantasy |
| 10 | Film-Noir |
| 11 | Horror |
| 12 | Musical |
| 13 | Mystery |
| 14 | Romance |
| 15 | Sci-Fi |
| 16 | Thriller |
| 17 | War |
| 18 | Western |

**Primary Key:** `genre_id`

Genre names are stored once rather than repeated throughout movie records.

### 5.3 MOVIE_GENRE Table

The MOVIE_GENRE table connects movies to their genres.

| Movie ID | Genre ID |
|---|---|
| Movie identifier | Genre identifier |

The table uses a composite primary key:

**(movie_id, genre_id)**

Both columns are also foreign keys:

- `movie_id` references MOVIES.
- `genre_id` references GENRES.

Each row represents one movie-to-genre relationship.

The original MovieLens `u.item` file contains genre indicator columns. During data preparation, the genre indicators will be converted into individual relationship records in MOVIE_GENRE.

### 5.4 Final 3NF Tables

The final normalized database contains five related tables:

| Table | Purpose |
|---|---|
| USER_ACCOUNT | Stores user information |
| MOVIES | Stores movie information |
| GENRES | Stores genre categories |
| MOVIE_GENRE | Connects movies with genres |
| RATING | Stores user ratings and timestamps |

### 5.5 Dependency Removed in 3NF

Genre information is separated from movie records and stored in the GENRES table. MOVIE_GENRE is used to connect movies and genres.

**Dependency/problem removed:** Repeated genre information and the many-to-many relationship are organized into separate related tables. This reduces redundancy and ensures that genre information is maintained in one place.

---

## 6. Summary of Normalization

| Normal Form | Main Change | Problem or Dependency Addressed |
|---|---|---|
| UNF | Wide structure containing user, movie, rating, and genre information | Repeating groups and redundancy |
| 1NF | One user-movie rating per record; atomic fields | Repeating groups and non-atomic values |
| 2NF | USER_ACCOUNT, MOVIES, and RATING separated | Partial dependencies on part of a composite key |
| 3NF | GENRES and MOVIE_GENRE added | Repeated genre information and many-to-many relationship |

---

## 7. Conclusion

Normalization transforms the MovieLens dataset into a structured relational database design. The process begins with a wide unnormalized structure and progresses through 1NF, 2NF, and 3NF.

The final design separates users, movies, genres, movie-genre relationships, and ratings into five related tables. This reduces data redundancy, improves data integrity, prevents anomalies, and supports future analysis using Oracle SQL and PL/SQL.

The normalized database will support analysis of movie ratings, genre preferences, highly rated movies, and user activity.

