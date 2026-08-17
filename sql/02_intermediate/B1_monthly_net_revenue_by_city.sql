-- ============================================================
-- B1 — Monthly Net Revenue by City
-- Difficulty : Intermediate
-- Concepts   : date_format, GROUP BY multiple columns
-- ------------------------------------------------------------
-- Calculate monthly net revenue by city.
--   - Output: city, year_month, net_revenue
--   - Order by year_month ascending, then net_revenue descending within each month
-- ============================================================

SELECT
    city,
    date_format(transaction_date, 'yyyy-MM') AS year_month,
    ROUND(SUM(net_amount), 2) AS net_revenue
FROM workspace.swiggy.fact_transactions
GROUP BY city,
         date_format(transaction_date, 'yyyy-MM')
ORDER BY year_month,
         net_revenue DESC;

-- Sample: Hyderabad 2025-01 = ₹1,510,542 | Bangalore 2025-01 = ₹1,509,152
