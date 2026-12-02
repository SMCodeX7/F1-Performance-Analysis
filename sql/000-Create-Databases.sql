-- Run against a SQL Server instance where you have create database permission.
USE master;
GO
IF DB_ID(N'F1_SourceDB') IS NULL
    CREATE DATABASE F1_SourceDB;
GO
IF DB_ID(N'F1_Staging') IS NULL
    CREATE DATABASE F1_Staging;
GO
IF DB_ID(N'F1_DW') IS NULL
    CREATE DATABASE F1_DW;
GO
