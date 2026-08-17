-- ============================================================
-- C3 — Top 5 Cuisines per City per Month
-- Difficulty : Advanced
-- Concepts   : CTE, JOIN, ROW_NUMBER() window function
-- ------------------------------------------------------------
-- Find the top 5 cuisines by net revenue for each city and month
-- combination, using cuisine_tag from dim_restaurant_product.
-- Output: city, year_month, cuisine_tag, net_revenue, orders
-- ============================================================

WITH base AS (
    SELECT
        f.city,
        date_format(f.transaction_date, 'yyyy-MM') AS year_month,
        drp.cuisine_tag,
        SUM(f.net_amount) AS net_revenue,
        COUNT(*) AS orders
    FROM workspace.swiggy.fact_transactions f
    JOIN workspace.swiggy.dim_restaurant_product drp
        ON f.restaurant_product_id = drp.restaurant_product_id
    GROUP BY f.city,
             date_format(f.transaction_date, 'yyyy-MM'),
             drp.cuisine_tag
),
ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY city, year_month
            ORDER BY net_revenue DESC
        ) AS rn
    FROM base
)
SELECT city, year_month, cuisine_tag,
       ROUND(net_revenue, 2) AS net_revenue, orders
FROM ranked
WHERE rn <= 5
ORDER BY year_month, city, rn;

-- Sample: Bangalore Dec-2024 top cuisine = Andhra (₹33,408 | 119 orders)
