-- =====================================================
-- 02_DATA_CLEANING.sql
-- Project: Zepto Retail Analytics
--
-- Purpose:
-- Validate the imported product data, identify data-quality
-- issues, apply justified corrections, and verify the final
-- dataset before analysis.
--
-- Cleaning principle:
-- Data is only modified when there is sufficient evidence
-- that the value is invalid. Potentially ambiguous records
-- are retained and documented rather than removed.
-- =====================================================

USE zepto_retail_analysis;


-- =====================================================
-- STEP 1: Check for NULL values
-- =====================================================
-- Purpose:
-- Identify missing values across all analytical fields.
--
-- Result:
-- No NULL values were found.
-- =====================================================

SELECT
    SUM(category IS NULL) AS null_category,
    SUM(name IS NULL) AS null_name,
    SUM(mrp IS NULL) AS null_mrp,
    SUM(discountPercent IS NULL) AS null_discount,
    SUM(availableQuantity IS NULL) AS null_available_quantity,
    SUM(discountedSellingPrice IS NULL) AS null_selling_price,
    SUM(weightInGms IS NULL) AS null_weight,
    SUM(outOfStock IS NULL) AS null_stock_status,
    SUM(quantity IS NULL) AS null_quantity
FROM zepto;


-- =====================================================
-- STEP 2: Check for empty text values
-- =====================================================
-- Purpose:
-- Identify blank category or product-name values that
-- would affect grouping and product-level analysis.
--
-- Result:
-- No empty category or product-name values were found.
-- =====================================================

SELECT
    SUM(TRIM(category) = '') AS empty_categories,
    SUM(TRIM(name) = '') AS empty_names
FROM zepto;


-- =====================================================
-- STEP 3: Check for exact duplicate records
-- =====================================================
-- Purpose:
-- Identify records that are identical across all
-- analytical fields.
--
-- Important:
-- The same product appearing under different categories
-- is not automatically considered a duplicate. Such records
-- are retained because category overlap may reflect how the
-- source dataset is structured.
-- =====================================================

SELECT
    category,
    name,
    mrp,
    discountPercent,
    availableQuantity,
    discountedSellingPrice,
    weightInGms,
    outOfStock,
    quantity,
    COUNT(*) AS duplicate_count
FROM zepto
GROUP BY
    category,
    name,
    mrp,
    discountPercent,
    availableQuantity,
    discountedSellingPrice,
    weightInGms,
    outOfStock,
    quantity
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;


-- =====================================================
-- STEP 4: Check for invalid MRP values
-- =====================================================
-- A product with MRP <= 0 cannot be meaningfully used
-- in pricing or discount analysis.
-- =====================================================

SELECT
    COUNT(*) AS invalid_mrp_records
FROM zepto
WHERE mrp <= 0;


-- =====================================================
-- STEP 5: Inspect invalid MRP records
-- =====================================================
-- The identified record was:
-- Cherry Blossom Liquid Shoe Polish Neutral
-- MRP = 0
-- Selling Price = 0
-- Discount = 0
--
-- This record was determined to be invalid for pricing
-- analysis and is therefore removed.
-- =====================================================

SELECT
    sku_id,
    name,
    category,
    mrp,
    discountedSellingPrice,
    discountPercent,
    outOfStock
FROM zepto
WHERE mrp <= 0;


-- =====================================================
-- STEP 6: Remove invalid MRP records
-- =====================================================

DELETE FROM zepto
WHERE mrp <= 0;


-- =====================================================
-- STEP 7: Verify record count after cleaning
-- =====================================================
-- Original records: 3,732
-- Invalid MRP records removed: 1
-- Expected final records: 3,731
-- =====================================================

SELECT
    COUNT(*) AS total_records
FROM zepto;


-- =====================================================
-- STEP 8: Validate MRP and selling-price relationship
-- =====================================================
-- A discounted selling price should not exceed MRP.
--
-- Result:
-- No invalid price relationships were found.
-- =====================================================

SELECT
    COUNT(*) AS invalid_price_relationships
FROM zepto
WHERE discountedSellingPrice > mrp;


-- =====================================================
-- STEP 9: Validate discount percentage
-- =====================================================
-- Valid discount percentages should fall between 0% and 100%.
--
-- Result:
-- No invalid discount values were found.
-- =====================================================

SELECT
    COUNT(*) AS invalid_discount_records
FROM zepto
WHERE discountPercent < 0
   OR discountPercent > 100;


-- =====================================================
-- STEP 10: Validate product quantity
-- =====================================================
-- Negative physical quantities are invalid.
--
-- Result:
-- No negative quantity values were found.
-- =====================================================

SELECT
    COUNT(*) AS invalid_quantity_records
FROM zepto
WHERE quantity < 0;


-- =====================================================
-- STEP 11: Validate product weight
-- =====================================================
-- Negative weights are invalid.
--
-- Result:
-- No negative weight values were found.
-- =====================================================

SELECT
    COUNT(*) AS invalid_weight_records
FROM zepto
WHERE weightInGms < 0;


-- =====================================================
-- STEP 12: Identify zero-weight records
-- =====================================================
-- Zero weight is treated as a data-quality flag rather than
-- an automatic deletion criterion.
--
-- Four records were identified. These records also have
-- quantity = 0. They were retained because the dataset does
-- not provide sufficient evidence to determine whether these
-- values represent missing pack-size information or a valid
-- source-data encoding.
-- =====================================================

SELECT
    COUNT(*) AS zero_weight_records
FROM zepto
WHERE weightInGms = 0;


-- =====================================================
-- STEP 13: Validate available quantity
-- =====================================================
-- Negative availability values would be invalid.
--
-- Result:
-- No negative availableQuantity values were found.
-- =====================================================

SELECT
    COUNT(*) AS invalid_available_quantity
FROM zepto
WHERE availableQuantity < 0;


-- =====================================================
-- STEP 14: Final record-count verification
-- =====================================================
-- Confirms the final dataset is ready for transformation
-- and analysis.
--
-- Expected final record count: 3,731
-- =====================================================

SELECT
    COUNT(*) AS final_record_count
FROM zepto;