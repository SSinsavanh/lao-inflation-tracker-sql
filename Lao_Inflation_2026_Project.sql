-- Lao PDR Inflation Tracker, January to November 2026
-- Data: Bank of the Lao PDR monthly inflation (year-on-year), via Trading Economics, cross-checked with KPL

-- STEP 1: Create the table
DROP TABLE IF EXISTS inflation_monthly;

CREATE TABLE inflation_monthly (
    month_date    TEXT PRIMARY KEY,   -- first day of the month
    month_name    TEXT,               -- short label
    inflation_pct REAL                -- year-on-year inflation, %
);

-- STEP 2: Load the data
INSERT INTO inflation_monthly (month_date, month_name, inflation_pct) VALUES
    ('2026-01-01', 'Jan',  5.1),
    ('2026-02-01', 'Feb',  6.2),
    ('2026-03-01', 'Mar',  9.7),
    ('2026-04-01', 'Apr', 10.2),
    ('2026-05-01', 'May',  9.0),
    ('2026-06-01', 'Jun',  7.4),
    ('2026-07-01', 'Jul',  7.6),
    ('2026-08-01', 'Aug',  7.7),
    ('2026-09-01', 'Sep',  7.8),
    ('2026-10-01', 'Oct',  7.7),
    ('2026-11-01', 'Nov',  7.7);

-- QUERY 1: Average inflation so far in 2026
SELECT ROUND(AVG(inflation_pct), 2) AS avg_inflation_pct
FROM inflation_monthly;

-- QUERY 2: Month with the highest inflation
SELECT month_name, inflation_pct
FROM inflation_monthly
ORDER BY inflation_pct DESC
LIMIT 1;

-- QUERY 3: Months above the central bank's 7% goal
SELECT
    month_name,
    inflation_pct,
    CASE
        WHEN inflation_pct > 7 THEN 'Above 7% goal'
        ELSE 'At or below goal'
    END AS vs_goal
FROM inflation_monthly
ORDER BY month_date;

-- QUERY 4: Change from the previous month (percentage points)
SELECT
    month_name,
    inflation_pct,
    ROUND(inflation_pct - LAG(inflation_pct) OVER (ORDER BY month_date), 1)
        AS change_pp
FROM inflation_monthly
ORDER BY month_date;

--Query 5: find Jan-Jun avg vs Jul-Nov avg
SELECT
ROUND(AVG(inflation_pct), 2) AS avg_inflation,
CASE
WHEN month_date < '2026-07-01' THEN 'Jan-Jun'
ELSE 'Jul-Nov'
END AS period
FROM inflation_monthly
GROUP BY period;
