# 📊 SQL Data Warehouse & Sales Analytics Project

A complete SQL portfolio project that demonstrates how to build a simple Data Warehouse from raw CSV files and perform Exploratory Data Analysis (EDA) using PostgreSQL.

This project simulates a real-world business scenario where customer, product, and sales data are organized into a Star Schema and analyzed to generate meaningful business insights.

---

# 📌 Project Overview

The objective of this project is to:

- Build a relational data warehouse
- Import raw CSV datasets into PostgreSQL
- Perform Exploratory Data Analysis (EDA)
- Analyze customer behavior
- Analyze product performance
- Calculate important business KPIs
- Practice writing efficient SQL queries

This project follows a structured workflow similar to real-world data analytics projects.

---

# 🛠 Tech Stack

- PostgreSQL
- SQL
- CSV Data Sources
- Relational Database
- Star Schema
- Data Warehousing
- Exploratory Data Analysis (EDA)

---

# 📂 Dataset

The project contains three datasets.

### 1. Customer Dimension

Contains customer information including

- Customer ID
- Customer Name
- Country
- Gender
- Marital Status
- Birth Date

Total Records:
**18,484 Customers**

---

### 2. Product Dimension

Contains product-related information including

- Product Name
- Category
- Subcategory
- Product Line
- Cost
- Maintenance Type

Total Records:
**295 Products**

---

### 3. Sales Fact Table

Contains transactional sales information including

- Order Number
- Customer Key
- Product Key
- Order Date
- Shipping Date
- Due Date
- Quantity
- Price
- Sales Amount

Total Records:
**60,398 Sales Transactions**

---

# ⭐ Database Design

The project follows a **Star Schema**.

```
             Dim_Customers
                    |
                    |
                    |
Fact_Sales ---------+
                    |
                    |
             Dim_Products
```

---

# 📁 Project Structure

```
SQL-DataWarehouse-Project/

│
├── Data
│   ├── dim_customers.csv
│   ├── dim_products.csv
│   └── fact_sales.csv
│
├── SQL Scripts
│   ├── 1.Database Initialization.sql
│   ├── 2.Database Exploration (EDA).sql
│   ├── 3.Dimension Exploration (EDA).sql
│   ├── 4.Date Exploration (EDA).sql
│   └── 5.Business Analysis.sql
│
└── README.md
```

---

# 🚀 Project Workflow

### Step 1

***Create Database***

- Create PostgreSQL database
- Create schema
- Create dimension tables
- Create fact table

---

### Step 2

***Load Data***

Import CSV files using PostgreSQL COPY command.

---

### Step 3

***Database Exploration***

Explore

- Tables
- Schemas
- Columns
- Metadata

---

### Step 4

***Dimension Exploration***

Analyze

- Customer countries
- Product hierarchy
- Categories
- Subcategories

---

### Step 5

***Date Analysis***

Analyze

- First order date
- Last order date
- Business time span
- Yearly duration
- Monthly duration

---

### Step 6

***Business KPI Analysis***

Calculate important business metrics including

- Total Sales
- Total Quantity Sold
- Average Selling Price
- Number of Orders
- Number of Customers
- Number of Products
- Sales Range
- Customer Statistics

---

# 📈 Sample Business Questions Answered

✔ What is the total revenue generated?

✔ How many products were sold?

✔ What is the average selling price?

✔ How many customers exist?

✔ How many unique orders were placed?

✔ Which countries do customers belong to?

✔ What product categories are available?

✔ What is the business time span covered by the dataset?

✔ What are the minimum and maximum sales recorded?

---

# 💡 SQL Concepts Used

- DDL
- DML
- Aggregations
- GROUP BY
- ORDER BY
- DISTINCT
- COUNT
- SUM
- AVG
- MIN
- MAX
- Date Functions
- AGE()
- EXTRACT()
- INFORMATION_SCHEMA
- PostgreSQL COPY
- Star Schema Design

---

# 📚 Skills Demonstrated

- SQL Programming
- PostgreSQL
- Data Warehousing
- Database Design
- Exploratory Data Analysis
- Business Analytics
- Relational Database Management
- Data Import
- Data Exploration
- Business KPI Reporting

---

# 🎯 Learning Outcomes

Through this project, I gained hands-on experience in:

- Designing a Data Warehouse
- Building Star Schema databases
- Importing structured datasets
- Writing analytical SQL queries
- Performing business-focused EDA
- Generating actionable business insights

---

# 👨‍💻 Author
**Rishav Kumar Mishra**

Aspiring Data Analyst

📧 Email: iamkmr1999@gmail.com

🔗 GitHub: https://github.com/iamkmr19

💼 LinkedIn : https://www.linkedin.com/in/kmrishav19/

Feel free to connect and explore my other analytics projects.