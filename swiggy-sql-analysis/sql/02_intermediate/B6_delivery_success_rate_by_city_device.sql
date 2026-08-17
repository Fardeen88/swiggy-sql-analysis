-- ============================================================
-- B6 — Delivery Success Rate by City & Device
-- Difficulty : Intermediate
-- Concepts   : CASE WHEN, GROUP BY multiple columns
-- ------------------------------------------------------------
-- Calculate delivery success rate broken down by city and device type.
-- Output: city, device_type, orders, delivered, delivery_success_pct
-- ============================================================

SELECT
    city,
    device_type,
    COUNT(*) AS orders,
    SUM(CASE WHEN delivery_success_flag THEN 1 ELSE 0 END) AS delivered,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_success_flag THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS delivery_success_pct
FROM workspace.swiggy.fact_transactions
GROUP BY city, device_type
ORDER BY city, delivery_success_pct DESC;

-- Sample: Hyderabad iOS -> 19,887 orders | 19,192 delivered | 96.51%
