-- ============================================================
-- B8 — Worst 50 Deliveries
-- Difficulty : Intermediate
-- Concepts   : percentile_approx, correlated subquery, multi-condition WHERE
-- ------------------------------------------------------------
-- Identify the worst 50 deliveries based on either condition:
--   - Failed deliveries (delivery_success_flag = false), OR
--   - Very high delivery time (>= 95th percentile)
-- Sort with worst cases first (failures before slow, then longest time).
-- ============================================================

SELECT
    transaction_id, customer_id, city,
    transaction_date, transaction_time,
    delivery_success_flag, delivery_minutes,
    surge_flag, raining_flag, net_amount
FROM workspace.swiggy.fact_transactions
WHERE (NOT delivery_success_flag)
   OR delivery_minutes >= (
       SELECT percentile_approx(delivery_minutes, 0.95)
       FROM workspace.swiggy.fact_transactions
   )
ORDER BY delivery_success_flag ASC,
         delivery_minutes DESC
LIMIT 50;

-- Note: percentile_approx(col, 0.95) is a Databricks-native function for
-- approximate percentiles. ORDER BY delivery_success_flag ASC puts FALSE
-- before TRUE, so failed orders surface first.
