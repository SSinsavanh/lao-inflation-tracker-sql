*In progress. Result will be posted soon :)*

# December 2026 Inflation Nowcast (SQL)

A prediction of Lao PDR's December 2026 year-on-year, made before the official release, using 3 simple forecasting methods in SQL.

## Why
Financial models in kip depend on an inflation assumption. This project tests how well simple methods predict the next month, and checks ADB's full-year 2026 forecast of 8.0%

## Methods
| Method | Idea | Prediction |
|---|---|---|
| Naive (benchmark) | December = November | ___%|
| 3-month moving average (headline) | Average of Sep, Oct and Nov | ___%|
| Recent trend | November + average monthly change sicne June | ___% |

*Headline prediction:** December 2026 inflation of about ___%.

## Check Against ADB
ADB forecasts 8.0% for the 2026 annual average. With January-November averaging 7.83%, December would need to reach about **9.9%** for the full year to hit **8.0%**. My methods suggest a full-year average of about ___%, slightly below ADB's forecast. 

## Results
*To be added after the official December figure is released: actual value, each method's error, and the final 2026 average.*

**Data:** Bank of the Lao PDR monthly inflation (year-on-year), via Trading Economics, cross-checked with KPL. Forecast: ADB, Asiain Development Outlook (December 2026).

**SQL concepts used:** `ORDER BY` + `LIMIT`, `AVG() OVER (ROWS BETWEEN...)`, `LAG()`.
