-- ============================================================
-- A5 — Avg Delivery Time by City
-- Difficulty : Beginner
-- Concepts   : AVG, GROUP BY, ROUND
-- ------------------------------------------------------------
-- Find the average delivery time (delivery_minutes) by city.
--   - Output: city, avg_delivery_minutes
--   - Order by fastest city first
-- ============================================================

SELECT
    city,
    ROUND(AVG(delivery_minutes), 2) AS avg_delivery_minutes
FROM workspace.swiggy.fact_transactions
GROUP BY city
ORDER BY avg_delivery_minutes;

-- Result: Hyderabad = 33.17 min | Bangalore = 35.19 min
-- Note: ORDER BY avg_delivery_minutes (ascending, no DESC) puts the
-- fastest city first. Hyderabad edges out Bangalore by ~2 minutes on
-- average — a meaningful operational difference at scale.
