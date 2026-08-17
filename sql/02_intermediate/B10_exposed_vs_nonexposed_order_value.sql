-- ============================================================
-- B10 — Exposed vs Non-Exposed Order Value
-- Difficulty : Intermediate
-- Concepts   : GROUP BY on boolean flag
-- ------------------------------------------------------------
-- Compare average net order value for campaign-exposed vs non-exposed
-- orders, split by city.
-- Output: city, campaign_exposed_flag, orders, avg_net_amount
-- ============================================================

SELECT
    city,
    campaign_exposed_flag,
    COUNT(*) AS orders,
    ROUND(AVG(net_amount), 2) AS avg_net_amount
FROM workspace.swiggy.fact_transactions
GROUP BY city, campaign_exposed_flag
ORDER BY city, campaign_exposed_flag;

-- Discussion: Campaign exposure barely changes order value
-- (+₹0.83 in Bangalore, -₹4.14 in Hyderabad). The campaign drives
-- volume, not basket size.
