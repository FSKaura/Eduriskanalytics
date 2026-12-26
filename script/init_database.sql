/*
-------------------------------------------------------------
Database Creation and Table Setup Script
-------------------------------------------------------------
Script Purpose:
    This script creates a new SQL Server database named 'eduriskanalytics'. 
    If the database already exists, it is dropped to ensure a clean setup. 
    The script then creates three tables: 'academic', 'performance', and 'analytic' 
    with their respective schemas, and populates them with sample data.
    
WARNING:
    Running this script will drop the entire 'eduriskanalytics' database if it exists, 
    permanently deleting all data within it. Proceed with caution and ensure you 
    have proper backups before executing this script.

*/

USE MASTER;  -- Go use master first if nothing is created
GO 
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'eduriskanalytics') --If the database name exists go and check
ALTER DATABASE eduriskanalytics SET SINGLE_USER WITH ROLLBACK IMMEDIATE --
GO
DROP DATABASE eduriskanalytics; -- If exists drop it database students_results
GO
CREATE DATABASE eduriskanalytics; -- Create database 
GO
USE eduriskanalytics; -- Then go ahead and use it
GO
CREATE SCHEMA academic; -- we are Creating schema with names
GO
CREATE SCHEMA performance;-- we are Creating schema with names
GO
CREATE SCHEMA analytics; -- we are Creating schema with names
