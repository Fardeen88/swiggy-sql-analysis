-- ============================================================
-- A2 — Date Range Check
-- Difficulty : Beginner
-- Concepts   : MIN, MAX
-- ------------------------------------------------------------
-- Find the minimum and maximum transaction_date in the fact table.
--   - Output two columns: min_transaction_date, max_transaction_date
--   - Quick data quality sanity check before starting any analysis
-- ============================================================

SELECT
    MIN(transaction_date) AS min_transaction_date,
    MAX(transaction_date) AS max_transaction_date
FROM workspace.swiggy.fact_transactions;

-- Result: 2024-12-XX  ->  2025-12-27
-- Note: Always run a date range check before starting analysis. It confirms
-- the data window and helps scope any aggregation queries that follow.
