
-- ============================================
-- PHASE III: TASK 1 - PDB CREATION
-- Student ID: 20251SEN151
-- Group: D
-- Project: Movie Ratings and Genre Analysis
-- ============================================

-- Create the Pluggable Database
ACCEPT admin_password CHAR PROMPT 'Enter PDB admin password: ' HIDE

CREATE PLUGGABLE DATABASE groupd_20251sen151_umwari_m_db
ADMIN USER umwari_admin IDENTIFIED BY "&admin_password"
FILE_NAME_CONVERT =
(
'C:\APP\ORACLE\ORADATA\ORCL\PDBSEED\',
'C:\APP\ORACLE\ORADATA\ORCL\GROUPD_20251SEN151_UMWARI_M_DB\'
);

-- Open the PDB
ALTER PLUGGABLE DATABASE groupd_20251sen151_umwari_m_db OPEN;

-- Save PDB state
ALTER PLUGGABLE DATABASE groupd_20251sen151_umwari_m_db SAVE STATE;

-- Verify PDB creation
SHOW PDBS;
