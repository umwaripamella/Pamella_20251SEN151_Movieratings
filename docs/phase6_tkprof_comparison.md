# Phase VI – SQL Trace and TKPROF Comparison

## 1. Introduction

Two SQL transactions were traced using Oracle SQL Trace.
TKPROF was used to generate formatted performance reports.

## 2. Transaction 1

Query: Retrieve all movie ratings for User ID 1, ordered by Movie ID.

Results:
- CPU time: 0.01 seconds
- Elapsed time: 0.10 seconds
- Disk reads: 0
- Buffer gets: 373
- Rows returned: 273

## 3. Transaction 2

Query: Calculate the total ratings and average rating for each movie,
then order movies by total ratings and return the first 20.

Results:
- CPU time: 0.02 seconds
- Elapsed time: 0.05 seconds
- Disk reads: 0
- Buffer gets: 373
- Rows returned: 20
- Rows processed by full table scan: 100,001

## 4. Comparison

| Metric | Transaction 1 | Transaction 2 |
|---|---:|---:|
| CPU time | 0.01 s | 0.02 s |
| Elapsed time | 0.10 s | 0.05 s |
| Disk reads | 0 | 0 |
| Buffer gets | 373 | 373 |
| Rows returned | 273 | 20 |

## 5. Conclusions

Transaction 1 retrieved 273 ratings for one user and sorted them
by Movie ID.

Transaction 2 performed aggregation, ranking and sorting across
the ratings table to identify the 20 most-rated movies.

Transaction 2 had a shorter measured elapsed time of 0.05 seconds,
compared with 0.10 seconds for Transaction 1. However, it used
slightly more CPU time.

Both transactions recorded zero physical disk reads and 373
consistent-read buffer gets.

The results demonstrate how TKPROF can be used to examine SQL
execution statistics and compare database operations.

## 6. Evidence

The original TKPROF reports are available in the repository:

- trace/phase6_tx1.prf
- trace/phase6_tx2.prf
