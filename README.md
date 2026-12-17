# Lao PDR Inflation Tracker (SQL)

A small SQLite project that stores Laos's monthly inflation for January to November 2026 and answers five questions an analyst would ask.

**Data:** Lao Statistics Bureau, year-on-year CPI inflation, as reported by KPL, Vientiane Times and The Star.
**How to run:** Open `Lao_Inflation_2026_Project.sql` in DB Browser for SQLite (Execute SQL tab) or sqliteonline.com, and run it.

## Results

| Question | SQL used | Result |
|---|---|---|
| 1. Average inflation, Jan–Nov 2026 | `AVG` | **7.83%**, above the central bank's goal of keeping the 2026 average below 7% |
| 2. Peak month | `ORDER BY` + `LIMIT` | **April, 10.2%**, during the global fuel price shock |
| 3. Months above the 7% goal | `CASE`, `WHERE`, `COUNT` | **9 of 11 months** (every month from March on) |
| 4. Month-on-month change | `LAG` window function | Biggest jump: **+3.5 points in March**. Biggest fall: **−1.6 points in June** |
| 5. First half vs second half | `CASE` + `AVG` + `GROUP BY` | **Jan–Jun: 7.93%**, **Jul–Nov: 7.70%** |

## Takeaway

Inflation spiked with the fuel shock in March and April, eased sharply in May and June, and has been flat near 7.7% since July. It remains above the central bank's 7% goal, so business plans set in kip should include an inflation assumption rather than treat prices as stable.
