# 🛒 Grocery Store Sales, Customer & Operations Analysis (SQL)


## 📌 Project Overview

An end-to-end relational database and business intelligence project built in MySQL using the grocery_store_management database. Designed across 7 normalized tables, this project cleans raw transactional data and answers 21 business questions spanning customer retention, product profitability, time-series order trends, supplier contributions, employee performance, and pricing consistency.

## 🗂️ Database Architecture & Dataset Summary

The relational schema enforces data integrity using AUTO_INCREMENT primary keys and ON UPDATE CASCADE / ON DELETE CASCADE foreign key constraints:

Table Name	Type	Records	Description
supplier
	Dimension	5	Vendor IDs, names, and state locations across India
categories
	Dimension	5	Product classifications (Grains & Cereals, Dairy Products, Snacks & Confectioneries, Personal Care, Household)
employees
	Dimension	10	Staff IDs, names, and hire dates
customers
	Dimension	200	Customer IDs, names, and city/state addresses
products
	Catalog	50	Product catalog linked to supplier and categories with catalog pricing
orders
	Fact	300	Order headers linking customers, employees, and 2022 order timestamps
order_details
	Junction / Fact	600	Line-item quantities, sold unit prices (each_price), and line totals


## Entity-Relationship (ER) Diagram
![Alt text](ERdiagram.jpg)

## 🧹 Data Cleaning & Preparation (01_schema_and_data_cleaning.sql)

• Mixed Date Format Standardization: Resolved inconsistent VARCHAR values in orders.order_date containing mixed DD/MM/YYYY and MM/DD/YYYY formats using conditional CASE logic and STR_TO_DATE(), then converted the column to DATETIME for accurate time-series analysis.
• Null & Zero-Activity Handling: Implemented LEFT JOIN, COALESCE(), and NULLIF() across product, supplier, and employee queries to prevent division-by-zero errors and ensure zero-order entities are accurately reported.

## 🔍 Business Questions & Analytical Scope (02_analytical_queries.sql)


1. Customer Insights

• Unique active customer count (162 active buyers out of 200 registered customers)
• Top ordering customers ranked via DENSE_RANK() inside a CTE
• Total spend and Average Order Value (AOV) per customer
• Top 5 revenue-generating customers

2. Product Performance

• Product distribution and average catalog price across the 5 categories
• Top 5 best-selling products by unit volume
• Total revenue generated per product and across category–supplier combinations

3. Sales & Order Trends

• Total order volume (300 orders across 600 line items) and overall Average Order Value ($2,153.63)
• Top 5 peak ordering dates
• Monthly order volume and revenue trajectory (DATE_FORMAT)
• Weekday vs. Weekend ordering behavior (DAYOFWEEK)

4. Supplier Contribution

• Total supplier count (5) and top suppliers by product catalog size (DENSE_RANK())
• Average product pricing per supplier
• Total revenue and percentage revenue share by supplier

5. Employee Performance

• Active staff count (10 of 10 employees active) vs. total roster
• Order volume, total sales value, and AOV handled per employee

6. Order Details & Pricing Analysis

• Line-item revenue scaling across order quantities
• Average quantity ordered per product
• Variance audit comparing catalog price (products.price) against actual sold unit price (order_details.each_price)

## 📊 Key Findings & Business Recommendations

• Revenue & Order Value: Across 300 orders (600 line items), the store generated $551,329.93 in total revenue with an Average Order Value (AOV) of $2,153.63 (an average of ~2 line items per order). Recommendation: Introduce bundle discounts on multi-item orders to push average basket size above 2 items per order.
• Customer Engagement & Retention: Out of 200 registered customers, 162 (81.0%) placed at least one order in 2022. Jyotika (Customer ID #165) led all buyers with 6 orders, followed closely by repeat buyers Chetan Rao (#3), Deepa Reddy (#61), Eshwar Shetty (#128), and Isha Rao (#145) at 5 orders each. Recommendation: Launch a repeat-buyer loyalty tier targeting the 38 inactive registered customers and rewarding top-frequency buyers.
• Catalog & Supplier Concentration: Aarya (Supplier #3) supplies the largest share of the catalog with 18 of the 50 products (36.0%), while Grains & Cereals (15 SKUs) and Snacks & Confectioneries (15 SKUs) make up 60% of total product offerings. Recommendation: Maintain safety stock on Supplier #3's core Grains and Snacks SKUs while diversifying vendor sourcing.
• Staff Workload Distribution: All 10 employees actively processed orders in 2022, led by Aditya Singh (#2) with 38 orders, Diya Sharma (#8) with 35 orders, and Arjun Kumar (#9) with 34 orders. Recommendation: Use top-performing staff workflows as benchmarks for shift scheduling during peak months.
• Order Volume & Seasonality: Order activity peaked in January (31 orders) and March (29 orders), with August 10, 2022 recording the highest single-day order volume. Recommendation: Align promotional campaigns and inventory restocking ahead of Q1 and mid-year demand spikes.

## 🛠️ SQL Skills & Techniques Demonstrated

• DDL & Constraints: CREATE DATABASE, CREATE TABLE, PRIMARY KEY, FOREIGN KEY, CASCADE, ALTER TABLE
• Joins & Subqueries: INNER JOIN, LEFT JOIN, scalar subqueries
• Advanced SQL: Common Table Expressions (CTEs), Window Functions (DENSE_RANK() OVER(...))
• Functions & Aggregations: STR_TO_DATE(), SUBSTRING_INDEX(), DATE_FORMAT(), DAYOFWEEK(), COALESCE(), NULLIF(), CASE WHEN

## 📁 Repository Structure

| File / Folder | Description |
| :--- | :--- |
| **`data/`** | Raw CSV datasets (`categories.csv`, `customers.csv`, `employees.csv`, `order_details.csv`, `orders.csv`, `products.csv`, `supplier.csv`) |
| **`01_schema_and_data_cleaning.sql`** | Database schema DDL and mixed-date `DATETIME` standardization |
| **`02_analytical_queries.sql`** | 21 business intelligence queries across 6 analytical areas |
| **`er_diagram.png`** | MySQL Workbench Entity-Relationship (ER) diagram screenshot |
| **`README.md`** | Project documentation, methodology, and key findings |


## 🚀 How to Run This Project

1. Open MySQL Workbench (or any MySQL 8.0+ client).
2. Execute 01_schema_and_data_cleaning.sql to create the grocery_store_management database and tables.
3. Import the 7 CSV files from the data/ folder into their corresponding tables, then run the UPDATE and ALTER TABLE block in 01_schema_and_data_cleaning.sql to standardize order_date to DATETIME.
4. Run 02_analytical_queries.sql section by section to reproduce all business insights.
