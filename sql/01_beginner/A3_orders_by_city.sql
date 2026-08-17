-- ============================================================
-- A3 — Orders by City
-- Difficulty : Beginner
-- Concepts   : COUNT(*), GROUP BY, ORDER BY
-- ------------------------------------------------------------
-- Show the total number of orders per city in descending order.
--   - Output: city, orders
--   - Which city has more orders — Hyderabad or Bangalore?
-- ============================================================

SELECT
    city,
    COUNT(*) AS orders
FROM workspace.swiggy.fact_transactions
GROUP BY city
ORDER BY orders DESC;

-- Result: Hyderabad = 79,519 | Bangalore = 78,881
-- Note: The dataset is nearly perfectly balanced across two cities
-- (intentional synthetic data). In production, city distribution is
-- rarely this even — always check for imbalance before drawing conclusions.
