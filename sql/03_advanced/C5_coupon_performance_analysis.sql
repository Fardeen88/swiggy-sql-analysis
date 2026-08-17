-- ============================================================
-- C5 — Coupon Performance Analysis
-- Difficulty : Advanced
-- Concepts   : JOIN, filtered aggregation
-- ------------------------------------------------------------
-- For each coupon, calculate performance metrics joined with
-- dim_coupon metadata: orders using the coupon, total coupon burn,
-- average gross/net amount when coupon was used.
-- ============================================================

SELECT
    dco.coupon_id, dco.coupon_name,
    dco.discount_type, dco.discount_value,
    dco.max_discount, dco.min_order,
    COUNT(*) AS coupon_orders,
    ROUND(SUM(f.coupon_discount_amount), 2) AS total_coupon_burn,
    ROUND(AVG(f.gross_amount), 2) AS avg_gross_with_coupon,
    ROUND(AVG(f.net_amount), 2) AS avg_net_with_coupon
FROM workspace.swiggy.fact_transactions f
JOIN workspace.swiggy.dim_coupon dco
    ON f.coupon_id = dco.coupon_id
WHERE f.coupon_used_flag
GROUP BY
    dco.coupon_id, dco.coupon_name, dco.discount_type,
    dco.discount_value, dco.max_discount, dco.min_order
ORDER BY total_coupon_burn DESC;

-- Note: Always GROUP BY every non-aggregated column in the SELECT --
-- here, all dim_coupon fields selected directly.
