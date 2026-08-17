-- ============================================================
-- C4 — Restaurant Leaderboard (Last 365 Days)
-- Difficulty : Advanced
-- Concepts   : JOIN, date filtering, multi-metric aggregation
-- ------------------------------------------------------------
-- Create a restaurant leaderboard showing top performers by net
-- revenue, split by city, for the last 365 days only.
-- Output: city, restaurant_name, orders, net_revenue, avg_delivery_minutes
-- ============================================================

SELECT
    f.city,
    drp.restaurant_name,
    COUNT(*) AS orders,
    ROUND(SUM(f.net_amount), 2) AS net_revenue,
    ROUND(AVG(f.delivery_minutes), 2) AS avg_delivery_minutes
FROM workspace.swiggy.fact_transactions f
JOIN workspace.swiggy.dim_restaurant_product drp
    ON f.restaurant_product_id = drp.restaurant_product_id
WHERE f.transaction_date >= date_sub(current_date(), 365)
GROUP BY f.city, drp.restaurant_name
ORDER BY f.city, net_revenue DESC;

-- Note: Useful for monthly business reviews -- rank restaurants by
-- revenue and cross-reference with delivery time to spot high-revenue
-- but slow-delivery outliers.
