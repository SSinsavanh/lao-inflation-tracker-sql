# December 2026 Inflation Nowcast (SQL)

A nowcast (short-term prediction) of Lao PDR's December 2026 year-over-year, made before the official release, using 3 simple forecasting methods in SQL.

*Scope: a short-term SQL exercise using published monthly data, not an economic forecast*.

## Why
Financial models in kip depend on an inflation assumption. This project tests how well simple methods predict the next month, and places the result alongside ADB's full-year outlook for context. 

## Methods
| Method | Idea | Prediction |
|---|---|---|
| Naive (benchmark) | December = November | 7.70%|
| 3-month moving average (headline) | Average of Sep, Oct and Nov | 7.73%|
| Recent trend, drift (5-month window) | November + average monthly change since June | 7.76% |

*Headline prediction:** December 2026 inflation of about 7.73%.

## Context
For a wider view, the Asian Development Bank's *Asian Development Outlook (December 2026)* projects average inflation of 8.0% for 2026. ADB's outlook forecasts the full-year average and draws on broader factors such as energy prices, while this exercise estimates a single month using only past monthly inflation, so the two answer different questions. 

If December comes in near my headline estimate of 7.73%, the 2026 average would be about 7.82%, broadly in line with ADB's outlook.

## Results
*To be added after the official December figure is released: actual value, each method's error, and the final 2026 average.*

**Data:** Bank of the Lao PDR monthly inflation (year-over-year), via Trading Economics, cross-checked with KPL. Context: ADB, Asiain Development Outlook (December 2026).

**Methods reference:** Hyndman, R. J., & Athanasopoulos, G. (2021). *Forecasting: Principles and Practice* (3rd ed.), Section 5.2 (naive and drift methods). NIST *e-Handbook of Statistical Methods*, Section 6.4.2.1 (single moving average).

**SQL concepts used:** `ORDER BY` + `LIMIT`, `AVG() OVER (ROWS BETWEEN...)`, `LAG()`, subquery, `INSERT`.
