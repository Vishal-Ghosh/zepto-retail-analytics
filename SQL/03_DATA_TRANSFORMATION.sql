USE zepto_retail_analysis;

-- =====================================================
-- 03_DATA_TRANSFORMATION.sql
-- Project: Zepto Retail Analytics
-- =====================================================
-- Objective:
-- Transform validated data into a consistent format that
-- is easier to analyze and interpret.
--
-- Execution order:
-- Run this file after 02_DATA_CLEANING.sql and before
-- 04_EDA.sql.
--
-- Workflow:
-- Inspect -> Transform -> Verify
--
-- Important:
-- The UPDATE statements modify the table directly.
-- Run this file only once on the cleaned dataset.
-- =====================================================


-- =====================================================
-- STEP 1: Convert Prices from Paise to Rupees
-- =====================================================
-- Objective:
-- Convert MRP and discounted selling price from paise
-- to rupees for easier interpretation and analysis.
--
-- Initial inspection showed values such as MRP = 2500 and
-- discountedSellingPrice = 2100, corresponding to ₹25.00
-- and ₹21.00 respectively.
-- =====================================================

-- 1.1 Inspect

SELECT
    name,
    mrp,
    discountedSellingPrice
FROM zepto
LIMIT 5;


-- 1.2 Transform

UPDATE zepto
SET
    mrp = mrp / 100,
    discountedSellingPrice = discountedSellingPrice / 100;


-- 1.3 Verify

SELECT
    name,
    mrp,
    discountedSellingPrice
FROM zepto
LIMIT 5;


-- =====================================================
-- STEP 2: Standardize Product Names
-- =====================================================
-- Objective:
-- Identify and remove unnecessary leading/trailing
-- whitespace from product names.
--
-- Category values are checked at the same time.
-- =====================================================

-- 2.1 Inspect

SELECT
    SUM(
        CASE
            WHEN name <> TRIM(name) THEN 1
            ELSE 0
        END
    ) AS name_with_whitespace_count,

    SUM(
        CASE
            WHEN category <> TRIM(category) THEN 1
            ELSE 0
        END
    ) AS category_with_whitespace_count
FROM zepto;


-- Observation:
-- 295 product names contained leading/trailing whitespace.
-- No category values contained surrounding whitespace.


-- 2.2 Transform

UPDATE zepto
SET name = TRIM(name);


-- 2.3 Verify

SELECT
    SUM(
        CASE
            WHEN name <> TRIM(name) THEN 1
            ELSE 0
        END
    ) AS name_with_whitespace_count
FROM zepto;

-- Expected result:
-- 0


-- =====================================================
-- STEP 3: Remove Surrounding Quotation Marks
-- =====================================================
-- Objective:
-- Identify and remove surrounding quotation marks from
-- product names when they are part of the stored text.
--
-- Category values are also checked to confirm that the
-- same formatting issue is not present there.
-- =====================================================

-- 3.1 Inspect category formatting

SELECT
    SUM(
        CASE
            WHEN category LIKE '"%'
              OR category LIKE '%"'
            THEN 1
            ELSE 0
        END
    ) AS category_with_quotes_count
FROM zepto;

-- Observation:
-- No category values contained surrounding quotation marks,
-- so the category column was left unchanged.


-- 3.2 Inspect product-name formatting

SELECT
    SUM(
        CASE
            WHEN name LIKE '"%'
              OR name LIKE '%"'
            THEN 1
            ELSE 0
        END
    ) AS name_with_quotes_count
FROM zepto;

-- Observation:
-- 6 product names contained surrounding quotation marks.


-- 3.3 Transform

UPDATE zepto
SET name = TRIM(BOTH '"' FROM name)
WHERE name LIKE '"%'
   OR name LIKE '%"';


-- 3.4 Verify

SELECT
    COUNT(*) AS names_with_surrounding_quotes
FROM zepto
WHERE name LIKE '"%'
   OR name LIKE '%"';

-- Expected result:
-- 0
