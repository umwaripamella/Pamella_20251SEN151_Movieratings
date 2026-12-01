# Movie Ratings and Genre Analysis System
## Data Quality Report

### 1. Dataset Overview

The project uses the MovieLens 100K dataset from GroupLens Research.

- Dataset: MovieLens 100K
- Ratings records: 100,000
- Users: 943
- Movies: 1,682
- Rating scale: 1–5
- Format: Original text files
- Source: GroupLens Research

### 2. Data Quality Checks

The following checks were considered during the Phase II assessment.

| Quality Check | Finding | Status |
|---|---|---|
| Dataset completeness | Dataset contains 100,000 ratings | Verified |
| Rating range | Ratings use a scale from 1 to 5 | Verified |
| Record structure | Ratings contain user ID, movie ID, rating, and timestamp | Verified |
| Sample missing values | No missing fields observed in the first five rating records inspected | Sample verified |
| Sample duplicate records | No duplicate rating records observed in the first five records | Sample verified |
| Full-file missing values | Not yet programmatically checked | Pending |
| Full-file duplicate records | Not yet programmatically checked | Pending |
| Invalid user or movie references | Full-file validation not yet performed | Pending |
| Inconsistent values | Full-file validation not yet performed | Pending |

### 3. Sample Data Inspection

The first five records inspected in the original `u.data` file were:

| User ID | Movie ID | Rating | Timestamp |
|---|---|---|---|
| 196 | 242 | 3 | 881250949 |
| 186 | 302 | 3 | 891717742 |
| 22 | 377 | 1 | 878887116 |
| 244 | 51 | 2 | 880606923 |
| 166 | 346 | 1 | 886397596 |

The inspected records contain all four expected fields, and the ratings fall within the expected scale of 1–5.

### 4. Data Cleaning Status

No data cleaning or modification was performed during Phase II. The original MovieLens files were preserved in the `data/raw/` directory.

Potential cleaning and validation activities will be performed during Phase IV, including:

- Checking missing values.
- Checking duplicate records.
- Validating user and movie references.
- Checking rating values.
- Reviewing date and timestamp formats.
- Verifying genre relationships.
- Documenting any transformations performed during import.

### 5. Conclusion

The MovieLens dataset is suitable for the planned movie ratings and genre analysis database design. The dataset's structure supports the creation of related tables for users, movies, genres, ratings, and movie-genre relationships.

The initial sample inspection showed correctly structured rating records. A complete programmatic data quality assessment remains pending and will be completed during the data preparation and implementation phase.

No original dataset files were altered during Phase II.
