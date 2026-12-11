-- PHASE III - TASK 2
-- Create and verify PDB administrator

-- Connect as SYSDBA and switch to the project PDB
ALTER SESSION SET CONTAINER = groupd_20251sen151_umwari_m_db;

-- Create administrator (already created during PDB creation)
-- Do not execute CREATE USER again.

-- Verify administrator account
SELECT USERNAME, ACCOUNT_STATUS
FROM DBA_USERS
WHERE USERNAME = 'UMWARI_ADMIN';

-- Verify granted roles
SELECT GRANTED_ROLE
FROM DBA_ROLE_PRIVS
WHERE GRANTEE = 'UMWARI_ADMIN';
