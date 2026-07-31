--DIMENSION EXPLORATION
------------------------
/* Dimension columns in tables
   ---------------------------
   dim_customers --> All columns
   dim_products --> All columms except cost
   fact_sales --> All columns except Sales_amount,quantity and price
*/

SELECT * FROM gold.DIM_CUSTOMERS;
SELECT * FROM gold.DIM_PRODUCTS;
SELECT * FROM gold.FACT_SALES;


-- Display a list of all the countries where the customers belongs
  SELECT DISTINCT COUNTRY 
  FROM gold.dim_customers
  ORDER BY COUNTRY;

--Explore all product categories "The Major Divisions" (Show the Product Hierarchy)
  SELECT DISTINCT CATEGORY,SUBCATEGORY,PRODUCT_NAME 
  FROM gold.dim_products
  ORDER BY 1,2,3;
