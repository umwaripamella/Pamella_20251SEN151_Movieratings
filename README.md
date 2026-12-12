
# Movie Ratings and Genre Analysis System Using Oracle PL/SQL

## Student Information
- **Student Name:** Umwari Pamella
- **Student ID:** 20251SEN151
- **Course:** INSY 8311 – Database Development with PL/SQL
- **Instructor:** Eric Maniraguha

## 1. Project Overview
This project aims to develop an Oracle-based system for managing and analyzing movie ratings and genres. It will organize movie information and user ratings, identify highly rated movies, analyze popular genres, and present insights through an interactive dashboard.

## 2. Problem Statement
Movie information and ratings can be difficult to organize and compare when stored in different sources. This project proposes a centralized database to manage movie details, genres, and user ratings, making movie analysis easier.

## 3. Project Objectives

### Main Objective
To develop an Oracle PL/SQL-based system for managing and analyzing movie ratings and genres.

### Specific Objectives
- To store and manage movie information.
- To organize movies according to their genres.
- To record and analyze movie ratings.
- To identify highly rated movies and popular genres.

## 4. Data Source
The project will use the **MovieLens 100K Dataset** provided by GroupLens Research, University of Minnesota.

- Dataset: https://grouplens.org/datasets/movielens/100k/
- Contains 100,000 ratings from 943 users on 1,682 movies.
- Includes movie information and genre indicators.
- Ratings range from 1 to 5.

## 5. Planned Database Tables
The database will contain the following main tables:

- **MOVIES:** Stores movie information.
- **GENRES:** Stores movie genre information.
- **MOVIE_GENRE:** Connects movies with their genres.
- **USER_ACCOUNT:** Stores user account information.
- **RATING:** Stores user ratings for movies.

## 6. Planned PL/SQL Features
- **Procedures:** For managing movie records.
- **Functions:** For calculating average movie ratings.
- **Cursors:** For retrieving movie rating reports.
- **Triggers:** For validating movie ratings.
- **Packages:** For organizing database operations.
- **Exception Handling:** For handling invalid data and database errors.

## 7. Planned Innovation

During the initial project proposal, Oracle Application Express (APEX) was selected as the planned tool for developing an interactive user interface connected to the Oracle database.

During implementation (Phase VII), the project adopted **Python Streamlit** instead of Oracle APEX. Streamlit was selected to provide an interactive analytics dashboard connected directly to the existing Oracle Database 21c Pluggable Database (PDB) using the python-oracledb driver.

The final dashboard allows users to:
- View total ratings, movies and users.
- Analyze average movie ratings and rating distributions.
- Identify the top 10 most-rated movies.
- Explore ratings by movie genre.
- Search for movies.

The change from APEX to Streamlit was documented as an implementation decision. The database business rules and security restrictions remain enforced in Oracle PL/SQL.

## 8. Expected Results
A functional Oracle database system that organizes movie information and ratings, generates useful reports, identifies highly rated movies and popular genres, and displays movie analysis through an interactive dashboard.

## 9. References

1. Makita Makita, E. A., & Lenskiy, A. (2016). A multinomial probabilistic model for movie genre predictions. *International Journal of Machine Learning and Computing, 6*(2), 97–100. https://doi.org/10.18178/ijmlc.2016.6.2.580

2. Subramaniyaswamy, V., Logesh, R., Chandrashekhar, M., Challa, A., & Vijayakumar, V. (2017). A personalised movie recommendation system based on collaborative filtering. *International Journal of High Performance Computing and Networking, 10*(1–2), 54–63. https://doi.org/10.1504/IJHPCN.2017.083199

3. European Commission, Directorate-General for Communications Networks, Content and Technology. (2025). *Study on audiences, consumer behaviour and preferences relating to the consumption of media content*. https://doi.org/10.2759/5502681

4. IMDb. (2026). *Ratings FAQ*. https://help.imdb.com/article/imdb/track-movies-tv/ratings-faq/G67Y87TFYYP6TWAV

5. GroupLens Research. (1998). *MovieLens 100K dataset* [Data set]. University of Minnesota. https://grouplens.org/datasets/movielens/100k/

6. Oracle. (2019). *Oracle Database PL/SQL Language Reference*. https://docs.oracle.com/en/database/oracle/oracle-database/19/lnpls/
## Phase I – Business Process Modeling

### Business Process
Movie Rating Submission and Analysis Process.

### Documentation
- [Business Process Diagram](docs/business_process/business_process_diagram.pdf)
- [Business Process Explanation](docs/business_process/business_process_explanation.pdf)

### Phase I Summary
The process describes how users browse movies, select a movie, submit a rating, and receive movie and genre analysis. The system validates ratings, stores valid ratings in the database, retrieves rating data for analysis, and displays the results.

## Phase VII – Documentation, Innovation and Presentation

### 1. Innovation: Interactive Analytics Dashboard

The project includes an interactive analytics dashboard developed using Python and Streamlit. It connects directly to the Oracle Database 21c PDB using the python-oracledb driver.

**Dashboard features:**
- Displays total ratings, movies and users.
- Calculates the average movie rating.
- Visualizes rating distribution.
- Displays the top 10 most-rated movies.
- Analyzes ratings by movie genre.
- Allows users to search for movies.

**Technologies used:**
- Python
- Streamlit
- Oracle Database 21c
- python-oracledb
- Pandas
- Plotly

**Implementation decision:** Oracle APEX was initially proposed during project planning. Streamlit was selected for the final implementation to provide an interactive Python interface connected directly to the existing Oracle PDB.

**Documentation and evidence:**
- [Innovation Dashboard Documentation](innovation/README.md)
- [Dashboard Source Code](innovation/app.py)
- [Python Dependencies](innovation/requirements.txt)
- [Dashboard Screenshots](innovation/screenshots/)

### 2. Data Pipeline

The data pipeline illustrates the movement of MovieLens data from the original dataset through database design, data loading, PL/SQL processing, security controls and the final analytics dashboard.

**Pipeline stages:**
1. MovieLens 100K dataset.
2. Data inspection, normalization and database design.
3. Oracle Database 21c PDB configuration.
4. Data preparation, loading and validation.
5. PL/SQL procedures, functions, packages and analytical queries.
6. Triggers, business rules, access control and auditing.
7. Streamlit dashboard integration.
8. Movie ratings and genre analytics.

**Pipeline diagram:** [View Data Pipeline](docs/pipeline/data_pipeline.png)

### 3. Security and Business Rules

Database business rules remain implemented in Oracle PL/SQL. Triggers enforce the defined restrictions and auditing records permitted and rejected operations. Security testing and SQL Trace analysis are documented in the Phase VI reports.

### 4. Innovation Security

The dashboard reads data directly from the Oracle PDB. Database credentials are stored locally in Streamlit secrets and are excluded from the public repository. The dashboard does not replace or bypass database-level business rules.

### 5. Future Improvements

- Introduce additional interactive analytics and visual reports.
- Improve dashboard filtering and reporting capabilities.
- Extend database monitoring and security reporting.
- Explore additional movie recommendation features.

### 6. Phase VII Deliverables

- Interactive Streamlit dashboard connected to Oracle.
- Dashboard source code and dependency documentation.
- Dashboard screenshots.
- Data pipeline diagram.
- Updated project documentation and final presentation.
