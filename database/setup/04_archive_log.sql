
-- Phase III - Task 4: Archive Logging
-- Student Name: Umwari Pamella
-- Student ID: 20251SEN151
-- Group: D
-- Project: Movie Ratings and Genre Analysis System

-- ARCHIVELOG is a CDB-level setting, not a PDB-level setting.
-- All PDBs share the redo log files of their container database.
-- Therefore, ARCHIVELOG cannot be enabled for only one PDB.
-- Changing this mode requires restarting the entire CDB.

-- Check the current archive log mode
ARCHIVE LOG LIST;

-- Shut down the local database
SHUTDOWN IMMEDIATE;

-- Start the database in MOUNT mode
STARTUP MOUNT;

-- Enable ARCHIVELOG mode
ALTER DATABASE ARCHIVELOG;

-- Open the database
ALTER DATABASE OPEN;

-- Verify the new archive log mode
ARCHIVE LOG LIST;
