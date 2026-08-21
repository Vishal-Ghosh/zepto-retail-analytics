-- =====================================================
-- 01_DATABASE_SETUP.sql
-- Project: Zepto Retail Analytics
-- Purpose: Database creation, raw-data import and
--          initial data-type conversion
-- =====================================================


-- =====================================================
-- STEP 1: Create and select database
-- =====================================================

CREATE DATABASE IF NOT EXISTS zepto_retail_analysis;

USE zepto_retail_analysis;


-- =====================================================
-- STEP 2: Create staging table
--
-- The staging table mirrors the raw CSV.
-- outOfStock is stored as VARCHAR because the raw CSV
-- contains TRUE/FALSE text values.
-- =====================================================

DROP TABLE IF EXISTS zepto_staging;

CREATE TABLE zepto_staging (
    category VARCHAR(120),
    name VARCHAR(150),
    mrp DECIMAL(8,2),
    discountPercent DECIMAL(5,2),
    availableQuantity INT,
    discountedSellingPrice DECIMAL(8,2),
    weightInGms INT,
    outOfStock VARCHAR(5),
    quantity INT
);


-- =====================================================
-- STEP 3: Import raw CSV
--
-- LOAD DATA LOCAL INFILE is used for fast bulk loading.
-- The CSV is expected at Data/zepto_v2.csv relative to the project folder.
-- =====================================================

LOAD DATA LOCAL INFILE
'Data/zepto_v2.csv'
INTO TABLE zepto_staging
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    category,
    name,
    mrp,
    discountPercent,
    availableQuantity,
    discountedSellingPrice,
    weightInGms,
    outOfStock,
    quantity
);


-- =====================================================
-- STEP 4: Verify raw import
-- Expected:
-- Total records = 3,732
-- TRUE = 453
-- FALSE = 3,279
-- =====================================================

SELECT
    COUNT(*) AS total_records,
    SUM(outOfStock = 'TRUE') AS true_count,
    SUM(outOfStock = 'FALSE') AS false_count
FROM zepto_staging;


-- =====================================================
-- STEP 5: Create final analysis table
--
-- outOfStock is defined as BOOLEAN.
-- In MySQL, BOOLEAN is represented internally as
-- TINYINT(1), so results may display as 0/1.
-- =====================================================

DROP TABLE IF EXISTS zepto;

CREATE TABLE zepto (
    sku_id INT AUTO_INCREMENT PRIMARY KEY,
    category VARCHAR(120),
    name VARCHAR(150),
    mrp DECIMAL(8,2),
    discountPercent DECIMAL(5,2),
    availableQuantity INT,
    discountedSellingPrice DECIMAL(8,2),
    weightInGms INT,
    outOfStock BOOLEAN,
    quantity INT
);


-- =====================================================
-- STEP 6: Transfer data from staging to final table
--
-- Convert the raw TRUE/FALSE text values into actual
-- Boolean values during the transfer.
-- =====================================================

INSERT INTO zepto (
    category,
    name,
    mrp,
    discountPercent,
    availableQuantity,
    discountedSellingPrice,
    weightInGms,
    outOfStock,
    quantity
)
SELECT
    category,
    name,
    mrp,
    discountPercent,
    availableQuantity,
    discountedSellingPrice,
    weightInGms,
    CASE
        WHEN UPPER(TRIM(outOfStock)) = 'TRUE' THEN TRUE
        WHEN UPPER(TRIM(outOfStock)) = 'FALSE' THEN FALSE
        ELSE NULL
    END AS outOfStock,
    quantity
FROM zepto_staging;


-- =====================================================
-- STEP 7: Verify final table
--
-- Expected:
-- Total records = 3,732
-- Out of stock = 453
-- In stock = 3,279
-- NULL stock status = 0
-- =====================================================

SELECT
    COUNT(*) AS total_records,
    SUM(outOfStock = 1) AS out_of_stock,
    SUM(outOfStock = 0) AS in_stock,
    SUM(outOfStock IS NULL) AS null_status
FROM zepto;