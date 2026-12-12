# MovieLens 100K Dataset Card

## Dataset Name
MovieLens 100K Dataset

## Source
GroupLens Research, University of Minnesota

## Source Link
https://grouplens.org/datasets/movielens/100k/

## License
The dataset is provided by GroupLens for research and educational use.
The original dataset terms should be reviewed and followed.

## Format
The dataset consists of multiple text files with tab-separated or
pipe-separated values.

## Date Collected
November 30, 2026

## Dataset Size

The original MovieLens 100K dataset contains 100,000 ratings from 943 users across 1,682 movies.

The Oracle database currently contains 100,001 records in the RATING table. The additional record has USER_ID 1, MOVIE_ID 299, a rating of 5, and a date of 12-DEC-2026. This record is an additional entry in the database and is reported separately from the original MovieLens dataset.
## What One Record Represents
One record in the main ratings file (u.data) represents one rating
given by a user to a movie. Each record contains a user ID, movie ID,
rating value, and timestamp.

## Files Used
- u.data – movie ratings
- u.item – movie information and genre indicators
- u.user – user demographic information
- u.genre – genre names
- u.occupation – occupation categories

## Data Quality Assessment

Data quality inspection and validation were carried out during the data preparation and loading phases. The source files were reviewed, and the data was loaded into the Oracle database tables. SQL queries and validation checks were used to verify the loaded records and database contents. The original dataset structure and information were retained for the project. One additional database record, dated 12-DEC-2026, was identified and documented separately from the original MovieLens dataset.

## Privacy

The dataset uses user IDs rather than real names. No real names are included in the dataset. User information is handled according to the dataset's original documentation..

## Planned Use

The dataset was used to design and implement a relational database for movie ratings and genre analysis using Oracle SQL and PL/SQL.
