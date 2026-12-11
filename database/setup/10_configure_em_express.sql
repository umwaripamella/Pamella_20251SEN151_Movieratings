-- Phase III - Task 5
-- Student Name: Umwari Pamella
-- Student ID: 20251SEN151
-- Project: Movie Ratings and Genre Analysis System

-- Switch to the project PDB
ALTER SESSION SET CONTAINER =
GROUPD_20251SEN151_UMWARI_M_DB;

-- Configure HTTPS port for EM Express
EXEC DBMS_XDB_CONFIG.SETHTTPSPORT(5551);

-- Verify HTTPS port
SELECT DBMS_XDB_CONFIG.GETHTTPSPORT()
FROM DUAL;

-- Verify current container
SHOW CON_NAME;
