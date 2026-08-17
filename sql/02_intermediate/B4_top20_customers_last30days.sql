-- ============================================================
-- B4 — Top 20 Customers (Last 30 Days)
-- Difficulty : Intermediate
-- Concepts   : date_sub, current_date, GROUP BY, LIMIT
-- ------------------------------------------------------------
-- Identify the top 20 customers by net spending in the last 30 days.
-- Output: customer_id, total_net_amount, total_orders
-- ============================================================

SELECT
    customer_id,
    ROUND(SUM(net_amount), 2) AS total_net_amount,
    COUNT(*) AS total_orders
FROM workspace.swiggy.fact_transactions
WHERE transaction_date >= date_sub(current_date(), 30)
GROUP BY customer_id
ORDER BY total_net_amount DESC
LIMIT 20;

-- Note: date_sub(current_date(), 30) is dynamic — the result changes
-- every day you run it. Always clarify with stakeholders whether
-- "last 30 days" means calendar days or business days.
