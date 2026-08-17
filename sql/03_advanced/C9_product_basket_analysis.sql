-- ============================================================
-- C9 — Product Basket Analysis
-- Difficulty : Advanced
-- Concepts   : JOIN, SUM vs COUNT distinction
-- ------------------------------------------------------------
-- Identify top products by net revenue, including quantity sold
-- and order count, split by city.
-- Output: city, product_name, total_qty, net_revenue, order_lines
-- ============================================================

SELECT
    f.city,
    drp.product_name,
    SUM(f.quantity) AS total_qty,
    ROUND(SUM(f.net_amount), 2) AS net_revenue,
    COUNT(*) AS order_lines
FROM workspace.swiggy.fact_transactions f
JOIN workspace.swiggy.dim_restaurant_product drp
    ON f.restaurant_product_id = drp.restaurant_product_id
GROUP BY f.city, drp.product_name
ORDER BY net_revenue DESC
LIMIT 50;

-- Note: SUM(quantity) != COUNT(*). Order lines count rows (one per
-- order line), while total_qty sums the units per line -- a single
-- order line can have quantity = 3.
