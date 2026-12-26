-- December 2026 Lao PDR Inflation Nowcast
-- Data: Bank of the Lao PDR monthly inflation (year-over-year), via Trading Economics, cross-checked with KPL

-- STEP 1: CREATE the data TABLE
DROP TABLE IF EXISTS inflation_monthly;
CREATE TABLE inflation_monthly (
	month_date TEXT PRIMARY KEY, 
	month_name TEXT,
	inflation_pct REAL
	);

-- STEP 2: Add the monthly data (Jan-Nov 2026)
INSERT INTO inflation_monthly (month_date, month_name, inflation_pct) VALUES
('2026-01-01','Jan',5.1),
('2026-02-01','Feb',6.2),
('2026-03-01','Mar',9.7),
('2026-04-01','Apr',10.2),
('2026-05-01','May',9.0),
('2026-06-01','Jun',7.4),
('2026-07-01','Jul',7.6),
('2026-08-01','Aug',7.7),
('2026-09-01','Sep',7.8),
('2026-10-01','Oct',7.7),
('2026-11-01','Nov',7.7);
	
-- Method 1, Naive (previous month = recent month) (i.e., December = November)
SELECT month_name, inflation_pct FROM inflation_monthly
ORDER by month_date DESC LIMIT 1;

-- Method 2, 3-month moving average 
SELECT month_name, inflation_pct,
avg (inflation_pct) OVER (ORDER BY month_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS  moving_avg_3m
FROM inflation_monthly; 

-- Method 3, Trend
-- STEP A: monthly change
SELECT month_name, month_date, inflation_pct, 
ROUND (inflation_pct - LAG (inflation_pct, 1) OVER (ORDER BY month_date), 2) AS changes
FROM inflation_monthly;

-- STEP B: average of Jul-Nov changes, added to November
SELECT ROUND (
  (SELECT inflation_pct FROM inflation_monthly ORDER BY month_date DESC LIMIT 1)
  + AVG(change), 2) AS trend_prediction
FROM (
  SELECT month_date,
  inflation_pct - LAG(inflation_pct, 1) OVER (ORDER BY month_date) AS change
  FROM inflation_monthly
  ORDER BY month_date DESC
  LIMIT 5
);

-- Save predictions
DROP TABLE IF EXISTS predictions ;
CREATE TABLE predictions (
	method TEXT,
	target_month TEXT,
	predicted_pct REAL
	);
INSERT INTO predictions (method, target_month, predicted_pct) VALUES
('Naive', '2026-12', 7.70),
('3-month average', '2026-12', 7.73),
('Trend', '2026-12', 7.76);

SELECT* From predictions;
