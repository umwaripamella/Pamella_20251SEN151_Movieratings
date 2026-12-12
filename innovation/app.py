import streamlit as st
import oracledb
import pandas as pd
import plotly.express as px

st.set_page_config(
    page_title="Movie Ratings Analysis",
    page_icon="🎬",
    layout="wide"
)

st.title("🎬 Movie Ratings and Genre Analysis System")
st.caption("Phase VII – Interactive Database Analytics Dashboard")

# Database connection
@st.cache_resource
def get_connection():
    return oracledb.connect(
        user="UMWARI_ADMIN",
        password=st.secrets["oracle"]["password"],
        host="localhost",
        port=1521,
        service_name="groupd_20251sen151_umwari_m_db"
    )

@st.cache_data(ttl=60)
def load_data():
    conn = get_connection()

    ratings = pd.read_sql("""
        SELECT USER_ID, MOVIE_ID, RATING, RATING_DATE
        FROM RATING
    """, conn)

    movies = pd.read_sql("""
        SELECT MOVIE_ID, TITLE, RELEASE_DATE
        FROM MOVIES
    """, conn)

    genres = pd.read_sql("""
        SELECT GENRE_ID, GENRE_NAME
        FROM GENRES
    """, conn)

    movie_genres = pd.read_sql("""
        SELECT MOVIE_ID, GENRE_ID
        FROM MOVIE_GENRE
    """, conn)

    return ratings, movies, genres, movie_genres


try:
    ratings, movies, genres, movie_genres = load_data()

    st.success("Connected successfully to the Oracle database.")

    col1, col2, col3, col4 = st.columns(4)

    col1.metric("Total Ratings", f"{len(ratings):,}")
    col2.metric("Total Movies", f"{len(movies):,}")
    col3.metric("Total Users", f"{ratings['USER_ID'].nunique():,}")
    col4.metric(
        "Average Rating",
        f"{ratings['RATING'].mean():.2f}/5"
        if not ratings.empty else "N/A"
    )

    st.divider()

    st.subheader("⭐ Rating Distribution")

    if not ratings.empty:
        rating_counts = (
            ratings.groupby("RATING")
            .size()
            .reset_index(name="Total")
        )

        fig = px.bar(
            rating_counts,
            x="RATING",
            y="Total",
            title="Number of Ratings by Score"
        )
        st.plotly_chart(fig, use_container_width=True)

    st.subheader("🎥 Top 10 Most Rated Movies")

    top_movies = (
        ratings.groupby("MOVIE_ID")
        .agg(
            TOTAL_RATINGS=("RATING", "count"),
            AVERAGE_RATING=("RATING", "mean")
        )
        .reset_index()
        .merge(movies, on="MOVIE_ID", how="left")
        .sort_values("TOTAL_RATINGS", ascending=False)
        .head(10)
    )

    st.dataframe(top_movies, use_container_width=True)

    st.subheader("🎭 Ratings by Genre")

    genre_data = (
        movie_genres
        .merge(genres, on="GENRE_ID")
        .merge(ratings, on="MOVIE_ID")
    )

    if not genre_data.empty:
        genre_summary = (
            genre_data.groupby("GENRE_NAME")
            .agg(TOTAL_RATINGS=("RATING", "count"),
                 AVERAGE_RATING=("RATING", "mean"))
            .reset_index()
            .sort_values("TOTAL_RATINGS", ascending=False)
        )

        fig2 = px.bar(
            genre_summary,
            x="GENRE_NAME",
            y="TOTAL_RATINGS",
            title="Ratings by Movie Genre"
        )
        st.plotly_chart(fig2, use_container_width=True)
        st.dataframe(genre_summary, use_container_width=True)

    st.subheader("🔎 Search Movies")

    search = st.text_input("Enter a movie title")

    if search:
        results = movies[
            movies["TITLE"].str.contains(search, case=False, na=False)
        ]
        st.dataframe(results, use_container_width=True)

except Exception as e:
    st.error("Could not connect to or read from Oracle.")
    st.code(str(e))
    st.info("Check the Oracle connection settings and database password.")