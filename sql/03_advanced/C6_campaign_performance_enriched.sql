-- ============================================================
-- C6 — Campaign Performance Enriched
-- Difficulty : Advanced
-- Concepts   : CTE, LEFT JOIN, NULLIF on multiple denominators
-- ------------------------------------------------------------
-- Full campaign performance analysis with dim_campaign metadata:
-- exposed orders, clicked orders, CTR %, net revenue from exposed
-- orders, coupon burn from exposed orders, revenue per coupon burn.
-- ============================================================

WITH exposed AS (
    SELECT
        campaign_id,
        COUNT(*) AS exposed_orders,
        SUM(CASE WHEN ad_clicked_flag THEN 1 ELSE 0 END)
            AS clicked_orders,
        SUM(net_amount) AS net_revenue_exposed,
        SUM(coupon_discount_amount) AS coupon_burn_exposed
    FROM workspace.swiggy.fact_transactions
    WHERE campaign_exposed_flag
    GROUP BY campaign_id
)
SELECT
    dca.campaign_id, dca.campaign_name,
    dca.channel, dca.objective,
    e.exposed_orders, e.clicked_orders,
    ROUND(100.0 * e.clicked_orders
        / NULLIF(e.exposed_orders, 0), 2) AS ctr_pct,
    ROUND(e.net_revenue_exposed, 2) AS net_revenue_exposed,
    ROUND(e.coupon_burn_exposed, 2) AS coupon_burn_exposed,
    ROUND(e.net_revenue_exposed
        / NULLIF(e.coupon_burn_exposed, 0), 2)
        AS revenue_per_coupon_burn
FROM exposed e
LEFT JOIN workspace.swiggy.dim_campaign dca
    ON e.campaign_id = dca.campaign_id
ORDER BY ctr_pct DESC;

-- Top Result: EMAIL_303 | Email: Weekend Special | CTR 22.26%
-- | Revenue/burn ₹23.74 -- best efficiency!
