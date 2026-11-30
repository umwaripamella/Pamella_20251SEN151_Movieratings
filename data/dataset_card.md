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
100,000 ratings from 943 users across 1,682 movies.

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
Data quality checks will be performed during Phase II. The findings,
including missing values, duplicate records, and inconsistent values,
will be recorded here before cleaning. No cleaning will be performed
during Phase II.

## Privacy
The dataset uses user IDs rather than real names. The user information
will be handled according to the dataset's original documentation.

## Planned Use
The dataset will be used to design a relational database for movie
ratings and genre analysis using Oracle SQL and PL/SQL.
