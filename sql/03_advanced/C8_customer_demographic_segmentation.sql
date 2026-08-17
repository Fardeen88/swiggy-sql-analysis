-- ============================================================
-- C8 — Customer Demographic Segmentation
-- Difficulty : Advanced
-- Concepts   : CTE, CASE WHEN age banding, JOIN, multi-metric aggregation
-- ------------------------------------------------------------
-- Segment customers by gender and age band (0-17, 18-24, 25-34,
-- 35-44, 45-54, 55+). For each city + gender + age_band, compute
-- orders, unique customers, net revenue, AOV, coupon usage %.
-- ============================================================

WITH cust_enriched AS (
    SELECT
        f.city,
        dc.gender,
        CASE
            WHEN dc.age < 18 THEN '0-17'
            WHEN dc.age BETWEEN 18 AND 24 THEN '18-24'
            WHEN dc.age BETWEEN 25 AND 34 THEN '25-34'
            WHEN dc.age BETWEEN 35 AND 44 THEN '35-44'
            WHEN dc.age BETWEEN 45 AND 54 THEN '45-54'
            ELSE '55+'
        END AS age_band,
        f.customer_id, f.net_amount, f.coupon_used_flag
    FROM workspace.swiggy.fact_transactions f
    JOIN workspace.swiggy.dim_customer dc
        ON f.customer_id = dc.customer_id
)
SELECT
    city, gender, age_band,
    COUNT(*) AS orders,
    COUNT(DISTINCT customer_id) AS customers,
    ROUND(SUM(net_amount), 2) AS net_revenue,
    ROUND(AVG(net_amount), 2) AS aov,
    ROUND(100.0 * AVG(
        CASE WHEN coupon_used_flag THEN 1 ELSE 0 END), 2
    ) AS coupon_usage_pct
FROM cust_enriched
GROUP BY city, gender, age_band
ORDER BY city, net_revenue DESC;

-- Top segment: Bangalore | Male | 25-34 | ₹3,925,695 net revenue | AOV ₹225.45
