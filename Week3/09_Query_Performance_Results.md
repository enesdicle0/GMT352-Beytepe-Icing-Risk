# Query performance on the Beytepe campus dataset

**GMT 352 · Week 3 · Enes Dicle**  
PostgreSQL 15 · pgAdmin 4 · 22 December 2026

I compared the plans for the [six analysis queries](./08_Analysis_Queries.sql) using [EXPLAIN and EXPLAIN ANALYZE](./09_Query_Performance_Analysis.sql). The table shows one run per query. Execution times ranged from **0.154 ms** for maintenance records to **13.752 ms** for the icing risk distribution.

| Query | Est. cost | Est. rows | Actual rows | Planning (ms) | Execution (ms) |
|:---|---:|---:|---:|---:|---:|
| Q1 · Icing risk by class | 1072.91 | 5 | 5 | 1.975 | 13.752 |
| Q2 · Winter maintenance priorities | 536.70 | 3 | 2 | 0.606 | 5.552 |
| Q3 · Top 10 priority paths | 536.96 | 10 | 10 | 1.268 | 7.182 |
| Q4 · Top 5 hours by mean risk | 381.32 | 5 | 5 | 0.345 | 5.206 |
| Q5 · Simulated maintenance by status | 6.13 | 3 | 3 | 0.125 | 0.154 |
| Q6 · Simulated hazard reports by status | 220.44 | 3 | 3 | 0.187 | 3.075 |

Cost is the planner’s estimate in PostgreSQL cost units. The row counts refer to the final query output. Planning and execution times are separate measurements and can vary between runs.

## What the plans show

- **Q1 and Q5.** Q1 read the risk map twice to calculate the length of each risk class and the total length of the network. Q5 scanned 200 simulated maintenance records in a single table and grouped them by status.
- **Q2.** PostgreSQL estimated three priority groups. The 308 paths formed two groups because 168 had High priority and 140 had Medium priority. No path had Low priority.
- **Q4.** The final count of five rows matched the estimate because the query used `LIMIT 5`. Before that step, PostgreSQL estimated 944 hourly groups. The 10,472 assessments actually covered 34 hours.
