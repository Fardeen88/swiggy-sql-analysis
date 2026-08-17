-- ============================================================
-- B9 — Campaign Click-Through Rate
-- Difficulty : Intermediate
-- Concepts   : WHERE filter, CASE WHEN, NULLIF
-- ------------------------------------------------------------
-- Calculate Campaign CTR by campaign_id. Consider only campaign-exposed orders.
-- Output: campaign_id, exposed_orders, clicked_orders, ctr_pct
-- CTR = (clicked orders / exposed orders) x 100
-- ============================================================

SELECT
    campaign_id,
    COUNT(*) AS exposed_orders,
    SUM(CASE WHEN ad_clicked_flag THEN 1 ELSE 0 END) AS clicked_orders,
    ROUND(
        100.0 * SUM(CASE WHEN ad_clicked_flag THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0), 2
    ) AS ctr_pct
FROM workspace.swiggy.fact_transactions
WHERE campaign_exposed_flag = 'TRUE'
GROUP BY campaign_id
ORDER BY ctr_pct DESC;

-- Result: EMAIL_303 leads at 22.26% CTR, closely followed by PAID_404 (22.25%)
-- and PUSH_101 (22.21%); POPUP_202 trails at 21.33%.
