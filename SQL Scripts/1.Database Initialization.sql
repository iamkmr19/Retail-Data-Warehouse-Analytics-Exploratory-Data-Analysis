SELECT 1 FROM pg_database WHERE datname = 'DataWarehouseAnalytics';   --Returns 1 if the database exists

BEGIN
 ALTER DATABASE DataWarehouseAnalytics SET SINGLE_USER WITH IMMEDIATE ROLLBACK;
 DROP DATABASE DataWarehouseAnalytics
END;

CREATE DATABASE DataWarehouseAnalytics;

CREATE SCHEMA gold;

CREATE TABLE gold.dim_customers(
    customer_key int,
	customer_id int,
	customer_number varchar(50),
	first_name varchar(50),
	last_name varchar(50),
	country varchar(50),
	marital_status varchar(50),
	gender varchar(50),
	birthdate date,
	create_date date
);

TRUNCATE TABLE gold.dim_customers;

COPY gold.dim_customers
FROM '"C:\Users\kmris\Downloads\Projects\Project 8- SQL Portfolio Project\DataWarehouseAnalytics\dim_customers.csv"'
DELIMITER ','
CSV HEADER

SELECT * FROM gold.dim_customers;

CREATE TABLE gold.dim_products(
	product_key int ,
	product_id int ,
	product_number varchar(50) ,
	product_name varchar(50) ,
	category_id varchar(50) ,
	category varchar(50) ,
	subcategory varchar(50) ,
	maintenance varchar(50) ,
	cost int,
	product_line varchar(50),
	start_date date 
);

TRUNCATE TABLE gold.dim_products;

COPY gold.dim_products
FROM '"C:\Users\kmris\Downloads\Projects\Project 8- SQL Portfolio Project\DataWarehouseAnalytics\dim_products.csv"'
DELIMITER ','
CSV HEADER

SELECT * FROM gold.dim_products;

CREATE TABLE gold.fact_sales(
	order_number varchar(50),
	product_key int,
	customer_key int,
	order_date date,
	shipping_date date,
	due_date date,
	sales_amount int,
	quantity smallint,
	price int 
);

TRUNCATE TABLE gold.fact_sales;

SELECT * FROM gold.fact_sales;


