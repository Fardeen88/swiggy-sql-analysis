# Swiggy SQL Analysis

End-to-end SQL analysis of a food-delivery transactions dataset using **Databricks SQL (Spark SQL)**. The project progresses from basic SQL analysis to advanced multi-table joins, CTEs, window functions, customer segmentation, campaign analysis, data-quality auditing, and pricing analysis.

## 🎯 Project Overview

This project analyzes **158,400 Swiggy transactions** across **Hyderabad and Bangalore**, using a fact table connected to five dimension tables covering customers, geography, restaurants/products, coupons, and campaigns.

The objective was to answer practical business questions around:

* Revenue and order performance
* Customer behavior and retention
* Restaurant and product performance
* Coupon and campaign effectiveness
* Delivery performance
* Customer segmentation
* Data quality
* Pricing integrity

## 🛠️ Tech Stack

* **SQL**
* **Databricks SQL**
* **Spark SQL**
* CTEs
* Window Functions
* Multi-table JOINs
* Aggregations
* CASE WHEN
* Date Functions
* Data Quality Checks

## 📂 Project Structure

```text
swiggy-sql-analysis/
├── README.md
└── sql/
    ├── 00_schema_reference.sql
    ├── 01_beginner/        # A1–A5
    ├── 02_intermediate/    # B1–B10
    └── 03_advanced/       # C1–C10
```

The project contains **25 SQL analysis problems** divided into three levels.

Each SQL file contains the business question, SQL query, and result/key insight.

## 📊 Analysis Levels

### 🟢 Beginner — A1–A5

Covers the fundamentals of SQL:

* Latest transaction analysis
* Date-range validation
* Orders by city
* Coupon usage rate
* Average delivery time by city

### 🟡 Intermediate — B1–B10

Moves into practical business analysis:

* Monthly net revenue by city
* Monthly coupon discount analysis
* Membership benefit share
* Top customers
* Monthly repeat-customer rate
* Delivery success rate
* Rain vs normal delivery performance
* Worst-performing deliveries
* Campaign click-through rate
* Exposed vs non-exposed order value

### 🔴 Advanced — C1–C10

Focuses on advanced analytical SQL:

* Enriched order-level analysis
* Data-quality orphan checks
* Top cuisines by city and month
* Restaurant performance leaderboard
* Coupon performance analysis
* Campaign performance analysis
* Geographic drill-down
* Customer demographic segmentation
* Product basket analysis
* Price realization checks

## 🔍 Key Business Questions

The project answers questions such as:

* Which cities generate the most orders and revenue?
* What percentage of orders use coupons?
* How strong is the repeat-customer rate?
* Does weather affect delivery time?
* Which campaign channels perform better?
* Which cuisines perform best across cities and months?
* Which restaurants have the strongest performance?
* How do customer demographics differ across segments?
* Are there any data-quality issues between fact and dimension tables?
* Are realized product prices consistent with list prices?

## 📈 Key Insights

* **City performance:** Hyderabad recorded **79,519 orders**, narrowly ahead of Bangalore with **78,881 orders**.
* **Delivery performance:** Hyderabad averaged approximately **33.17 minutes**, compared with **35.19 minutes** in Bangalore.
* **Coupon usage:** **27.40%** of the 158,400 orders used a coupon.
* **Customer retention:** January 2025 recorded a **74.61% repeat-customer rate**, with 3,999 of 5,360 active customers placing multiple orders.
* **Weather impact:** Rain increased delivery time by approximately **8–9 minutes** across both cities.
* **Campaign efficiency:** Email campaigns generated the strongest revenue-per-coupon-burn ratio among the analyzed channels.
* **Data quality:** No orphan fact records were identified across the five dimension-table checks.
* **Pricing integrity:** Realized product prices matched list prices, with no pricing discrepancies identified.

## 🧠 SQL Concepts Demonstrated

```text
SELECT
WHERE
GROUP BY
HAVING
ORDER BY
Aggregate Functions
CASE WHEN
NULLIF
Date Functions
CTEs
Window Functions
ROW_NUMBER()
LEFT JOIN
Multi-table JOINs
UNION ALL
Filtered Aggregation
PERCENTILE_APPROX
```

## 📋 Question Index

### Section A — Beginner

| #  | Analysis                    | Concepts                |
| -- | --------------------------- | ----------------------- |
| A1 | Preview Latest Transactions | SELECT, ORDER BY, LIMIT |
| A2 | Date Range Check            | MIN, MAX                |
| A3 | Orders by City              | COUNT, GROUP BY         |
| A4 | Coupon Usage Rate           | CASE WHEN, SUM, ROUND   |
| A5 | Avg Delivery Time by City   | AVG, GROUP BY           |

### Section B — Intermediate

| #   | Analysis                               | Concepts                 |
| --- | -------------------------------------- | ------------------------ |
| B1  | Monthly Net Revenue by City            | Date functions, GROUP BY |
| B2  | Monthly Coupon Discount Analysis       | NULLIF, ratio metrics    |
| B3  | Membership Benefit Share               | NULLIF, ratio metrics    |
| B4  | Top 20 Customers — Last 30 Days        | Date filtering           |
| B5  | Monthly Repeat Rate                    | CTE, nested aggregation  |
| B6  | Delivery Success Rate by City & Device | CASE WHEN, GROUP BY      |
| B7  | Rain vs Normal Delivery Time           | Comparative analysis     |
| B8  | Worst 50 Deliveries                    | percentile_approx        |
| B9  | Campaign Click-Through Rate            | Filtered aggregation     |
| B10 | Exposed vs Non-Exposed Order Value     | GROUP BY                 |

### Section C — Advanced

| #   | Analysis                               | Concepts                      |
| --- | -------------------------------------- | ----------------------------- |
| C1  | Enriched Order View                    | 5-table LEFT JOIN             |
| C2  | Data Quality Orphan Check              | LEFT JOIN, IS NULL, UNION ALL |
| C3  | Top 5 Cuisines per City per Month      | CTE, ROW_NUMBER()             |
| C4  | Restaurant Leaderboard — Last 365 Days | JOIN, date filtering          |
| C5  | Coupon Performance Analysis            | JOIN, filtered aggregation    |
| C6  | Campaign Performance Enriched          | CTE, LEFT JOIN, NULLIF        |
| C7  | Geo Drill-Down Analysis                | JOIN, multi-level GROUP BY    |
| C8  | Customer Demographic Segmentation      | CTE, CASE WHEN                |
| C9  | Product Basket Analysis                | JOIN, SUM, COUNT              |
| C10 | Price Realization Check                | JOIN, pricing audit           |

## ▶️ How to Run

The queries are written for **Databricks SQL / Spark SQL**.

The project uses tables following this pattern:

```sql
workspace.swiggy.<table_name>
```

To run the queries in your own Databricks environment, update the catalog/schema/table references to match your environment.

## 🎯 Skills Demonstrated

This project demonstrates practical SQL skills in:

* Data exploration
* Business analysis
* Data aggregation
* Customer analytics
* Revenue analysis
* Marketing analytics
* Performance analysis
* Data-quality validation
* Advanced SQL querying
* Translating business questions into SQL

---

**Built as a practical SQL portfolio project using Databricks SQL.**
