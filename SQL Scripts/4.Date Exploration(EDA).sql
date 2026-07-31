-- DATE EXPLORATION
----------------------

--1. Find the Date of first and last Order

  SELECT MIN(ORDER_DATE) AS FIRST_ORDER_DATE, 
         MAX(ORDER_DATE) AS LAST_ORDER_DATE                       --Boundaries(timespan) of the Orders
  FROM gold.fact_sales;

--2.What is the timespan of the orders in Days,Months and Years

   SELECT AGE(MAX(ORDER_DATE),MIN(ORDER_DATE))                                                                        --Timespan of Orders
   FROM gold.fact_sales;
   
   SELECT (MAX(ORDER_DATE)-MIN(ORDER_DATE)) AS DAYS_DIFFERENCE 
   FROM gold.fact_sales;                                                                                               --Days Difference
   

   SELECT 
   (EXTRACT(YEAR FROM MAX(order_date)) - EXTRACT(YEAR FROM MIN(order_date))) * 12 +
   (EXTRACT(MONTH FROM MAX(order_date)) - EXTRACT(MONTH FROM MIN(order_date))) AS total_month_difference
   FROM gold.fact_sales;                                                                                               --Month Difference
   

   SELECT EXTRACT(YEAR FROM AGE(MAX(ORDER_DATE),MIN(ORDER_DATE))) AS YEAR_DIFFERENCE                                   --Years Difference
   FROM gold.fact_sales;
   
-- 3.Find the youngest and the oldest Customer details with order details

    SELECT (C.FIRST_NAME || ' '|| C.LAST_NAME)AS FULL_NAME ,C.BIRTHDATE,(AGE(CURRENT_DATE,C.BIRTHDATE)) AS CUSTOMER_AGE,
	        P.PRODUCT_NAME, O.ORDER_DATE,O.QUANTITY,O.PRICE,(O.QUANTITY * O.PRICE) AS TOTAL_AMOUNT
	FROM gold.dim_customers C
	
	LEFT JOIN gold.fact_sales O
    ON C.CUSTOMER_KEY = O.CUSTOMER_KEY

	LEFT JOIN  gold.dim_products P                                                                  --Shows Details of Youngest Customers
	ON P.PRODUCT_KEY=  O.PRODUCT_KEY

	WHERE C.BIRTHDATE= (SELECT MAX(BIRTHDATE) FROM gold.dim_customers);




	SELECT (C.FIRST_NAME || ' '|| C.LAST_NAME)AS FULL_NAME ,C.BIRTHDATE,(AGE(CURRENT_DATE,C.BIRTHDATE)) AS CUSTOMER_AGE,
	        P.PRODUCT_NAME, O.ORDER_DATE,O.QUANTITY,O.PRICE,(O.QUANTITY * O.PRICE) AS TOTAL_AMOUNT
	FROM gold.dim_customers C
	
	LEFT JOIN gold.fact_sales O
    ON C.CUSTOMER_KEY = O.CUSTOMER_KEY
                                                                                                      --Shows Details of Oldest Customers
	LEFT JOIN  gold.dim_products P
	ON P.PRODUCT_KEY=  O.PRODUCT_KEY

	WHERE C.BIRTHDATE= (SELECT MIN(BIRTHDATE) FROM gold.dim_customers);


--4.The marketing team wants to run a campaign targeting our most active recent shoppers. 
--Write a query to find all customers who have placed an order in the last 30 days from last order date.
--Display their name, the order date, and the product they bought. 

   SELECT (C.FIRST_NAME || ' '|| C.LAST_NAME)AS FULL_NAME ,O.ORDER_DATE ,P.PRODUCT_NAME
   FROM gold.dim_customers C

   RIGHT JOIN gold.fact_sales O
   ON C.CUSTOMER_KEY = O.CUSTOMER_KEY                                            --Last order Date is '2014-01-28' as found in above query

   LEFT JOIN  gold.dim_products P
   ON P.PRODUCT_KEY=  O.PRODUCT_KEY

   WHERE ORDER_DATE BETWEEN '2013-12-29' AND '2014-01-28' ;

--5.We want to send an automated 20% off coupon to customers at the beginning of their birth month.
--Write a query to find all customers who were born in August, regardless of the year they were born.

   SELECT * FROM gold.dim_customers
   WHERE TO_CHAR(BIRTHDATE,'Month')= 'August   '  ;            --Using Month Name

   SELECT * FROM gold.dim_customers
   WHERE TO_CHAR(BIRTHDATE,'FMMonth')= 'August'  ;

   SELECT * FROM gold.dim_customers
   WHERE EXTRACT(MONTH FROM BIRTHDATE)=8                       --Using Month Number


   


   