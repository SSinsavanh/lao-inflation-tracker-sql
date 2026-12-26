CREATE TABLE IF NOT EXISTS predictions (
	method	TEXT,
	target_month TEXT,
	predicted_pct REAL
) ; 
-- Method 1, Naive (previous month = recent month)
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
SELECT ROUND (7.7 + AVG (change), 2) AS trend_prediction 
FROM (
	SELECT month_name, month_date, inflation_pct, 
	ROUND (inflation_pct - LAG (inflation_pct, 1) OVER (ORDER BY month_date), 2) AS change
	FROM inflation_monthly
	)
	WHERE month_date >= '2026-07-01' ; 

INSERT INTO predictions (method, target_month, predicted_pct) VALUES
('Naive', '2026-12', 7.70),
('3-month average', '2026-12', 7.73),
('Trend', '2026-12', 7.76);

SELECT* From predictions;
