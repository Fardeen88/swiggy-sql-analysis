-- ============================================================
-- B7 — Rain vs Normal Delivery Time
-- Difficulty : Intermediate
-- Concepts   : GROUP BY, comparative analysis
-- ------------------------------------------------------------
-- Compare average delivery time for raining vs non-raining orders by city.
-- Output: city, raining_flag, orders, avg_delivery_minutes
-- ============================================================

SELECT
    city,
    raining_flag,
    COUNT(*) AS orders,
    ROUND(AVG(delivery_minutes), 2) AS avg_delivery_minutes
FROM workspace.swiggy.fact_transactions
GROUP BY city, raining_flag
ORDER BY city, raining_flag;

-- Key Insight: Rain adds ~8-9 minutes to delivery time in both cities
-- consistently — a strong signal for surge pricing and staffing models.
