# Phase IV: Data Validation Report

## 1. Record Count Verification

| Table | Expected Records | Actual Records | Result |
|---|---:|---:|---|
| GENRES | 19 | 19 | PASS |
| MOVIES | 1,682 | 1,682 | PASS |
| MOVIE_GENRE | 2,893 | 2,893 | PASS |
| USER_ACCOUNT | 943 | 943 | PASS |
| RATING | 100,000 | 100,000 | PASS |

## 2. Data Quality Checks

| Validation | Invalid Records |
|---|---:|
| Invalid ratings | 0 |
| Duplicate rating groups | 0 |
| Missing rating dates | 0 |
| Invalid rating references | 0 |
| Invalid movie-genre references | 0 |
| Invalid user records | 0 |
| Invalid movie records | 0 |
| Incomplete user records | 0 |
| Incomplete rating records | 0 |

## 3. Database Constraints

A total of 16 constraints were verified across the five main tables. All were ENABLED.

## 4. SQL*Loader Results

| Source | Records Loaded | Rejected |
|---|---:|---:|
| Movies | 1,682 | 0 |
| Users | 943 | 0 |
| Ratings | 100,000 | 0 |

## 5. Conclusion

The MovieLens 100K dataset was successfully loaded into the Oracle database. Record counts matched the expected dataset totals, SQL*Loader imports completed without rejected records, and the performed data quality and integrity checks returned no invalid records
