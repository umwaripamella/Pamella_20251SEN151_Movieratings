# Movie Ratings and Genre Analysis System
## Data Dictionary

### 1. Introduction

This data dictionary describes the tables, attributes, keys, and relationships used in the Movie Ratings and Genre Analysis System. The database is designed using the MovieLens 100K dataset.

### 2. USER_ACCOUNT Table

Stores information about users.

| Column | Description | Key | Required |
|---|---|---|---|
| user_id | Unique identifier for a user | Primary Key | Yes |
| age | User's age | — | Yes |
| gender | User's gender | — | Yes |
| occupation | User's occupation | — | Yes |
| zip_code | User's ZIP code | — | Yes |

### 3. MOVIES Table

Stores movie information.

| Column | Description | Key | Required |
|---|---|---|---|
| movie_id | Unique identifier for a movie | Primary Key | Yes |
| title | Movie title | — | Yes |
| release_date | Movie release date | — | No |

### 4. GENRES Table

Stores movie genre categories.

| Column | Description | Key | Required |
|---|---|---|---|
| genre_id | Unique genre identifier | Primary Key | Yes |
| genre_name | Name of the genre | — | Yes |

### 5. MOVIE_GENRE Table

Resolves the many-to-many relationship between movies and genres.

| Column | Description | Key | Required |
|---|---|---|---|
| movie_id | Identifies the movie | Primary Key, Foreign Key | Yes |
| genre_id | Identifies the genre | Primary Key, Foreign Key | Yes |

The combination of movie_id and genre_id forms the composite primary key.

### 6. RATING Table

Stores ratings submitted by users for movies.

| Column | Description | Key | Required |
|---|---|---|---|
| user_id | Identifies the user who submitted the rating | Primary Key, Foreign Key | Yes |
| movie_id | Identifies the movie being rated | Primary Key, Foreign Key | Yes |
| rating | Rating value from 1 to 5 | — | Yes |
| timestamp | Time when the rating was submitted | — | Yes |

The combination of user_id and movie_id forms the composite primary key.

### 7. Relationships

- One user can submit many ratings.
- One movie can receive many ratings.
- One movie can belong to many genres.
- One genre can be assigned to many movies.
- MOVIE_GENRE resolves the many-to-many relationship between MOVIES and GENRES.

### 8. Integrity Constraints

- Each table has a primary key.
- Foreign keys maintain relationships between tables.
- Rating values must be between 1 and 5.
- Genre names should be unique.
- A user and movie combination should not have duplicate rating records.

### 9. Conclusion

The data dictionary provides a clear description of the database structure and supports consistent database implementation, data integrity, and future analysis using Oracle SQL and PL/SQL.
