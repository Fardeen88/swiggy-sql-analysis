-- ============================================================
-- C1 — Enriched Order View
-- Difficulty : Advanced
-- Concepts   : Multi-table LEFT JOIN (5 dimension tables)
-- ------------------------------------------------------------
-- Create a fully enriched order view by joining fact_transactions
-- with all 5 dimension tables: dim_customer, dim_geo,
-- dim_restaurant_product, dim_coupon, dim_campaign. LIMIT 50.
-- ============================================================

SELECT
    f.transaction_id, f.transaction_date, f.transaction_time,
    f.city AS order_city, f.device_type,
    f.customer_id, dc.customer_name, dc.gender, dc.age,
    dc.signup_date, dc.membership_tier AS customer_membership_tier,
    f.restaurant_product_id, drp.restaurant_name,
    drp.product_name, drp.cuisine_tag, drp.list_price,
    f.geo_id, dg.city AS geo_city, dg.state, dg.pincode,
    f.coupon_used_flag, f.coupon_id, dco.coupon_name,
    dco.discount_type, dco.discount_value,
    dco.max_discount, dco.min_order,
    f.campaign_exposed_flag, f.campaign_id,
    dca.campaign_name, dca.channel AS campaign_channel,
    dca.objective AS campaign_objective,
    f.gross_amount, f.coupon_discount_amount,
    f.membership_benefit_amount, f.total_discount_amount,
    f.net_amount, f.delivery_success_flag,
    f.delivery_minutes, f.rating
FROM workspace.swiggy.fact_transactions f
LEFT JOIN workspace.swiggy.dim_customer dc
    ON f.customer_id = dc.customer_id
LEFT JOIN workspace.swiggy.dim_geo dg
    ON f.geo_id = dg.geo_id
LEFT JOIN workspace.swiggy.dim_restaurant_product drp
    ON f.restaurant_product_id = drp.restaurant_product_id
LEFT JOIN workspace.swiggy.dim_coupon dco
    ON f.coupon_id = dco.coupon_id
LEFT JOIN workspace.swiggy.dim_campaign dca
    ON f.campaign_id = dca.campaign_id
LIMIT 50;

-- Key: Always use LEFT JOIN (not INNER JOIN) so no fact rows are
-- dropped when a dimension value is NULL (e.g. no coupon used).
