-- ============================================================
-- A1 — Preview Latest Transactions
-- Difficulty : Beginner
-- Concepts   : SELECT, ORDER BY, LIMIT
-- ------------------------------------------------------------
-- Preview the latest 20 transactions ordered by date and time.
--   - Output all columns from fact_transactions
--   - Most recent date first, then most recent time within that date
--   - Limit results to 20 rows
-- ============================================================

SELECT *
FROM workspace.swiggy.fact_transactions
ORDER BY transaction_date DESC,
         transaction_time DESC
LIMIT 20;

-- Note: ORDER BY on two columns — transaction_date DESC first sorts by
-- the most recent day, then transaction_time DESC breaks ties within
-- the same date. Always think about tie-breaking when ordering by date alone.
