-- ============================================================
-- C10 — Price Realization Check
-- Difficulty : Advanced
-- Concepts   : JOIN, NULLIF, pricing audit
-- ------------------------------------------------------------
-- Audit whether actual charged prices match the list price from
-- dim_restaurant_product. For each city + product: avg_list_price,
-- avg_realized_gross_per_unit, avg_realized_minus_list, lines.
-- ============================================================

SELECT
    f.city,
    drp.product_name,
    ROUND(AVG(drp.list_price), 2) AS avg_list_price,
    ROUND(AVG(f.gross_amount / NULLIF(f.quantity, 0)), 2)
        AS avg_realized_gross_per_unit,
    ROUND(AVG(
        (f.gross_amount / NULLIF(f.quantity, 0)) - drp.list_price
    ), 2) AS avg_realized_minus_list,
    COUNT(*) AS lines
FROM workspace.swiggy.fact_transactions f
JOIN workspace.swiggy.dim_restaurant_product drp
    ON f.restaurant_product_id = drp.restaurant_product_id
GROUP BY f.city, drp.product_name
ORDER BY lines DESC, avg_realized_minus_list DESC;

-- Expected: avg_realized_minus_list = 0 for all products -- confirms
-- no pricing discrepancies in this dataset. In real data, non-zero
-- values reveal pricing bugs or surcharges.
