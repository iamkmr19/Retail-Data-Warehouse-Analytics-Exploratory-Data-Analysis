                                                    --EXPLORATOY DATA ANALYSIS
													----------------------------

--(A) DATABASE EXPLORATION
 ---------------------------
 
--Exploring objects in database
---------------------------------
   SELECT * FROM INFORMATION_SCHEMA.TABLES                             --Returns all tables' information from the database

   SELECT table_schema, table_name, table_type
   FROM information_schema.tables
   WHERE table_schema NOT IN ('information_schema', 'pg_catalog');    --Returns all user built tables' information from the database

--Exploring columns in Database

  SELECT * FROM INFORMATION_SCHEMA.COLUMNS                          --Returns all columns' information from the database

  SELECT * FROM INFORMATION_SCHEMA.COLUMNS
  WHERE TABLE_SCHEMA NOT IN ('information_schema', 'pg_catalog');   --Returns all user built table columns' information from the database

  SELECT * FROM INFORMATION_SCHEMA.COLUMNS                          --Returns specific table columns' information from the database
  WHERE TABLE_NAME = 'dim_customers';  




   