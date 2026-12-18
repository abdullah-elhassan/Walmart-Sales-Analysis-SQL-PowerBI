/* ============================================================
   Walmart Sales Analysis: Data exploration (T-SQL, SQL Server)
   Database: Walmart_Analysis
   Tables:   dbo.Sales    (Store, Dept, Date, Weekly_Sales, IsHoliday)
             dbo.Stores   (Store, Type, Size)
             dbo.Features (Store, Date, Temperature, Fuel_Price, MarkDown1-5, CPI, Unemployment, IsHoliday)

   I used SQL Server to explore the data and check its quality
   before the analysis. The cleaning, the data model and the
   dashboard were done in Power Query and Power BI.
   Run each query on its own.
   ============================================================ */

USE Walmart_Analysis;
-- 1.1 Row count of each table
SELECT 'Sales' AS Table_Name, COUNT(*) AS TotalRows
FROM dbo.Sales

UNION ALL

SELECT 'Features', COUNT(*)
FROM dbo.Features

UNION ALL

SELECT 'Stores', COUNT(*)
FROM dbo.Stores;

-- 1.2 Scope of the data: stores, departments, weeks, date range
SELECT
    COUNT(DISTINCT Store) AS Stores_Count,
    COUNT(DISTINCT Dept)  AS Departments_Count,
    COUNT(DISTINCT Date)  AS Weeks_Count,
    MIN(Date) AS First_Date,
    MAX(Date) AS Last_Date
FROM dbo.Sales;

-- 1.3 NULL check: non-null count of each column in Sales
SELECT
    COUNT(*) AS TotalRows,
    COUNT(Store) AS Store_NotNull,
    COUNT(Dept) AS Dept_NotNull,
    COUNT(Date) AS Date_NotNull,
    COUNT(Weekly_Sales) AS Weekly_Sales_NotNull,
    COUNT(IsHoliday) AS Holiday_NotNull
FROM dbo.Sales;

-- 1.4 Duplicate rows (same store, department and week)
SELECT
    Store,
    Dept,
    Date,
    COUNT(*) AS Duplicate_Count
FROM dbo.Sales
GROUP BY
    Store,
    Dept,
    Date
HAVING COUNT(*) > 1
ORDER BY Duplicate_Count DESC;

-- 1.5 Basic statistics of Weekly_Sales, with negative and zero counts
SELECT
    MIN(Weekly_Sales) AS Minimum_Sales,
    MAX(Weekly_Sales) AS Maximum_Sales,
    AVG(Weekly_Sales) AS Average_Sales,
    SUM(CASE WHEN Weekly_Sales < 0 THEN 1 ELSE 0 END) AS Negative_Sales,
    SUM(CASE WHEN Weekly_Sales = 0 THEN 1 ELSE 0 END) AS Zero_Sales
FROM dbo.Sales;

-- 1.6 Negative sales rows (sample)
SELECT TOP 20
    Store,
    Dept,
    Date,
    Weekly_Sales,
    IsHoliday
FROM dbo.Sales
WHERE Weekly_Sales < 0
ORDER BY Weekly_Sales;

-- 1.7 Zero sales rows
SELECT
    Store,
    Dept,
    Date,
    Weekly_Sales,
    IsHoliday
FROM dbo.Sales
WHERE Weekly_Sales = 0
ORDER BY Store, Dept, Date;

-- 1.8 Zero sales percentage for each store and department
SELECT
    Store,
    Dept,
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN Weekly_Sales = 0 THEN 1 ELSE 0 END) AS Zero_Sales_Rows,
    CAST(
        100.0 * SUM(CASE WHEN Weekly_Sales = 0 THEN 1 ELSE 0 END)
        / COUNT(*) AS DECIMAL(6,2)
    ) AS Zero_Sales_Percentage
FROM dbo.Sales
GROUP BY Store, Dept
HAVING SUM(CASE WHEN Weekly_Sales = 0 THEN 1 ELSE 0 END) > 0
ORDER BY Zero_Sales_Percentage DESC;

-- 1.9 Total number of missing sales values
SELECT
    COUNT(*) AS Missing_Sales_Rows
FROM dbo.Sales
WHERE Weekly_Sales IS NULL;

-- 1.10 Sample of the missing rows
SELECT TOP 20
    Store,
    Dept,
    Date,
    Weekly_Sales,
    IsHoliday
FROM dbo.Sales
WHERE Weekly_Sales IS NULL
ORDER BY Date;

-- 1.11 Missing values by store (count)
SELECT
    Store,
    COUNT(*) AS Missing_Count
FROM dbo.Sales
WHERE Weekly_Sales IS NULL
GROUP BY Store
ORDER BY Missing_Count DESC;

-- 1.12 Missing values by store (percentage)
SELECT
    Store,
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN Weekly_Sales IS NULL THEN 1 ELSE 0 END) AS Missing_Rows,
    CAST(
        100.0 * SUM(CASE WHEN Weekly_Sales IS NULL THEN 1 ELSE 0 END)
        / COUNT(*) AS DECIMAL(6,2)
    ) AS Missing_Percentage
FROM dbo.Sales
GROUP BY Store
ORDER BY Missing_Percentage DESC;

-- 1.13 Missing values by department (percentage)
SELECT
    Dept,
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN Weekly_Sales IS NULL THEN 1 ELSE 0 END) AS Missing_Rows,
    CAST(
        100.0 * SUM(CASE WHEN Weekly_Sales IS NULL THEN 1 ELSE 0 END)
        / COUNT(*) AS DECIMAL(6,2)
    ) AS Missing_Percentage
FROM dbo.Sales
GROUP BY Dept
ORDER BY Missing_Percentage DESC;

-- 1.14 Missing values by department and store
SELECT
    Dept,
    Store,
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN Weekly_Sales IS NULL THEN 1 ELSE 0 END) AS Missing_Rows,
    CAST(
        100.0 * SUM(CASE WHEN Weekly_Sales IS NULL THEN 1 ELSE 0 END)
        / COUNT(*) AS DECIMAL(6,2)
    ) AS Missing_Percentage
FROM dbo.Sales
GROUP BY Dept, Store
HAVING SUM(CASE WHEN Weekly_Sales IS NULL THEN 1 ELSE 0 END) > 0
ORDER BY Dept, Missing_Percentage DESC;

-- 1.15 Missing values by week
SELECT
    Date,
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN Weekly_Sales IS NULL THEN 1 ELSE 0 END) AS Missing_Rows
FROM dbo.Sales
GROUP BY Date
HAVING SUM(CASE WHEN Weekly_Sales IS NULL THEN 1 ELSE 0 END) > 0
ORDER BY Date;
