-- =========================================
-- CLINIC QUERIES (Q1–Q5)
-- =========================================

USE platinumrx;

-- =========================================
-- Q1: Revenue per sales channel (2021)
-- =========================================
SELECT 
    sales_channel,
    SUM(amount) AS revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;


-- =========================================
-- Q2: Top 10 most valuable customers (2021)
-- =========================================
SELECT 
    uid,
    SUM(amount) AS total_spent
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;


-- =========================================
-- Q3: Month-wise revenue, expense, profit, status (2021)
-- =========================================
WITH revenue AS (
    SELECT 
        MONTH(datetime) AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
),
expenses_cte AS (
    SELECT 
        MONTH(datetime) AS month,
        SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
)
SELECT 
    r.month,
    r.revenue,
    e.expense,
    (r.revenue - e.expense) AS profit,
    CASE 
        WHEN (r.revenue - e.expense) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM revenue r
JOIN expenses_cte e ON r.month = e.month;


-- =========================================
-- Q4: Most profitable clinic per city (for a given month)
-- Example: February (month = 2)
-- =========================================
WITH profit_calc AS (
    SELECT 
        c.city,
        cs.cid,
        SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit,
        RANK() OVER (
            PARTITION BY c.city
            ORDER BY SUM(cs.amount) - COALESCE(SUM(e.amount), 0) DESC
        ) AS rnk
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e 
        ON cs.cid = e.cid 
        AND MONTH(e.datetime) = MONTH(cs.datetime)
    WHERE MONTH(cs.datetime) = 2 AND YEAR(cs.datetime) = 2021
    GROUP BY c.city, cs.cid
)
SELECT *
FROM profit_calc
WHERE rnk = 1;


-- =========================================
-- Q5: 2nd least profitable clinic per state (for a given month)
-- Example: February (month = 2)
-- =========================================
WITH profit_calc AS (
    SELECT 
        c.state,
        cs.cid,
        SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit,
        DENSE_RANK() OVER (
            PARTITION BY c.state
            ORDER BY SUM(cs.amount) - COALESCE(SUM(e.amount), 0) ASC
        ) AS rnk
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e 
        ON cs.cid = e.cid 
        AND MONTH(e.datetime) = MONTH(cs.datetime)
    WHERE MONTH(cs.datetime) = 2 AND YEAR(cs.datetime) = 2021
    GROUP BY c.state, cs.cid
)
SELECT *
FROM profit_calc
WHERE rnk = 2;