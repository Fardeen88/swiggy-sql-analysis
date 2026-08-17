-- ============================================================
-- A4 — Coupon Usage Rate
-- Difficulty : Beginner
-- Concepts   : CASE WHEN, SUM, ROUND
-- ------------------------------------------------------------
-- Calculate the percentage of orders where a coupon was used.
--   - Output: total_orders, coupon_orders, pct_coupon_orders
--   - Round the percentage to 2 decimal places
-- ============================================================

SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN coupon_used_flag THEN 1 ELSE 0 END)
        AS coupon_orders,
    ROUND(
        100.0 * SUM(CASE WHEN coupon_used_flag THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS pct_coupon_orders
FROM workspace.swiggy.fact_transactions;

-- Result: 158,400 total | 43,398 coupon orders | 27.40%
-- Note: CASE WHEN boolean_col THEN 1 ELSE 0 END is the standard pattern
-- for counting rows that match a condition. Multiply by 100.0 (not 100)
-- to force floating-point division.
