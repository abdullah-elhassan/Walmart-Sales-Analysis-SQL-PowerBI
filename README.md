# Walmart Sales Analysis | SQL & Power BI

Analysis of Walmart weekly sales data using SQL Server, Power Query, and Power BI.

## Problem
Walmart wants to understand which stores and departments sell the most, when sales peak, and whether store size alone explains sales performance.

## Data Source
Kaggle — Walmart Recruiting: Store Sales Forecasting  
https://www.kaggle.com/c/walmart-recruiting-store-sales-forecasting/data

Files used:
- `train.csv` → Sales table
- `stores.csv` → Stores table
- `features.csv` → Features table

License: Public competition data on Kaggle. Used for learning and portfolio demonstration only.

| Table | Description |
|---|---|
| Sales | Store, department, date, weekly sales, holiday flag |
| Stores | Store type and size |
| Features | Temperature, fuel price, markdowns, CPI, unemployment |

## Tools
- **SQL Server** — data exploration and quality profiling
- **Power Query** — data cleaning and transformation
- **Power BI** — data model, DAX measures, dashboard

## Steps
1. **Explore the data in SQL Server.** Checked row counts, NULLs, duplicates, zero and negative sales, and missing values by store, department, and week. See [`sql/01_data_exploration.sql`](sql/01_data_exploration.sql).
2. **Clean the data in Power Query.** Found 1,285 empty weekly sales values (approximately 0.3% of the data) in the SQL table. This matches the number of negative values (possible returns) in the source file. Replaced 1,266 of them with the average sales of the same store and department. The remaining 19 had no other sales history, so they remained blank.
3. **Build the data model in Power BI.** Sales is linked to Stores by store number and to Features by a composite key (Store + Date). A date table was added for time-intelligence calculations.
4. **Write DAX measures:** total sales, average weekly sales, store rank, department rank, sales contribution %, month-over-month growth %.
5. **Build a three-page dashboard:** Sales Overview, Store Performance, Department Performance.

## Dashboard
![Sales Overview](screenshots/01-sales-overview.JPG)
![Store Performance](screenshots/02-store-performance.JPG)
![Department Performance](screenshots/03-department-performance.JPG)

### Project Demo
[Watch the Walmart Sales Analysis Dashboard on LinkedIn](https://www.linkedin.com/posts/abdullah-elhassan-413576244_powerbi-sql-dataanalytics-ugcPost-7532454674969305088-hIno/)

## Key Results
- Total sales were approximately **$6.74 billion**.
- Store type A contributed **64.28%** of total sales.
- Store 20 was the top store, with approximately **$301.5 million**.
- Department 92 was the top department, with approximately **$483.94 million**.
- Sales showed recurring increases during the available late-November and December holiday periods; the highest recorded week reached approximately **$80.9 million**.
- Larger stores generally tend to generate higher sales, but some smaller stores achieved comparable sales — store size alone is not enough to evaluate performance.

## Recommendations
- Plan more stock and staff before late November and December, because sales peak in this period.
- Study the best-performing small stores to learn why they perform well.

## Limitations
- The empty values likely represent negative sales in the source file. Replacing them with the store-department average removes the effect of possible returns and slightly overstates net sales.
- The average also ignores seasonality.
- 19 rows had no other sales history for their store and department, so they remained empty.
- 73 rows with zero sales were kept as they are.
- SQL was used only for data exploration; cleaning, modeling, and visualization were done in Power Query and Power BI.

## Files
- `sql/01_data_exploration.sql` — SQL queries for data exploration
- `screenshots/` — dashboard images
