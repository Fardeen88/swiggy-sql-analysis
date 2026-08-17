-- ============================================================
-- C7 — Geo Drill-Down Analysis
-- Difficulty : Advanced
-- Concepts   : JOIN, multi-level GROUP BY, CASE WHEN inside AVG
-- ------------------------------------------------------------
-- Geo drill-down using state and pincode from dim_geo. For each
-- city + state + pincode, compute orders, net revenue, average
-- delivery time, and delivery success rate.
-- ============================================================

SELECT
    f.city AS order_city,
    dg.state,
    dg.pincode,
    COUNT(*) AS orders,
    ROUND(SUM(f.net_amount), 2) AS net_revenue,
    ROUND(AVG(f.delivery_minutes), 2) AS avg_delivery_minutes,
    ROUND(
        100.0 * AVG(CASE WHEN f.delivery_success_flag THEN 1 ELSE 0 END),
        2
    ) AS delivery_success_pct
FROM workspace.swiggy.fact_transactions f
JOIN workspace.swiggy.dim_geo dg
    ON f.geo_id = dg.geo_id
GROUP BY f.city, dg.state, dg.pincode
ORDER BY net_revenue DESC;

-- Top pincode: 560103 (Bangalore, Karnataka) | 7,960 orders
-- | ₹1,830,318 revenue -- a premium delivery zone.
