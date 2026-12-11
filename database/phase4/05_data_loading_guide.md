# Phase IV: Data Loading Guide

## 1. Dataset

The project uses the MovieLens 100K dataset.

The original dataset contains six files:

- `u.data` – Movie ratings.
- `u.user` – User information.
- `u.item` – Movie information and genre indicators.
- `u.genre` – Genre reference information.
- `u.occupation` – Occupation reference information.
- `README.md` – Dataset documentation.

## 2. Data Loading Tools

Oracle SQL*Loader was used to import the raw dataset files into Oracle staging and main tables.

SQL*Loader control files were prepared for:

- `load_genres.ctl`
- `load_movies.ctl`
- `load_users.ctl`
- `load_ratings.ctl`

## 3. Staging Tables

Two staging tables were created:

- `STG_MOVIES`
- `STG_RATINGS`

These tables temporarily store raw data before transformation into the main database tables.

## 4. Data Transformation

Movie information was transferred from `STG_MOVIES` into `MOVIES`.

The 19 genre indicators were used to populate `MOVIE_GENRE`.

Rating information was transferred from `STG_RATINGS` into `RATING`. Unix timestamps were converted into Oracle DATE values.

User records were loaded into `USER_ACCOUNT`, and genre records were loaded into `GENRES`.

## 5. Final Loading Results

| Table | Records loaded |
|---|---:|
| GENRES | 19 |
| MOVIES | 1,682 |
| MOVIE_GENRE | 2,893 |
| USER_ACCOUNT | 943 |
| RATING | 100,000 |

## 6. Conclusion

The MovieLens dataset was successfully loaded into the five main Oracle database tables. Record counts were verified, and data quality and integrity checks were performed.
