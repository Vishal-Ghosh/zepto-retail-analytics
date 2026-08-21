USE zepto_retail_analysis;

-- =====================================================
-- 04_EDA.sql
-- Project: Zepto Retail Analytics
-- =====================================================
-- Objective:
-- Explore the cleaned and transformed dataset to understand
-- product distribution, pricing, discounts, category overlap,
-- and stock availability.
--
-- Execution order:
-- Run after 03_DATA_TRANSFORMATION.sql.
--
-- Analysis structure:
-- Question → Query → Observation
-- =====================================================


-- =====================================================
-- STEP 1: DATASET OVERVIEW
-- =====================================================
-- Objective:
-- Understand the overall size and basic structure
-- of the dataset.
-- =====================================================


-- Q1. What is the total number of products?

SELECT
    COUNT(*) AS total_products
FROM zepto;

-- Observation:
-- The dataset contains 3,731 product records.


-- Q2. How many unique product categories are available?

SELECT
    COUNT(DISTINCT category) AS total_categories
FROM zepto;

-- Observation:
-- The dataset contains 14 unique product categories.


-- Q3. How many products are currently in stock?

SELECT
    COUNT(*) AS products_in_stock
FROM zepto
WHERE outOfStock = 0;

-- Observation:
-- 3,278 product records are currently marked as in stock.


-- Q4. How many products are currently out of stock?

SELECT
    COUNT(*) AS products_out_of_stock
FROM zepto
WHERE outOfStock = 1;

-- Observation:
-- 453 product records are currently marked as out of stock.


-- =====================================================
-- STEP 2: CATEGORY ANALYSIS
-- =====================================================
-- Objective:
-- Understand how products are distributed across
-- different categories.
-- =====================================================


-- Q5. How many products belong to each category?

SELECT
    category,
    COUNT(*) AS total_products
FROM zepto
GROUP BY category
ORDER BY total_products DESC;

-- Observation:
-- Cooking Essentials and Munchies have the largest
-- product assortments, with 514 records each.
-- Meats, Fish & Eggs has the smallest assortment,
-- with 63 records.
-- Several categories have identical product counts.


-- =====================================================
-- STEP 3: PRICING ANALYSIS
-- =====================================================
-- Objective:
-- Understand product pricing using MRP and actual
-- discounted selling price.
-- =====================================================


-- Q6. What are the minimum, maximum, and average
-- product prices (MRP)?

SELECT
    MIN(mrp) AS min_mrp,
    ROUND(AVG(mrp), 2) AS avg_mrp,
    MAX(mrp) AS max_mrp
FROM zepto;

-- Observation:
-- MRP ranges from ₹10.00 to ₹2,600.00,
-- with an average MRP of ₹156.84.


-- Q7. Which are the 10 most expensive products
-- based on MRP?

SELECT
    name,
    category,
    mrp
FROM zepto
ORDER BY mrp DESC
LIMIT 10;

-- Observation:
-- Borges Extra Light Olive Oil Bottle has the highest
-- MRP at ₹2,600.
-- Several high-priced products appear under both
-- Cooking Essentials and Munchies.


-- Q8. What are the 10 most expensive products
-- based on actual selling price?

SELECT
    name,
    category,
    discountedSellingPrice
FROM zepto
ORDER BY discountedSellingPrice DESC
LIMIT 10;

-- Observation:
-- Borges Extra Light Olive Oil Bottle has the highest
-- actual selling price at ₹1,399.
-- The highest-selling-price records are concentrated
-- mainly among cooking-oil and ghee products.


-- Q9. What is the average actual selling price and
-- number of products in each category?

SELECT
    category,
    COUNT(*) AS total_products,
    ROUND(AVG(discountedSellingPrice), 2) AS avg_selling_price
FROM zepto
GROUP BY category
ORDER BY avg_selling_price DESC;

-- Observation:
-- Personal Care and Paan Corner have the highest average
-- selling price at ₹189.74.
-- Fruits & Vegetables has the lowest average selling price
-- at ₹39.84.
-- Several categories have identical average selling prices.


-- Q10. Do Personal Care and Paan Corner contain
-- overlapping products?

SELECT
    name,
    COUNT(*) AS occurrence_count,
    COUNT(DISTINCT category) AS category_count
FROM zepto
WHERE category IN ('Personal Care', 'Paan Corner')
GROUP BY name
HAVING COUNT(DISTINCT category) = 2
ORDER BY occurrence_count DESC, name;

-- Observation:
-- Many product names appear multiple times across
-- Personal Care and Paan Corner.
-- Most repeated names occur twice, while some occur
-- four or six times.
-- Repeated product names were retained because the
-- records may represent different SKUs, variants,
-- or category assignments.


-- Example investigation: Listerine Fresh Burst Mouthwash

SELECT
    sku_id,
    category,
    name,
    mrp,
    discountPercent,
    discountedSellingPrice,
    weightInGms,
    outOfStock,
    quantity
FROM zepto
WHERE name = 'Listerine Fresh Burst Mouthwash'
  AND category IN ('Personal Care', 'Paan Corner');

-- Observation:
-- Listerine Fresh Burst Mouthwash appears in four records
-- across Personal Care and Paan Corner, representing two
-- price/size variants in each category.
-- This demonstrates why repeated product names should not
-- automatically be treated as duplicate records.


-- =====================================================
-- STEP 4: DISCOUNT ANALYSIS
-- =====================================================
-- Objective:
-- Understand the overall discount structure and identify
-- categories and products with higher discounts.
-- =====================================================


-- Q11. What is the average discount percentage
-- across all products?

SELECT
    ROUND(AVG(discountPercent), 2) AS avg_discount_percentage
FROM zepto;

-- Observation:
-- The average discount across all products is 7.62%.


-- Q12. What is the average discount percentage
-- for each category?

SELECT
    category,
    ROUND(AVG(discountPercent), 2) AS avg_discount_percentage
FROM zepto
GROUP BY category
ORDER BY avg_discount_percentage DESC;

-- Observation:
-- Fruits & Vegetables has the highest average discount
-- at 15.46%, while Home & Cleaning has the lowest
-- at 5.70%.
-- Discount levels vary considerably across categories.


-- Q13. Which products offer the highest
-- discount percentages?

SELECT
    name,
    category,
    discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;

-- Observation:
-- The highest observed discount is 51%, offered by three
-- Dukes Waffy wafer products in the Biscuits category.
-- Several additional products offer discounts of 50%.


-- =====================================================
-- STEP 5: STOCK AVAILABILITY ANALYSIS
-- =====================================================
-- Objective:
-- Understand the distribution of products currently
-- marked as out of stock.
-- =====================================================


-- Q14. How many products are out of stock in each category?

SELECT
    category,
    COUNT(*) AS out_of_stock_products
FROM zepto
WHERE outOfStock = 1
GROUP BY category
ORDER BY out_of_stock_products DESC;

-- Observation:
-- Cooking Essentials and Munchies have the highest
-- number of out-of-stock records, with 64 each.
-- Fruits & Vegetables has the fewest, with 6 records.
-- These are counts and do not represent category-level
-- stockout rates.


-- Q15. What percentage of products are out of stock?

SELECT
    ROUND(
        (
            (SELECT COUNT(*)
             FROM zepto
             WHERE outOfStock = 1)
            / COUNT(*)
        ) * 100,
        2
    ) AS out_of_stock_percentage
FROM zepto;

-- Observation:
-- 12.14% of the product records are currently marked
-- as out of stock.


-- =====================================================
-- STEP 6: AVAILABILITY-LEVEL ANALYSIS
-- =====================================================
-- Objective:
-- Understand the distribution of availableQuantity
-- values before using the field for further analysis.
-- =====================================================


-- Q16. What are the available quantity values and
-- how many products have each value?

SELECT
    availableQuantity,
    COUNT(*) AS product_count
FROM zepto
GROUP BY availableQuantity
ORDER BY product_count DESC;

-- Observation:
-- availableQuantity values range from 0 to 6.
-- A value of 6 occurs most frequently, with 1,620 records.
-- A value of 0 occurs in 453 records.
-- The query describes the distribution of the field but
-- does not establish whether these values represent
-- physical inventory units or another availability measure.