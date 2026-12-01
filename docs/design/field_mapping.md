# Movie Ratings and Genre Analysis System
## Raw Field Mapping

### 1. Purpose

This document maps fields from the original MovieLens 100K dataset files to the target relational database tables. It also identifies unused fields and data conversions that will be considered during Phase IV.

### 2. Field Mapping: `u.data`

| Raw Field | Target Table | Target Column | Conversion/Notes |
|---|---|---|---|
| User ID | USER_ACCOUNT | user_id | Convert to numeric identifier |
| Movie ID | RATING | movie_id | Numeric foreign key |
| User ID | RATING | user_id | Numeric foreign key |
| Rating | RATING | rating | Numeric value, valid range 1–5 |
| Timestamp | RATING | timestamp | Convert Unix timestamp to date/time during Phase IV |

### 3. Field Mapping: `u.user`

| Raw Field | Target Table | Target Column | Conversion/Notes |
|---|---|---|---|
| User ID | USER_ACCOUNT | user_id | Numeric primary key |
| Age | USER_ACCOUNT | age | Numeric |
| Gender | USER_ACCOUNT | gender | Character value |
| Occupation | USER_ACCOUNT | occupation | Text category |
| ZIP Code | USER_ACCOUNT | zip_code | Store as text to preserve formatting |

### 4. Field Mapping: `u.item`

| Raw Field | Target Table | Target Column | Conversion/Notes |
|---|---|---|---|
| Movie ID | MOVIES | movie_id | Numeric primary key |
| Movie Title | MOVIES | title | Text |
| Release Date | MOVIES | release_date | Convert to DATE where possible |
| Video Release Date | — | — | Not used in current design |
| IMDb URL | — | — | Not used in current design |
| Genre indicators | MOVIE_GENRE | movie_id, genre_id | Convert active indicators into movie-genre relationship records |

### 5. Field Mapping: `u.genre`

| Raw Field | Target Table | Target Column | Conversion/Notes |
|---|---|---|---|
| Genre name | GENRES | genre_name | Text |
| Genre index | GENRES | genre_id | Numeric identifier |

### 6. Field Mapping: `u.occupation`

| Raw Field | Target Table | Target Column | Conversion/Notes |
|---|---|---|---|
| Occupation category | USER_ACCOUNT | occupation | Text category stored with user information |

### 7. Field Mapping: `u.info`

This file contains dataset information and statistics rather than individual user, movie, genre, or rating records.

| Raw Information | Target | Reason |
|---|---|---|
| Dataset statistics and descriptive information | Not imported into database tables | Retained as dataset documentation |

### 8. Phase IV Data Conversion Checklist

- Convert IDs to numeric values where appropriate.
- Validate ratings are between 1 and 5.
- Convert timestamps to date/time values.
- Convert movie release dates to date values.
- Preserve ZIP codes as text.
- Convert movie genre indicator columns into records in MOVIE_GENRE.
- Validate foreign-key relationships between users, movies, ratings, and genres.
- Check for missing and duplicate records.

### 9. Conclusion

The field mapping provides a clear relationship between the original MovieLens files and the normalized database design. It will guide data preparation and loading during Phase IV.
