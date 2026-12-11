
-- =====================================================
-- PHASE V: PL/SQL DEVELOPMENT
-- Movie Ratings and Genre Analysis System
-- =====================================================

SET SERVEROUTPUT ON;

-- =====================================================
-- 1. PROCEDURE: ADD MOVIE RATING
-- =====================================================

CREATE OR REPLACE PROCEDURE ADD_MOVIE_RATING (
    P_USER_ID IN NUMBER,
    P_MOVIE_ID IN NUMBER,
    P_RATING IN NUMBER
)
AS
BEGIN
    INSERT INTO RATING (
        USER_ID, MOVIE_ID, RATING, RATING_DATE
    )
    VALUES (
        P_USER_ID, P_MOVIE_ID, P_RATING, SYSDATE
    );

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Rating added successfully.');

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('User has already rated this movie.');

    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- =====================================================
-- 2. PROCEDURE: UPDATE MOVIE RATING
-- =====================================================

CREATE OR REPLACE PROCEDURE UPDATE_MOVIE_RATING (
    P_USER_ID IN NUMBER,
    P_MOVIE_ID IN NUMBER,
    P_NEW_RATING IN NUMBER
)
AS
BEGIN
    UPDATE RATING
    SET RATING = P_NEW_RATING,
        RATING_DATE = SYSDATE
    WHERE USER_ID = P_USER_ID
    AND MOVIE_ID = P_MOVIE_ID;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Rating not found.');
    END IF;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Rating updated successfully.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- =====================================================
-- 3. PROCEDURE: DELETE MOVIE RATING
-- =====================================================

CREATE OR REPLACE PROCEDURE DELETE_MOVIE_RATING (
    P_USER_ID IN NUMBER,
    P_MOVIE_ID IN NUMBER
)
AS
BEGIN
    DELETE FROM RATING
    WHERE USER_ID = P_USER_ID
    AND MOVIE_ID = P_MOVIE_ID;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Rating not found.');
    END IF;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Rating deleted successfully.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
-- =====================================================
-- 4. FUNCTION: GET MOVIE AVERAGE RATING
-- =====================================================

CREATE OR REPLACE FUNCTION GET_MOVIE_AVERAGE_RATING (
    P_MOVIE_ID IN NUMBER
)
RETURN NUMBER
AS
    V_AVERAGE NUMBER;
BEGIN
    SELECT AVG(RATING)
    INTO V_AVERAGE
    FROM RATING
    WHERE MOVIE_ID = P_MOVIE_ID;

    RETURN V_AVERAGE;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20003, 'Error calculating movie average: ' || SQLERRM);
END;
/

-- =====================================================
-- 5. FUNCTION: GET GENRE AVERAGE RATING
-- =====================================================

CREATE OR REPLACE FUNCTION GET_GENRE_AVERAGE_RATING (
    P_GENRE_ID IN NUMBER
)
RETURN NUMBER
AS
    V_AVERAGE NUMBER;
BEGIN
    SELECT AVG(R.RATING)
    INTO V_AVERAGE
    FROM RATING R
    JOIN MOVIE_GENRE MG ON R.MOVIE_ID = MG.MOVIE_ID
    WHERE MG.GENRE_ID = P_GENRE_ID;

    RETURN V_AVERAGE;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20004, 'Error calculating genre average: ' || SQLERRM);
END;
/

-- =====================================================
-- 6. FUNCTION: COUNT MOVIE RATINGS
-- =====================================================

CREATE OR REPLACE FUNCTION COUNT_MOVIE_RATINGS (
    P_MOVIE_ID IN NUMBER
)
RETURN NUMBER
AS
    V_COUNT NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO V_COUNT
    FROM RATING
    WHERE MOVIE_ID = P_MOVIE_ID;

    RETURN V_COUNT;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20005, 'Error counting movie ratings: ' || SQLERRM);
END;
/

-- =====================================================
-- 7. FUNCTION: GET USER AVERAGE RATING
-- =====================================================

CREATE OR REPLACE FUNCTION GET_USER_AVERAGE_RATING (
    P_USER_ID IN NUMBER
)
RETURN NUMBER
AS
    V_AVERAGE NUMBER;
BEGIN
    SELECT AVG(RATING)
    INTO V_AVERAGE
    FROM RATING
    WHERE USER_ID = P_USER_ID;

    RETURN V_AVERAGE;

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20006, 'Error calculating user average: ' || SQLERRM);
END;
/
-- =====================================================
-- 8. PACKAGE SPECIFICATION
-- =====================================================

CREATE OR REPLACE PACKAGE MOVIE_RATING_PKG AS

    PROCEDURE ADD_MOVIE_RATING(
        P_USER_ID IN NUMBER,
        P_MOVIE_ID IN NUMBER,
        P_RATING IN NUMBER
    );

    PROCEDURE UPDATE_MOVIE_RATING(
        P_USER_ID IN NUMBER,
        P_MOVIE_ID IN NUMBER,
        P_NEW_RATING IN NUMBER
    );

    PROCEDURE DELETE_MOVIE_RATING(
        P_USER_ID IN NUMBER,
        P_MOVIE_ID IN NUMBER
    );

    FUNCTION GET_MOVIE_AVERAGE_RATING(
        P_MOVIE_ID IN NUMBER
    ) RETURN NUMBER;

    FUNCTION GET_GENRE_AVERAGE_RATING(
        P_GENRE_ID IN NUMBER
    ) RETURN NUMBER;

    FUNCTION COUNT_MOVIE_RATINGS(
        P_MOVIE_ID IN NUMBER
    ) RETURN NUMBER;

    FUNCTION GET_USER_AVERAGE_RATING(
        P_USER_ID IN NUMBER
    ) RETURN NUMBER;

END MOVIE_RATING_PKG;
/

-- =====================================================
-- 9. PACKAGE BODY
-- =====================================================

CREATE OR REPLACE PACKAGE BODY MOVIE_RATING_PKG AS

    PROCEDURE ADD_MOVIE_RATING(
        P_USER_ID IN NUMBER,
        P_MOVIE_ID IN NUMBER,
        P_RATING IN NUMBER
    ) AS
    BEGIN
        INSERT INTO RATING
        VALUES (P_USER_ID, P_MOVIE_ID, P_RATING, SYSDATE);
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Rating added successfully.');
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Rating already exists.');
        WHEN OTHERS THEN
            ROLLBACK;
            RAISE;
    END ADD_MOVIE_RATING;

    PROCEDURE UPDATE_MOVIE_RATING(
        P_USER_ID IN NUMBER,
        P_MOVIE_ID IN NUMBER,
        P_NEW_RATING IN NUMBER
    ) AS
    BEGIN
        UPDATE RATING
        SET RATING = P_NEW_RATING,
            RATING_DATE = SYSDATE
        WHERE USER_ID = P_USER_ID
        AND MOVIE_ID = P_MOVIE_ID;

        IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20001, 'Rating not found.');
        END IF;

        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Rating updated successfully.');
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            RAISE;
    END UPDATE_MOVIE_RATING;

    PROCEDURE DELETE_MOVIE_RATING(
        P_USER_ID IN NUMBER,
        P_MOVIE_ID IN NUMBER
    ) AS
    BEGIN
        DELETE FROM RATING
        WHERE USER_ID = P_USER_ID
        AND MOVIE_ID = P_MOVIE_ID;

        IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20002, 'Rating not found.');
        END IF;

        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Rating deleted successfully.');
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            RAISE;
    END DELETE_MOVIE_RATING;

    FUNCTION GET_MOVIE_AVERAGE_RATING(
        P_MOVIE_ID IN NUMBER
    ) RETURN NUMBER AS
        V_AVERAGE NUMBER;
    BEGIN
        SELECT AVG(RATING)
        INTO V_AVERAGE
        FROM RATING
        WHERE MOVIE_ID = P_MOVIE_ID;
        RETURN V_AVERAGE;
    END GET_MOVIE_AVERAGE_RATING;

    FUNCTION GET_GENRE_AVERAGE_RATING(
        P_GENRE_ID IN NUMBER
    ) RETURN NUMBER AS
        V_AVERAGE NUMBER;
    BEGIN
        SELECT AVG(R.RATING)
        INTO V_AVERAGE
        FROM RATING R
        JOIN MOVIE_GENRE MG ON R.MOVIE_ID = MG.MOVIE_ID
        WHERE MG.GENRE_ID = P_GENRE_ID;
        RETURN V_AVERAGE;
    END GET_GENRE_AVERAGE_RATING;

    FUNCTION COUNT_MOVIE_RATINGS(
        P_MOVIE_ID IN NUMBER
    ) RETURN NUMBER AS
        V_COUNT NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO V_COUNT
        FROM RATING
        WHERE MOVIE_ID = P_MOVIE_ID;
        RETURN V_COUNT;
    END COUNT_MOVIE_RATINGS;

    FUNCTION GET_USER_AVERAGE_RATING(
        P_USER_ID IN NUMBER
    ) RETURN NUMBER AS
        V_AVERAGE NUMBER;
    BEGIN
        SELECT AVG(RATING)
        INTO V_AVERAGE
        FROM RATING
        WHERE USER_ID = P_USER_ID;
        RETURN V_AVERAGE;
    END GET_USER_AVERAGE_RATING;

END MOVIE_RATING_PKG;
/
-- =====================================================
-- 10. EXPLICIT CURSOR
-- Display ratings submitted by a selected user
-- =====================================================

DECLARE
    CURSOR rating_cursor IS
        SELECT MOVIE_ID, RATING
        FROM RATING
        WHERE USER_ID = 1;

    v_movie_id NUMBER;
    v_rating NUMBER;
BEGIN
    OPEN rating_cursor;

    LOOP
        FETCH rating_cursor INTO v_movie_id, v_rating;
        EXIT WHEN rating_cursor%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
            'Movie ID: ' || v_movie_id ||
            ' | Rating: ' || v_rating
        );
    END LOOP;

    CLOSE rating_cursor;
END;
/

-- =====================================================
-- 11. WINDOW FUNCTION 1: RANK MOVIES
-- =====================================================

SELECT
    MOVIE_ID,
    ROUND(AVG(RATING), 2) AS AVERAGE_RATING,
    RANK() OVER (ORDER BY AVG(RATING) DESC) AS MOVIE_RANK
FROM RATING
GROUP BY MOVIE_ID
ORDER BY MOVIE_RANK
FETCH FIRST 10 ROWS ONLY;

-- =====================================================
-- 12. WINDOW FUNCTION 2: PREVIOUS RATING
-- =====================================================

SELECT
    MOVIE_ID,
    USER_ID,
    RATING,
    LAG(RATING) OVER (
        PARTITION BY MOVIE_ID
        ORDER BY RATING_DATE
    ) AS PREVIOUS_RATING
FROM RATING
WHERE MOVIE_ID = 1
FETCH FIRST 10 ROWS ONLY;

-- =====================================================
-- 13. WINDOW FUNCTION 3: RANK USERS
-- =====================================================

SELECT
    USER_ID,
    COUNT(*) AS TOTAL_RATINGS,
    DENSE_RANK() OVER (
        ORDER BY COUNT(*) DESC
    ) AS USER_RANK
FROM RATING
GROUP BY USER_ID
ORDER BY USER_RANK
FETCH FIRST 10 ROWS ONLY;

-- =====================================================
-- 14. WINDOW FUNCTION 4: RUNNING TOTAL
-- =====================================================

SELECT
    USER_ID,
    MOVIE_ID,
    RATING,
    SUM(RATING) OVER (
        PARTITION BY USER_ID
        ORDER BY RATING_DATE, MOVIE_ID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RUNNING_TOTAL
FROM RATING
WHERE USER_ID = 1
FETCH FIRST 10 ROWS ONLY;
-- =====================================================
-- 15. EXCEPTION HANDLING TEST
-- Test updating a rating that does not exist
-- =====================================================

BEGIN
    UPDATE_MOVIE_RATING(9999, 9999, 4);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Handled error: ' || SQLERRM);
END;
/

-- =====================================================
-- 16. TRANSACTION CONTROL
-- Demonstrate SAVEPOINT, ROLLBACK and COMMIT
-- Uses the test rating (User 1, Movie 299)
-- =====================================================

SAVEPOINT rating_test;

UPDATE RATING
SET RATING = 4
WHERE USER_ID = 1
AND MOVIE_ID = 299;

ROLLBACK TO rating_test;

COMMIT;

-- Verify the final rating

SELECT USER_ID, MOVIE_ID, RATING
FROM RATING
WHERE USER_ID = 1
AND MOVIE_ID = 299;

-- =====================================================
-- END OF PHASE V
-- =====================================================
