# Phase VI – Advanced Programming and Auditing Evidence

**Project:** Movie Ratings and Genre Analysis System  
**Student ID:** 20251SEN151  
**Group:** D

## 1. Rule Enforcement
- Weekend operations allowed.
- Weekday and public holiday operations denied.
- Triggers implemented on RATING and USER_ACCOUNT.

## 2. Triggers
- TRG_RATING_COMPOUND
- TRG_USER_ACCOUNT_RULE

## 3. Auditing
- Allowed and denied operations recorded.
- Audit log verified for RATING and USER_ACCOUNT.

## 4. SQL Trace and TKPROF
- Two transactions traced.
- TKPROF reports generated and uploaded.
- Transaction comparison documented in docs/phase6_tkprof_comparison.md.

## 5. Security
- SQL injection attempt tested.
- Invalid input rejected.
- Existing rating record verified unchanged.
- Security report: docs/phase6_security_report.md.

## 6. Evidence
Screenshots in this folder document rule enforcement, auditing,
SQL injection prevention, and SQL Trace testing.
