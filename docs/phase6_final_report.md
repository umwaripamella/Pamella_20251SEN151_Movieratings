# Phase VI - Advanced Programming and Auditing

**Project:** Movie Ratings and Genre Analysis System  
**Student ID:** 20251SEN151  
**Group:** D  
**Database:** Oracle Database 21c  
**Database User:** UMWARI_ADMIN

## 1. Introduction

Phase VI focused on advanced database programming, business rule enforcement, auditing, SQL performance analysis, and security testing for the Movie Ratings and Genre Analysis System.

The phase involved implementing database triggers and procedures, recording database operations, testing restrictions, and analyzing SQL execution using Oracle SQL Trace and TKPROF.

## 2. Advanced Programming and Rule Enforcement

Database programming objects were implemented to enforce business rules and control operations on the system.

The following objects were created and verified:

- `MOVIE_RATING_PKG` - package for movie rating operations.
- `ADD_MOVIE_RATING` - procedure for adding a movie rating.
- `DELETE_MOVIE_RATING` - procedure for deleting a movie rating.
- `UPDATE_MOVIE_RATING` - procedure for updating a movie rating.
- `LOG_PHASE6_ATTEMPT` - procedure for recording database operation attempts.
- `CHECK_PHASE6_RULE` - function for checking whether an operation is permitted.

The database also uses a weekend and public holiday restriction. Rating and user account changes are allowed on weekends and denied on weekdays or public holidays.

## 3. Trigger Implementation

Two triggers were implemented:

### 3.1 TRG_RATING_COMPOUND

This trigger controls INSERT, UPDATE, and DELETE operations on the `RATING` table.

It checks the operation against the Phase VI business rule, records allowed or denied attempts, and prevents restricted operations using an application error.

### 3.2 TRG_USER_ACCOUNT_RULE

This trigger controls INSERT, UPDATE, and DELETE operations on the `USER_ACCOUNT` table.

It applies the same weekend and public holiday restrictions and records operation attempts in the audit log.

Both triggers were verified as enabled.

## 4. Auditing

The `PHASE6_AUDIT_LOG` table was used to record database operation attempts.

The audit records include the database user, table name, operation, result, details, and audit ID.

Testing confirmed that both permitted and denied operations were recorded.

The audit results included:

| Table | Allowed | Denied |
|---|---:|---:|
| RATING | 2 | 1 |
| USER_ACCOUNT | 2 | 1 |

The results demonstrate that the audit mechanism records both successful and blocked operations.

## 5. SQL Trace and TKPROF Performance Analysis

Oracle SQL Trace was enabled to capture two database transactions. The resulting trace files were processed using TKPROF.

Two reports were generated:

- `phase6_tx1.prf`
- `phase6_tx2.prf`

The first transaction involved retrieving ratings for a particular user. The report showed that 273 rows were processed.

The second transaction involved grouping ratings by movie, calculating rating counts and average ratings, sorting the results, and returning the top 20 movies.

The second transaction processed a larger dataset and involved operations including table access, grouping, window sorting, and ordering.

The generated TKPROF reports were compared and documented in:

`docs/phase6_tkprof_comparison.md`

## 6. Security and SQL Injection Testing

Security testing was performed on the movie rating procedure.

An invalid input was supplied to the `ADD_MOVIE_RATING` procedure:

`ADD_MOVIE_RATING('1 OR 1=1', 299, 4)`

Oracle rejected the input and returned:

`ORA-06502: PL/SQL: numeric or value error: character to number conversion error`

This demonstrated that the supplied character input was not accepted as a numeric user ID.

A subsequent data integrity check confirmed that the existing rating record for user ID 1 and movie ID 299 remained present.

The security testing evidence and explanation are documented in:

`docs/phase6_security_report.md`

## 7. Testing and Evidence

Screenshots were captured throughout implementation and testing.

The evidence is stored in:

`screenshots/Phase VI/`

The screenshots document:

- Trigger creation and rule enforcement.
- Allowed and denied database operations.
- Weekend and holiday restriction tests.
- Audit log results.
- SQL injection and data integrity testing.
- SQL Trace transactions.
- TKPROF report generation.

The folder also contains a README describing the Phase VI evidence.

## 8. Challenges Encountered

During implementation, some database connection and testing issues required troubleshooting.

The SQL Trace files also required conversion into readable TKPROF reports before performance comparison could be completed.

The testing process helped verify the operation of the triggers, auditing mechanism, and security restrictions.

## 9. Conclusion

Phase VI implemented advanced database programming and auditing features for the Movie Ratings and Genre Analysis System.

The database now includes procedures, functions, triggers, business rule enforcement, and audit logging. SQL Trace and TKPROF were used to analyze two transactions, while security tests demonstrated rejection of invalid numeric input.

The implementation and test results are supported by SQL scripts, reports, and screenshots stored in the project repository.

## 10. Final Remarks

The phase provided practical experience in Oracle PL/SQL programming, database security, auditing, transaction testing, and SQL performance analysis.

The work completed demonstrates the application of database programming and administration concepts to the project.
## 11. Honest Feedback and Areas for Improvement

The implementation of Phase VI successfully demonstrated business rule enforcement, trigger programming, auditing, SQL performance analysis, and security testing.

One challenge was configuring and testing the database restrictions, particularly the weekday and public holiday rules. SQL Trace files also required processing with TKPROF before meaningful comparisons could be made.

The security test demonstrated that invalid character input was rejected when a numeric user ID was expected. Further testing with additional malicious inputs and more comprehensive security scenarios would strengthen the security assessment.

Although the main requirements were demonstrated, future improvements could include more detailed audit information, additional security tests, and performance comparisons using a wider range of queries.
