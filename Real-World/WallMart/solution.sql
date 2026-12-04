-- Walmart Sales

CREATE OR REPLACE VIEW sales AS SELECT * FROM read_csv_auto('walmart-sales-dataset-of-45stores.csv');

-- 1. Which stores lead on total and average weekly sales?
SELECT store, COUNT(*) AS weeks, ROUND(SUM(weekly_sales), 2) AS total_sales,
       ROUND(AVG(weekly_sales), 2) AS avg_weekly_sales
FROM sales GROUP BY store ORDER BY total_sales DESC;

-- 2. What are average weekly sales in holiday and regular weeks?
SELECT holiday_flag, COUNT(*) AS store_weeks, ROUND(AVG(weekly_sales), 2) AS avg_weekly_sales
FROM sales GROUP BY holiday_flag ORDER BY holiday_flag;

-- 3. Which calendar months generate the strongest average weekly sales?
SELECT MONTH(date) AS calendar_month, COUNT(*) AS store_weeks,
       ROUND(AVG(weekly_sales), 2) AS avg_weekly_sales
FROM sales GROUP BY calendar_month ORDER BY calendar_month;

-- 4. What were the three highest-sales weeks within each store?
WITH ranked AS (
    SELECT store, date, weekly_sales,
           ROW_NUMBER() OVER (PARTITION BY store ORDER BY weekly_sales DESC, date) AS position
    FROM sales
)
SELECT * FROM ranked WHERE position <= 3 ORDER BY store, position;

-- 5. How do comparable quarters change within each store?
WITH quarterly AS (
    SELECT store, DATE_TRUNC('quarter', date) AS quarter_start,
           COUNT(*) AS weeks, SUM(weekly_sales) AS sales_total
    FROM sales GROUP BY store, quarter_start
), comparisons AS (
    SELECT *, LAG(sales_total) OVER history AS previous_sales,
           LAG(weeks) OVER history AS previous_weeks,
           LAG(quarter_start) OVER history AS previous_quarter
    FROM quarterly WINDOW history AS (PARTITION BY store ORDER BY quarter_start)
)
SELECT store, quarter_start, ROUND(sales_total, 2) AS sales_total,
       ROUND(100 * (sales_total - previous_sales) / NULLIF(previous_sales, 0), 2) AS growth_pct
FROM comparisons
WHERE weeks = 13 AND previous_weeks = 13
  AND quarter_start = previous_quarter + INTERVAL '3 months'
ORDER BY store, quarter_start;
