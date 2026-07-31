--Dimension Exploration
-------------------------

--1) Find the total Sales 

   SELECT SUM (SALES_AMOUNT) AS Total_amount
   FROM gold.fact_sales;

--2) Find Out many Items are Sold
      
   SELECT SUM(QUANTITY) AS SALES
   FROM gold.fact_sales;
   
   SELECT PRODUCT_KEY,SUM(QUANTITY) AS SALES
   FROM gold.fact_sales
   GROUP BY PRODUCT_KEY;
   
--3) Find the average Selling Price
   SELECT AVG(price) AS AVERAGE_PRICE 
   FROM gold.fact_sales;

--4) Find total number of Orders placed
   SELECT COUNT(DISTINCT ORDER_NUMBER) AS ORDER_COUNT
   FROM gold.fact_sales;
   
--5) Find Total number of Products
   SELECT COUNT(PRODUCT_KEY) AS PRODUCT_COUNT
   FROM gold.dim_products;
   
--6) Find total Number of Customers
   SELECT COUNT(CUSTOMER_KEY)
   FROM gold.dim_customers;

--7) Find total number of customers who have placed an order.
    SELECT COUNT(DISTINCT CUSTOMER_KEY) 
	FROM gold.dim_customers;

--8) Find the maximum and minimum sales_amount recorded in a single order, as well as the total number of unique orders placed.
    SELECT ORDER_NUMBER ,
	MAX(SALES_AMOUNT)AS MAXIMUM_AMOUNT ,
	MIN(SALES_AMOUNT) AS MINIMUM_AMOUNT,
	COUNT(DISTINCT ORDER_NUMBER) AS NUMBER_OF_ORDERS
	FROM gold.fact_sales
	GROUP BY ORDER_NUMBER;

--9) Calculate the total sales_amount and total quantity sold for each month and year, based on the order_date. 
--   Order the results chronologically.

      --METHOD 1 (NORMALIZED)
	  -----------

    SELECT 
        EXTRACT(YEAR FROM ORDER_DATE) AS order_year,
        EXTRACT(MONTH FROM ORDER_DATE) AS order_month,
        SUM(SALES_AMOUNT) AS TOTAL_AMOUNT, 
        SUM(QUANTITY) AS TOTAL_QUANTITY
    FROM gold.fact_sales
    GROUP BY 
        EXTRACT(YEAR FROM ORDER_DATE), 
        EXTRACT(MONTH FROM ORDER_DATE)
    ORDER BY 
        order_year, 
        order_month;

      --METHOD 2 (USING SUBQUERIES)
	  -----------

	SELECT 
         order_year,
         order_month,
         SUM(sales_amount) AS total_monthly_sales,
         SUM(quantity) AS total_monthly_quantity
    FROM (                                                             
    SELECT 
        sales_amount,                                                       -- Inner Query: Extract the year and month for every single order
        quantity,
        EXTRACT(YEAR FROM order_date) AS order_year,
        EXTRACT(MONTH FROM order_date) AS order_month
    FROM 
        gold.fact_sales
    WHERE 
        order_date IS NOT NULL
    ) AS extracted_dates
    GROUP BY 
       order_year, 
       order_month
    ORDER BY 
       order_year, 
       order_month;


--CREATE A SUMMARY REPORT FOR ALL THE MEASURES CALCULATED
---------------------------------------------------------- 
   SELECT 'Total Sales' AS measure_name ,SUM(sales_amount) AS measure_value FROM gold.fact_sales
   UNION ALL
   SELECT 'Total Quantity' AS measure_name ,SUM(quantity) AS measure_value FROM gold.fact_sales
   UNION AlL
   SELECT 'Average Sales' AS measure_name ,AVG(price) AS measure_value FROM gold.fact_sales
   UNION AlL
   SELECT 'Total Orders' AS measure_name , COUNT(DISTINCT ORDER_NUMBER) FROM gold.fact_sales
   UNION AlL
   SELECT 'Total Products' AS measure_name , COUNT(PRODUCT_KEY) FROM gold.dim_products
   UNION AlL
   SELECT 'Total Customers' AS measure_name , COUNT(DISTINCT CUSTOMER_KEY) FROM gold.dim_customers;