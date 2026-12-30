/*
=============================================================
Database and Schema Setup
=============================================================
Script Purpose:
    This script initializes a database called 'DataWarehouse' by first
    verifying whether it already exists.

    If the database is found, it will be deleted and created again
    from scratch. The script also creates three separate schemas
    inside the database: 'bronze', 'silver', and 'gold'.

WARNING:
    Executing this script will remove the existing 'DataWarehouse'
    database, if present, along with all the data stored inside it.

    This action is permanent. Make sure you have backed up any
    important data before proceeding.
*/


USE master;
GO

--Drop and recreate the database 'DataWarehouse' Database 

IF EXISTS ( SELECT 1 FROM sys.databases WHERE name = ' DataWarehouse')
BEGIN 
  ALTER DATABASE DataWarehouse SET SINGLE USE WITH ROLLBACK IMMEDIATE;
  DROP DATABASE DataWarehouse;
END;
GO

-- Create the 'DataWarehouse' database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

--Create schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO 


