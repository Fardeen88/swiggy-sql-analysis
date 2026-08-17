-- ============================================================
-- B5 — Monthly Repeat Rate
-- Difficulty : Intermediate
-- Concepts   : CTE, CASE WHEN, aggregation over aggregation
-- ------------------------------------------------------------
-- Calculate the monthly repeat order rate:
--   - Active customers per month (any order)
--   - Repeat customers (2+ orders in the same month)
--   - Repeat rate as a percentage
-- Output: year_month, active_customers, repeat_customers, repeat_rate_pct
-- ============================================================

WITH cust_month AS (
    SELECT
        date_format(transaction_date, 'yyyy-MM') AS year_month,
        customer_id,
        COUNT(*) AS orders_in_month
    FROM workspace.swiggy.fact_transactions
    GROUP BY date_format(transaction_date, 'yyyy-MM'), customer_id
)
SELECT
    year_month,
    COUNT(*) AS active_customers,
    SUM(CASE WHEN orders_in_month >= 2 THEN 1 ELSE 0 END)
        AS repeat_customers,
    ROUND(
        100.0 * SUM(CASE WHEN orders_in_month >= 2 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS repeat_rate_pct
FROM cust_month
GROUP BY year_month
ORDER BY year_month;

-- Sample: Jan-2025 -> 5,360 active | 3,999 repeat | 74.61% repeat rate
