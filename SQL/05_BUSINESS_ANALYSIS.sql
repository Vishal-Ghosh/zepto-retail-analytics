USE zepto_retail_analysis;

-- =====================================================
-- 05_BUSINESS_ANALYSIS.sql
-- Project: Zepto Retail Analytics
-- =====================================================
-- Objective:
-- Translate exploratory findings into business-oriented
-- questions using the available product, pricing, discount,
-- and stock-status data.
--
-- Data limitations:
-- The dataset does not contain transaction history, sales
-- volume, customer demand, profit margins, or historical
-- inventory data. Therefore, the analysis focuses on
-- stock availability, pricing, and discount patterns.
-- =====================================================


-- =====================================================
-- STEP 1: STOCK AVAILABILITY
-- =====================================================
-- Objective:
-- Identify categories with relatively high stock
-- unavailability while accounting for differences
-- in category size.
-- =====================================================


-- Q1. Which categories have the highest out-of-stock rate?

SELECT
    category,
    COUNT(*) AS total_products,
    SUM(
        CASE
            WHEN outOfStock = 1 THEN 1
            ELSE 0
        END
    ) AS out_of_stock_products,
    ROUND(
        (
            SUM(
                CASE
                    WHEN outOfStock = 1 THEN 1
                    ELSE 0
                END
            ) / COUNT(*)
        ) * 100,
        2
    ) AS out_of_stock_percentage
FROM zepto
GROUP BY category
ORDER BY out_of_stock_percentage DESC;

-- Observation:
-- Biscuits has the highest out-of-stock rate at 28.57%,
-- followed by Dairy, Bread & Batter and Beverages at 21.71%.
-- Personal Care and Paan Corner have the lowest rate at 6.10%.
--
-- These results identify categories with relatively higher
-- stock unavailability but do not establish whether additional
-- inventory is required because sales, demand, and historical
-- stock data are not available.



-- =====================================================
-- STEP 2: CUSTOMER SAVINGS
-- =====================================================
-- Objective:
-- Compare categories based on the average absolute
-- monetary savings provided to customers relative to MRP.
-- =====================================================


-- Q2. Which categories provide the highest average
-- absolute customer savings per product?

SELECT
    category,
    ROUND(
        AVG(mrp - discountedSellingPrice),
        2
    ) AS avg_customer_savings
FROM zepto
GROUP BY category
ORDER BY avg_customer_savings DESC;

-- Observation:
-- Meats, Fish & Eggs provides the highest average absolute
-- customer savings at ₹23.19 per product, while Biscuits
-- provides the lowest at ₹6.71.
--
-- This measures the absolute price reduction from MRP.
-- It should not be interpreted as discount effectiveness,
-- revenue impact, or profitability because sales and
-- margin data are not available.



-- =====================================================
-- STEP 3: DISCOUNT LEVELS & STOCK AVAILABILITY
-- =====================================================
-- Objective:
-- Examine whether stock status is associated with
-- different average discount levels.
-- =====================================================


-- Q3. Are out-of-stock products associated with higher
-- or lower average discount percentages?

SELECT
    outOfStock,
    COUNT(*) AS product_count,
    ROUND(
        AVG(discountPercent),
        2
    ) AS avg_discount_percentage
FROM zepto
GROUP BY outOfStock
ORDER BY outOfStock;

-- Observation:
-- In-stock records have an average discount of 7.90%,
-- while out-of-stock records have an average discount
-- of 5.57%.
--
-- This represents a difference of 2.33 percentage points.
--
-- In this dataset, out-of-stock records are associated
-- with lower average discounts than in-stock records.
--
-- This is an association and does not establish that
-- discount levels cause products to go out of stock.
-- Sales history and demand data would be required to
-- investigate such a relationship.



-- =====================================================
-- FINAL BUSINESS INSIGHTS
-- =====================================================
--
-- 1. Stock Availability
--    Biscuits has the highest out-of-stock rate at 28.57%,
--    followed by Dairy, Bread & Batter and Beverages at
--    21.71%.
--
-- 2. Customer Savings
--    Meats, Fish & Eggs provides the highest average
--    absolute customer savings at ₹23.19 per product,
--    while Biscuits provides the lowest at ₹6.71.
--
-- 3. Discount & Stock Availability
--    Out-of-stock records have a lower average discount
--    (5.57%) than in-stock records (7.90%), a difference
--    of 2.33 percentage points.
--    This indicates an association but does not establish
--    causation.



-- =====================================================
-- DATA LIMITATIONS
-- =====================================================
--
-- The dataset does not provide sufficient information to
-- determine:
--
-- - Best-selling products
-- - Revenue
-- - Profit or profit margins
-- - Customer demand
-- - Inventory turnover
-- - Optimal stock levels
-- - Reorder points
-- - Whether discounts cause changes in demand
-- - Whether a product should be restocked
--
-- Additional transaction, sales, cost, and historical
-- inventory data would be required for these analyses.
-- =====================================================