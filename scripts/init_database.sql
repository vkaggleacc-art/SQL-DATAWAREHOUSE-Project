   use master;
   go
   if exists (SELECT 1 from sys.databases where name='Datawarehouse')
   BEGIN
   ALter DATABASE Datawarehouse set single_user with rollback immediate;
   Drop Database Datawarehouse;
   end;
   go
   create database Datawarehouse;
   Use Datawarehouse;
   Create schema bronze;
   go
   Create schema silver;
   go
   Create schema gold;
   go
