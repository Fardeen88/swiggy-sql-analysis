-- ============================================================
-- B2 — Monthly Coupon Discount Analysis
-- Difficulty : Intermediate
-- Concepts   : NULLIF, ROUND, date_format
-- ------------------------------------------------------------
-- For each month, calculate:
--   - Total gross amount
--   - Total coupon discount
--   - Percentage of coupon discount over gross amount
-- Output: year_month, total_gross, total_coupon_discount, pct_coupon_discount_of_gross
-- ============================================================

SELECT
    date_format(transaction_date, 'yyyy-MM') AS year_month,
    ROUND(SUM(gross_amount), 2) AS total_gross,
    ROUND(SUM(coupon_discount_amount), 2) AS total_coupon_discount,
    ROUND(
        100.0 * SUM(coupon_discount_amount)
        / NULLIF(SUM(gross_amount), 0), 2
    ) AS pct_coupon_discount_of_gross
FROM workspace.swiggy.fact_transactions
GROUP BY date_format(transaction_date, 'yyyy-MM')
ORDER BY year_month;

-- Sample: 2025-01 -> total_gross ₹3,246,078 | discount ₹118,004 | 3.64%
-- Note: NULLIF(SUM(gross_amount), 0) guards against a divide-by-zero
-- error if a month has no gross amount at all.
