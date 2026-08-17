-- ============================================================
-- C2 — Data Quality Orphan Check
-- Difficulty : Advanced
-- Concepts   : LEFT JOIN + WHERE IS NULL, UNION ALL
-- ------------------------------------------------------------
-- Identify orphan fact records — transactions with no matching row
-- in a dimension table.
--   - Check: dim_customer, dim_geo, dim_restaurant_product
--   - Check dim_coupon only where coupon_used_flag = true
--   - Check dim_campaign only where campaign_exposed_flag = true
-- Output: dim_name, orphan_fact_rows
-- ============================================================

SELECT 'dim_customer' AS dim_name, COUNT(*) AS orphan_fact_rows
FROM workspace.swiggy.fact_transactions f
LEFT JOIN workspace.swiggy.dim_customer d
    ON f.customer_id = d.customer_id
WHERE d.customer_id IS NULL
UNION ALL
SELECT 'dim_geo', COUNT(*)
FROM workspace.swiggy.fact_transactions f
LEFT JOIN workspace.swiggy.dim_geo d ON f.geo_id = d.geo_id
WHERE d.geo_id IS NULL
UNION ALL
SELECT 'dim_restaurant_product', COUNT(*)
FROM workspace.swiggy.fact_transactions f
LEFT JOIN workspace.swiggy.dim_restaurant_product d
    ON f.restaurant_product_id = d.restaurant_product_id
WHERE d.restaurant_product_id IS NULL
UNION ALL
SELECT 'dim_coupon (coupon_used_flag=true)', COUNT(*)
FROM workspace.swiggy.fact_transactions f
LEFT JOIN workspace.swiggy.dim_coupon d
    ON f.coupon_id = d.coupon_id
WHERE f.coupon_used_flag AND d.coupon_id IS NULL
UNION ALL
SELECT 'dim_campaign (campaign_exposed_flag=true)', COUNT(*)
FROM workspace.swiggy.fact_transactions f
LEFT JOIN workspace.swiggy.dim_campaign d
    ON f.campaign_id = d.campaign_id
WHERE f.campaign_exposed_flag AND d.campaign_id IS NULL;

-- Expected Result: All 5 rows return 0 orphan rows -- a clean,
-- well-formed dataset (this is intentional in the synthetic data).
