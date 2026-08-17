# Swiggy SQL Analysis Project

End-to-end SQL analysis of a food-delivery transactions dataset (Swiggy), covering everything from basic aggregations to advanced multi-table joins, window functions, and data-quality auditing — run against Databricks SQL.

**Dataset:** `workspace.swiggy.fact_transactions` — 158,400 transactions across Hyderabad and Bangalore, joined against 5 dimension tables (customers, geography, restaurants/products, coupons, campaigns).

## Project Structure

```
swiggy-sql-analysis/
├── README.md
└── sql/
    ├── 00_schema_reference.sql
    ├── 01_beginner/        # A1–A5   — SELECT, COUNT, GROUP BY, WHERE, AVG
    ├── 02_intermediate/    # B1–B10  — date functions, CASE WHEN, CTEs, percentiles, CTR
    └── 03_advanced/        # C1–C10  — multi-table JOINs, window functions, CTEs, DQ checks
```

Each `.sql` file is self-contained: it includes the business question, the query, and a short note on the result / key insight.

## Question Index

### Section A — Beginner
| # | Question | Concepts |
|---|---|---|
| A1 | Preview Latest Transactions | `SELECT`, `ORDER BY`, `LIMIT` |
| A2 | Date Range Check | `MIN`, `MAX` |
| A3 | Orders by City | `COUNT`, `GROUP BY` |
| A4 | Coupon Usage Rate | `CASE WHEN`, `SUM`, `ROUND` |
| A5 | Avg Delivery Time by City | `AVG`, `GROUP BY` |

### Section B — Intermediate
| # | Question | Concepts |
|---|---|---|
| B1 | Monthly Net Revenue by City | `date_format`, multi-column `GROUP BY` |
| B2 | Monthly Coupon Discount Analysis | `NULLIF`, ratio metrics |
| B3 | Membership Benefit Share | `NULLIF`, ratio metrics |
| B4 | Top 20 Customers (Last 30 Days) | `date_sub`, `current_date` |
| B5 | Monthly Repeat Rate | CTE, nested aggregation |
| B6 | Delivery Success Rate by City & Device | `CASE WHEN`, multi-column `GROUP BY` |
| B7 | Rain vs Normal Delivery Time | comparative `GROUP BY` |
| B8 | Worst 50 Deliveries | `percentile_approx`, correlated subquery |
| B9 | Campaign Click-Through Rate | filtered aggregation |
| B10 | Exposed vs Non-Exposed Order Value | boolean `GROUP BY` |

### Section C — Advanced
| # | Question | Concepts |
|---|---|---|
| C1 | Enriched Order View | 5-table `LEFT JOIN` |
| C2 | Data Quality Orphan Check | `LEFT JOIN` + `IS NULL`, `UNION ALL` |
| C3 | Top 5 Cuisines per City per Month | CTE + `ROW_NUMBER()` window function |
| C4 | Restaurant Leaderboard (Last 365 Days) | `JOIN`, date filtering |
| C5 | Coupon Performance Analysis | `JOIN`, filtered aggregation |
| C6 | Campaign Performance Enriched | CTE + `LEFT JOIN`, dual `NULLIF` |
| C7 | Geo Drill-Down Analysis | `JOIN`, multi-level `GROUP BY` |
| C8 | Customer Demographic Segmentation | CTE, age-band `CASE WHEN` |
| C9 | Product Basket Analysis | `JOIN`, `SUM` vs `COUNT` |
| C10 | Price Realization Check | `JOIN`, pricing audit |

## Key Insights

- **City split is near-even:** Hyderabad (79,519 orders) narrowly edges out Bangalore (78,881), and also delivers ~2 minutes faster on average (33.17 vs 35.19 min).
- **Coupon usage:** 27.40% of all 158,400 orders used a coupon.
- **Retention is strong:** January 2025 repeat rate hit 74.61% (3,999 of 5,360 active customers placed 2+ orders).
- **Weather impact:** Rain adds a consistent ~8–9 minutes to delivery time across both cities — a clear signal for surge pricing and staffing.
- **Campaign efficiency:** Email campaigns had the best revenue-per-coupon-burn ratio (₹23.74) despite similar CTRs (~22%) across channels.
- **Data quality:** Zero orphan fact rows across all 5 dimension joins — a clean, well-formed dataset.
- **Pricing integrity:** Realized price exactly matches list price across all products — no pricing discrepancies detected.

## Tools & Concepts Demonstrated

`SELECT` · `WHERE` · `GROUP BY` / `HAVING` · Aggregate functions (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`) · `CASE WHEN` · `NULLIF` for safe division · Date functions (`date_format`, `date_sub`, `current_date`) · Common Table Expressions (CTEs) · Window functions (`ROW_NUMBER() OVER PARTITION BY`) · `percentile_approx` · Multi-table `JOIN` / `LEFT JOIN` (up to 5 tables) · `UNION ALL` for data-quality auditing

## How to Run

Queries are written for **Databricks SQL** (Spark SQL dialect). Point `workspace.swiggy.*` at your own catalog/schema, or adjust the fully-qualified table names to match your environment (Postgres/MySQL users should replace `date_format`/`date_sub`/`percentile_approx` with their dialect's equivalents).
