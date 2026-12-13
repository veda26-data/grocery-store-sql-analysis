-- ============================================================================
-- GROCERY STORE SALES & OPERATIONS ANALYSIS
-- File 1: Database Schema Setup & Data Cleaning
-- ============================================================================

CREATE DATABASE IF NOT EXISTS grocery_store_management;
USE grocery_store_management;

-- ----------------------------------------------------------------------------
-- 1. TABLE DEFINITIONS
-- ----------------------------------------------------------------------------

-- 1.1 Supplier Table
CREATE TABLE IF NOT EXISTS supplier (
    sup_id TINYINT AUTO_INCREMENT PRIMARY KEY,
    sup_name VARCHAR(255),
    address TEXT
);

-- 1.2 Categories Table
CREATE TABLE IF NOT EXISTS categories (
    cat_id TINYINT AUTO_INCREMENT PRIMARY KEY,
    cat_name VARCHAR(255)
);

-- 1.3 Employees Table
CREATE TABLE IF NOT EXISTS employees (
    emp_id TINYINT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(255),
    hire_date VARCHAR(255)
);

-- 1.4 Customers Table
CREATE TABLE IF NOT EXISTS customers (
    cust_id SMALLINT AUTO_INCREMENT PRIMARY KEY,
    cust_name VARCHAR(255),
    address TEXT
);

-- 1.5 Products Table
CREATE TABLE IF NOT EXISTS products (
    prod_id TINYINT AUTO_INCREMENT PRIMARY KEY,
    prod_name VARCHAR(255),
    sup_id TINYINT,
    cat_id TINYINT,
    price DECIMAL(10,2),
    FOREIGN KEY (sup_id) REFERENCES supplier(sup_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (cat_id) REFERENCES categories(cat_id)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- 1.6 Orders Table
CREATE TABLE IF NOT EXISTS orders (
    ord_id SMALLINT AUTO_INCREMENT PRIMARY KEY,
    cust_id SMALLINT,
    emp_id TINYINT,
    order_date VARCHAR(255),
    FOREIGN KEY (cust_id) REFERENCES customers(cust_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- 1.7 Order Details Table (Junction Table)
CREATE TABLE IF NOT EXISTS order_details (
    ord_detID SMALLINT AUTO_INCREMENT PRIMARY KEY,
    ord_id SMALLINT,
    prod_id TINYINT,
    quantity TINYINT,
    each_price DECIMAL(10,2),
    total_price DECIMAL(10,2),
    FOREIGN KEY (ord_id) REFERENCES orders(ord_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (prod_id) REFERENCES products(prod_id)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- ----------------------------------------------------------------------------
-- 2. DATA CLEANING: STANDARDIZING MIXED ORDER DATE FORMATS
-- Note: Raw order_date values contained mixed DD/MM/YYYY and MM/DD/YYYY strings.
-- ----------------------------------------------------------------------------

-- Preview date conversion before updating
SELECT 
    ord_id,
    order_date AS original_text,
    CASE 
        WHEN CAST(SUBSTRING_INDEX(order_date, '/', 1) AS UNSIGNED) > 12 
            THEN STR_TO_DATE(order_date, '%d/%m/%Y')
        WHEN CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(order_date, '/', 2), '/', -1) AS UNSIGNED) > 12 
            THEN STR_TO_DATE(order_date, '%m/%d/%Y')
        ELSE STR_TO_DATE(order_date, '%d/%m/%Y')
    END AS converted_date
FROM orders;

-- Apply standardized date formatting and convert column type to DATETIME
SET SQL_SAFE_UPDATES = 0;

UPDATE orders
SET order_date = CASE 
    WHEN CAST(SUBSTRING_INDEX(order_date, '/', 1) AS UNSIGNED) > 12 
        THEN STR_TO_DATE(order_date, '%d/%m/%Y')
    WHEN CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(order_date, '/', 2), '/', -1) AS UNSIGNED) > 12 
        THEN STR_TO_DATE(order_date, '%m/%d/%Y')
    ELSE STR_TO_DATE(order_date, '%d/%m/%Y')
END;

ALTER TABLE orders 
MODIFY COLUMN order_date DATETIME;

SET SQL_SAFE_UPDATES = 1;
