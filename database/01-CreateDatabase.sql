/*
 * Data Security Role Based Reporting
 * Project #100 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSRS
 * Created: 2014
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'SecurityReports')
BEGIN
    ALTER DATABASE SecurityReports SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE SecurityReports;
END
GO

CREATE DATABASE SecurityReports
ON PRIMARY
(
    NAME = 'SecurityReports_Data',
    FILENAME = 'C:\SQLData\SecurityReports_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'SecurityReports_Log',
    FILENAME = 'C:\SQLData\SecurityReports_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE SecurityReports SET RECOVERY SIMPLE;
ALTER DATABASE SecurityReports SET AUTO_UPDATE_STATISTICS ON;
GO

USE SecurityReports;
GO

PRINT 'Database SecurityReports created successfully';
PRINT 'Project: Data Security Role Based Reporting';
PRINT 'Description: Secure access control implementation';
GO
