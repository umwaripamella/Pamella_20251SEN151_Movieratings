# Movie Ratings and Genre Analysis Dashboard

## 1. Project Overview

This innovation is an interactive analytics dashboard developed for the Movie Ratings and Genre Analysis System. It connects directly to the project's Oracle database and displays live information from the MovieLens dataset.

## 2. Technology Used

- Python
- Streamlit
- Oracle Database 21c
- python-oracledb
- Pandas
- Plotly

## 3. Dashboard Features

- Displays total ratings, movies, and users.
- Calculates the average movie rating.
- Visualizes rating distribution.
- Displays the top 10 most-rated movies.
- Analyzes ratings by movie genre.
- Allows users to search for movies.

## 4. Database Connection

The dashboard connects to the project's Oracle Pluggable Database (PDB) using the Oracle Python driver.

Database credentials are stored locally in `.streamlit/secrets.toml` and are not included in the GitHub repository.

## 5. How to Run

1. Install Python.
2. Install the required packages:

   `pip install -r innovation/requirements.txt`

3. Configure the Oracle password in `.streamlit/secrets.toml`.
4. Start the dashboard from the project root:

   `python -m streamlit run innovation/app.py`

5. Open the local address displayed by Streamlit in a browser.

## 6. Security

The dashboard reads information from Oracle. Database business rules and restrictions remain implemented in PL/SQL. Database credentials are kept out of the public repository.

## 7. Innovation Decision

Oracle APEX was initially considered during project planning. Streamlit was selected for the implementation because it allowed the development of an interactive Python dashboard connected directly to the existing Oracle database.

## 8. Project Evidence

Screenshots demonstrating the live dashboard and its connection to Oracle are stored in the `innovation/screenshots/` folder.
