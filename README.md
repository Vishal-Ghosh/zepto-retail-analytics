# Zepto Retail Analytics

> **End-to-end SQL retail analytics project using MySQL to analyze product assortment, pricing, discounts, and stock availability.**

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Data%20Analysis-orange?style=for-the-badge)
![Retail Analytics](https://img.shields.io/badge/Domain-Retail%20Analytics-2E8B57?style=for-the-badge)

---

## 📌 Project Overview

This project analyzes a Zepto retail inventory dataset to understand **product assortment, pricing behavior, discount patterns, and stock availability**.

The project follows an end-to-end SQL analytics workflow:

**Data Import → Data Cleaning → Data Transformation → Exploratory Data Analysis → Business Analysis**

Rather than treating the dataset as a collection of isolated SQL exercises, the project documents the reasoning behind the data preparation and analysis, including data-quality checks, transformation decisions, business interpretation, and analytical limitations.

---

## 🎯 Business Objectives

The analysis focuses on the following questions:

- How large and diverse is the product catalog?
- How are products distributed across categories?
- What is the overall pricing structure?
- Which products have the highest MRP and selling prices?
- Which categories have higher average discounts?
- Which categories have the highest out-of-stock rates?
- How much absolute price savings do customers receive?
- Are discount levels associated with stock availability?
- Do repeated product names necessarily represent duplicate records?

---

## 🗂️ Dataset

**Source:** [Zepto Inventory Dataset — Kaggle](https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset)

The dataset contains product-level information including:

- Product category
- Product name
- MRP
- Discount percentage
- Discounted selling price
- Available quantity
- Stock status
- Product weight
- Product quantity

The original dataset contains both `zepto_v1.xlsx` and `zepto_v2.csv`. The **CSV version is used as the primary analytical source** in this project.

### Data Source & Attribution

The dataset was obtained from Kaggle and is not claimed as original data collection by this project.

Reference project/tutorial used for learning and project structure:

[Amlan Mohanty's Zepto SQL Data Analysis Project](https://github.com/amlanmohanty1/zepto-SQL-data-analysis-project)

This repository represents my own implementation, restructuring, data-validation decisions, SQL workflow, observations, and business analysis using **MySQL**.

---

## 🛠️ Tools & Technologies

| Technology | Purpose |
|---|---|
| **MySQL** | Database creation, data preparation, and analysis |
| **SQL** | Cleaning, transformation, EDA, aggregation, and business analysis |
| **CSV / Excel** | Source dataset |
| **Git & GitHub** | Version control and portfolio presentation |

---

## 🔄 Project Workflow

```text
Raw Dataset
    │
    ▼
01. Data Import & Staging
    │
    ▼
02. Data Cleaning & Validation
    │
    ▼
03. Data Transformation
    │
    ▼
04. Exploratory Data Analysis
    │
    ▼
05. Business Analysis
    │
    ▼
Business Insights + Data Limitations
```

---

# 📂 Repository Structure

```text
Zepto-Retail-Analytics/
│
├── README.md
│
├── Data/
│   ├── zepto_v1.xlsx
│   └── zepto_v2.csv
│
└── SQL/
    ├── 01_DATA_IMPORT.sql
    ├── 02_DATA_CLEANING.sql
    ├── 03_DATA_TRANSFORMATION.sql
    ├── 04_EDA.sql
    └── 05_BUSINESS_ANALYSIS.sql
```

---

# 🧹 Data Preparation

The data preparation process is separated into dedicated SQL files so that each stage can be inspected and reproduced independently.

### `01_DATA_IMPORT.sql`

Handles the initial database setup and import process:

- Creates the project database
- Creates the staging table
- Imports the CSV dataset
- Validates the imported records
- Creates the final analytical table
- Converts the raw stock-status field into a Boolean representation

### `02_DATA_CLEANING.sql`

Performs data-quality validation for:

- NULL values
- Empty text values
- Exact duplicate records
- Invalid MRP values
- Invalid price relationships
- Invalid discount percentages
- Invalid quantity values
- Invalid weight values
- Invalid available-quantity values

An invalid record with an MRP of **₹0.00** was identified and removed.

### `03_DATA_TRANSFORMATION.sql`

Standardizes the validated dataset by:

- Converting MRP and selling prices from paise to rupees
- Removing unnecessary leading/trailing whitespace from product names
- Checking category formatting
- Removing unwanted surrounding quotation marks from product names
- Verifying each transformation

The transformation process follows an explicit:

**Inspect → Transform → Verify**

workflow.

---

# 🔎 Exploratory Data Analysis

`04_EDA.sql` examines the structure and behavior of the cleaned dataset.

### Dataset & Category Analysis

- Total product records
- Number of unique categories
- In-stock vs. out-of-stock records
- Product distribution by category

### Pricing Analysis

- Minimum, average, and maximum MRP
- Highest-priced products
- Highest actual selling prices
- Average selling price by category

### Product Overlap

Repeated product names are investigated to determine whether they represent:

- Different SKUs
- Different product variants
- Different pack/size configurations
- Multiple category assignments

This prevents valid records from being incorrectly removed as duplicates.

### Discount Analysis

- Overall average discount
- Average discount by category
- Highest individual discounts

### Stock Availability

- Out-of-stock products by category
- Overall out-of-stock percentage
- Available-quantity distribution

---

# 💼 Business Analysis

`05_BUSINESS_ANALYSIS.sql` converts the exploratory findings into focused business questions.

### 1. Stock Availability

**Question:** Which categories have the highest out-of-stock rates?

The analysis compares the number of out-of-stock records with total records within each category, allowing categories of different sizes to be compared more fairly.

### 2. Customer Savings

**Question:** Which categories provide the highest average absolute customer savings?

Customer savings are calculated as:

```text
MRP − Discounted Selling Price
```

This measures the absolute monetary reduction from MRP.

### 3. Discount & Stock Availability

**Question:** Are out-of-stock products associated with higher or lower average discounts?

The analysis compares average discount percentages between in-stock and out-of-stock records.

The result is treated as an **association rather than causation** because the dataset does not contain sufficient sales, demand, or historical inventory information.

---

# 📊 Key Findings

## Dataset Overview

| Metric | Result |
|---|---:|
| Product records | **3,731** |
| Unique categories | **14** |
| In-stock records | **3,278** |
| Out-of-stock records | **453** |
| Overall out-of-stock rate | **12.14%** |

---

## 🗂️ Category Distribution

The largest product assortments are:

| Category | Product Records |
|---|---:|
| Cooking Essentials | **514** |
| Munchies | **514** |
| Meats, Fish & Eggs | **63** |

Cooking Essentials and Munchies have the largest representation, while Meats, Fish & Eggs has the smallest.

---

## 💰 Pricing

| Pricing Metric | Result |
|---|---:|
| Minimum MRP | **₹10.00** |
| Average MRP | **₹156.84** |
| Maximum MRP | **₹2,600.00** |
| Highest selling price | **₹1,399.00** |

The highest observed MRP is:

**Borges Extra Light Olive Oil Bottle — ₹2,600**

The highest observed actual selling price is:

**Borges Extra Light Olive Oil Bottle — ₹1,399**

---

## 🏷️ Discounts

The overall average discount is:

### **7.62%**

| Metric | Result |
|---|---:|
| Highest category average discount | **15.46% — Fruits & Vegetables** |
| Lowest category average discount | **5.70% — Home & Cleaning** |
| Highest individual discount | **51%** |

---

## 📦 Stock Availability

The categories with the highest out-of-stock rates are:

| Category | Out-of-Stock Rate |
|---|---:|
| Biscuits | **28.57%** |
| Dairy, Bread & Batter | **21.71%** |
| Beverages | **21.71%** |

The lowest observed category rates are:

| Category | Out-of-Stock Rate |
|---|---:|
| Personal Care | **6.10%** |
| Paan Corner | **6.10%** |
| Fruits & Vegetables | **6.45%** |

These figures describe the observed dataset and should not be interpreted as recommended inventory targets.

---

## 💸 Customer Savings

| Category | Average Absolute Savings |
|---|---:|
| Meats, Fish & Eggs | **₹23.19** |
| Biscuits | **₹6.71** |

Meats, Fish & Eggs provides the highest average absolute monetary savings per product, while Biscuits provides the lowest.

This metric represents the absolute difference between MRP and discounted selling price. It should **not** be interpreted as profitability, revenue impact, or discount effectiveness because sales and margin data are unavailable.

---

## 📉 Discount vs. Stock Availability

| Stock Status | Records | Average Discount |
|---|---:|---:|
| In Stock | **3,278** | **7.90%** |
| Out of Stock | **453** | **5.57%** |

**Difference: 2.33 percentage points**

In this dataset, out-of-stock records are associated with lower average discounts than in-stock records.

This does **not** establish that discount levels cause products to go out of stock. Transaction history, demand data, and historical inventory levels would be required to investigate causality.

---

# 🔍 Product Category Overlap

Some product names occur across multiple categories.

For example:

**Listerine Fresh Burst Mouthwash**

appears under:

- Personal Care
- Paan Corner

Four records were identified, representing two price/size variants in each category.

This investigation demonstrates why repeated product names should not automatically be treated as duplicate records. A repeated product name can represent a different SKU, variant, pack size, or category assignment.

---

# ⚠️ Data Limitations

The available dataset does not contain sufficient information to reliably determine:

- Best-selling products
- Revenue
- Profit or profit margins
- Customer demand
- Inventory turnover
- Optimal stock levels
- Reorder points
- Whether discounts cause changes in demand
- Whether a product should be restocked

Additional data would be required for these analyses, including:

- Transaction history
- Units sold
- Revenue
- Product cost
- Profit margins
- Historical inventory levels
- Customer/order information
- Time-series sales data

---

# ▶️ How to Run

## Prerequisites

Install:

- MySQL Server
- MySQL Workbench or another MySQL client

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/zepto-retail-analytics.git
cd zepto-retail-analytics
```

## Execution Order

Run the SQL files in this order:

```text
01_DATA_IMPORT.sql
        ↓
02_DATA_CLEANING.sql
        ↓
03_DATA_TRANSFORMATION.sql
        ↓
04_EDA.sql
        ↓
05_BUSINESS_ANALYSIS.sql
```

Each stage depends on the output of the previous stage.

> **Important:** `03_DATA_TRANSFORMATION.sql` contains `UPDATE` statements that modify the analytical table directly. Follow the execution instructions in the file and do not rerun the transformations against an already-transformed dataset.

---

# 📁 SQL File Reference

| File | Purpose |
|---|---|
| `01_DATA_IMPORT.sql` | Database setup, staging, CSV import, validation, and final table creation |
| `02_DATA_CLEANING.sql` | Data-quality checks and removal of invalid records |
| `03_DATA_TRANSFORMATION.sql` | Price conversion and text standardization |
| `04_EDA.sql` | Exploratory analysis of products, categories, pricing, discounts, and availability |
| `05_BUSINESS_ANALYSIS.sql` | Business analysis of stockouts, customer savings, and discount patterns |

---

# 📌 Important Analytical Notes

### `availableQuantity`

The `availableQuantity` field ranges from **0 to 6** in the analyzed dataset and appears to behave like an availability-level indicator rather than a direct count of physical inventory units.

Therefore, it is **not interpreted as exact inventory units** without additional information about the source system.

### Repeated Product Names

Repeated product names are not automatically classified as duplicate records.

The analysis considers the possibility of different SKUs, variants, pack sizes, or category assignments before treating records as duplicates.

---

# 🎓 What This Project Demonstrates

This project demonstrates practical skills in:

- SQL data ingestion
- Data quality validation
- Data cleaning
- Data transformation
- Aggregation and grouping
- Conditional logic
- Exploratory Data Analysis
- Business-oriented SQL analysis
- Analytical reasoning
- Data interpretation
- Communicating analytical limitations
- Reproducible project organization

---

# 🏁 Conclusion

This project demonstrates an end-to-end SQL analytics workflow using a retail inventory dataset.

The analysis identifies meaningful differences in **product assortment, pricing, discounts, customer savings, and stock availability**, while maintaining a clear distinction between observed patterns and unsupported business conclusions.

The project also highlights an important analytical principle:

> **Reliable analytics requires more than writing queries. It requires validating the data, questioning assumptions, interpreting results carefully, and communicating limitations clearly.**

---

## 📚 Reference & Acknowledgment

This project was developed as a portfolio implementation using the publicly available Kaggle dataset and was informed by the reference Zepto SQL project by Amlan Mohanty.

- **Dataset:** [Zepto Inventory Dataset — Kaggle](https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset)
- **Reference project:** [Zepto SQL Data Analysis Project — GitHub](https://github.com/amlanmohanty1/zepto-SQL-data-analysis-project)

The SQL workflow, organization, cleaning decisions, observations, and business analysis in this repository have been adapted and documented specifically for this portfolio project.

---

## 👤 Author

**Vishal Ghosh**

B.Tech Biotechnology | Data Analytics & Bioinformatics

Interested in **Data Analytics, Data Science, SQL, and Machine Learning**.

---

⭐ If you find this project useful, feel free to explore the SQL files and analysis workflow.
