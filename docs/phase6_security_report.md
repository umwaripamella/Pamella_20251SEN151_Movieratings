# Phase VI – Database Security and SQL Injection Prevention

## 1. Security Approach

The database uses PL/SQL procedures with explicitly defined numeric
parameters to perform rating operations.

The ADD_MOVIE_RATING procedure uses static SQL to insert rating
records. It does not construct SQL statements by concatenating
user-supplied input.

## 2. SQL Injection Test

An invalid input was supplied to the ADD_MOVIE_RATING procedure:

'1 OR 1=1'

Oracle rejected the input with:

ORA-06502: PL/SQL: numeric or value error:
character to number conversion error.

This demonstrated that the invalid text was not accepted as a
numeric user ID or executed as SQL.

## 3. Data Integrity Verification

After the attempted injection, the following query was executed:

SELECT COUNT(*)
FROM RATING
WHERE USER_ID = 1
AND MOVIE_ID = 299;

The result was 1, confirming that the existing rating remained
present and no additional rating was inserted.

## 4. Conclusion

The test demonstrated that the procedure's numeric parameter
handling and static SQL prevented the attempted input from being
accepted as a valid user ID.

The database rejected the invalid input and preserved the
existing rating record.

## 5. Evidence

- screenshots/Phase VI/phase6_sql_injection_prevention_test.png
- screenshots/Phase VI/phase6_sql_injection_data_integrity_check.png
