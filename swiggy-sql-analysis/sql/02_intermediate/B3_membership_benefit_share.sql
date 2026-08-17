-- ============================================================
-- B3 — Membership Benefit Share
-- Difficulty : Intermediate
-- Concepts   : NULLIF, ROUND, date_format
-- ------------------------------------------------------------
-- For each month, calculate:
--   - Total discount amount
--   - Total membership benefit amount
--   - Percentage share of membership benefit in total discount
-- Output: year_month, total_discount_amount, total_membership_benefit, pct_membership_share
-- ============================================================

SELECT
    date_format(transaction_date, 'yyyy-MM') AS year_month,
    ROUND(SUM(total_discount_amount), 2) AS total_discount_amount,
    ROUND(SUM(membership_benefit_amount), 2) AS total_membership_benefit,
    ROUND(
        100.0 * SUM(membership_benefit_amount)
        / NULLIF(SUM(total_discount_amount), 0), 2
    ) AS pct_membership_share
FROM workspace.swiggy.fact_transactions
GROUP BY date_format(transaction_date, 'yyyy-MM')
ORDER BY year_month;

-- Sample: 2025-01 -> total_discount ₹227,119 | membership ₹109,115 | 48.04%
-- Insight: Membership benefits account for nearly half of all discounts —
-- a key input for loyalty-program investment decisions.
