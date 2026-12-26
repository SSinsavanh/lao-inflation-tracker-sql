CREATE TABLE IF NOT EXISTS predictions (
	method	TEXT,
	target_month TEXT,
	predicted_pct REAL
) ; 
-- Method 1: Naive (previous month = recent month), here we use (December = November)
SELECT month_name, inflation_pct
FROM inflation_monthly
ORDER by month_date DESC LIMIT 1;

-- Method 2: 3-month moving average (latest month only)
SELECT month_name, inflation_pct,
ROUND (AVG (inflation_pct) OVER (ORDER BY month_date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW, 2) AS  moving_avg_3m
FROM inflation_monthly; 
ORDER BY month_date DESC
LIMIT 1;

-- Method 3: Recent trend (latest month + average of the last 5 changes)
-- STEP A: monthly change (check)
SELECT month_name, month_date, inflation_pct, 
ROUND (inflation_pct - LAG (inflation_pct, 1) OVER (ORDER BY month_date), 2) AS change
FROM inflation_monthly;

-- STEP B: latest month + average of the last 5 changes
SELECT ROUND (
	(SELECT inflation_pct FROM inflation_monthly ORDER BY month_date DESC LIMIT 1)
	+ AVG (change), 2) AS trend_prediction
FROM (
	SELECT month_date,
	inflation_pct - LAG (inflation_pct, 1) OVER (ORDER BY month_date) AS change
	FROM inflation_monthly
	ORDER BY month_date DESC
	LIMIT 5
	);

INSERT INTO predictions (method, target_month, predicted_pct) VALUES
('Naive', '2026-12', 7.70),
('3-month average', '2026-12', 7.73),
('Trend', '2026-12', 7.76);

SELECT* From predictions;
