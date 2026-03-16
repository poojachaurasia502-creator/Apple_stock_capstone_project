 create database apple_data;
USE Apple_data;
 CREATE TABLE apple_stock (
    Date DATE,
    Adj_Close FLOAT,
    Close FLOAT,
    High FLOAT,
    Low FLOAT,
    Open FLOAT,
    Volume BIGINT,
    Daily_Return FLOAT,
    MA_7 FLOAT,
    MA_30 FLOAT,
    Volatility_7 FLOAT
);

CREATE DATABASE Apple_stock;
USE Apple_stock;
SELECT * FROM apple_stock LIMIT 10;
# -waq 1. Find highest closing price:
SELECT MAX(Close) AS Highest_Close FROM apple_stock;

# waq 2.Monthly average closing price?
 SELECT DATE_FORMAT(Date, '%Y-%m') AS Month,
       AVG(Close) AS Avg_Close
FROM apple_stock
GROUP BY Month
ORDER BY Month;
#-------------- Advanced SQL Analysis Ideas-----------------------
# waq 3.Rolling averages (moving averages):
#  30 day moving average,for trend analysis.
  SELECT Date,
       AVG(Close) OVER (ORDER BY Date ROWS BETWEEN 29 PRECEDING AND CURRENT ROW) AS
       MA30
FROM apple_stock;

# waq 4- Yearly performance summary:
SELECT YEAR(Date) AS Year,
       AVG(Close) AS Avg_Close,
       MAX(Close) AS Max_Close,
       MIN(Close) AS Min_Close
FROM apple_stock
GROUP BY YEAR(Date)
ORDER BY Year;

# waq 5.Volatility check (standard deviation of returns):
SELECT YEAR(Date) AS Year,
       STDDEV((Close - Open) / Open * 100) AS Volatility
FROM apple_stock
GROUP BY YEAR(Date);
 #waq 6. Price movement-- Days where closing price was higher than opening
SELECT Date, Open, Close
FROM apple_stock;
 #waq 7.-- Calculate daily percent change in closing price
SELECT 
    Date,
    Close,
    LAG(Close) OVER (ORDER BY Date) AS prev_close,
    ROUND(((Close - LAG(Close) OVER (ORDER BY Date)) / LAG(Close) OVER (ORDER BY Date)) * 100, 2) AS daily_return_pct
FROM apple_stock
ORDER BY Date;
#waq 8.-- Calculate daily percent change in closing price
SELECT 
    Date,
    Close,
    LAG(Close) OVER (ORDER BY Date) AS prev_close,
    ROUND(((Close - LAG(Close) OVER (ORDER BY Date)) / LAG(Close) OVER (ORDER BY Date)) * 100, 2) AS daily_return_pct
FROM apple_stock
ORDER BY Date;
#waq 9.- Calculate daily percent change in closing price
SELECT 
    Date,
    Close,
    LAG(Close) OVER (ORDER BY Date) AS prev_close,
    ROUND(((Close - LAG(Close) OVER (ORDER BY Date)) / LAG(Close) OVER (ORDER BY Date)) * 100, 2) AS daily_return_pct
FROM apple_stock
ORDER BY Date;
#waq 10.Calculate daily percent change in closing price
SELECT 
    Date,
    Close,
    LAG(Close) OVER (ORDER BY Date) AS prev_close,
    ROUND(((Close - LAG(Close) OVER (ORDER BY Date)) / LAG(Close) OVER (ORDER BY Date)) * 100, 2) AS daily_return_pct
FROM apple_stock
ORDER BY Date;
 
#waq11. 20-day moving average of closing price
SELECT 
    Date,
    Close,
    ROUND(AVG(Close) OVER (ORDER BY Date ROWS BETWEEN 19 PRECEDING AND CURRENT ROW),
    2) AS ma_20
FROM apple_stock
ORDER BY Date;
 #waq 12.  20-day rolling volatility of daily returns
WITH returns AS (
    SELECT 
        Date,
        ROUND(((Close - LAG(Close) OVER (ORDER BY Date)) / LAG(Close)
        OVER (ORDER BY Date)) * 100, 2) AS daily_return_pct
    FROM apple_stock
)
SELECT 
    Date,
    ROUND(STDDEV(daily_return_pct) OVER (ORDER BY Date ROWS BETWEEN 19 PRECEDING AND CURRENT ROW), 2) AS rolling_volatility
FROM returns
ORDER BY Date;
 #waq13. Compare 50-day and 200-day moving averages
SELECT 
    Date,
    ROUND(AVG(Close) OVER (ORDER BY Date ROWS BETWEEN 49 PRECEDING AND CURRENT ROW), 2) AS ma_50,
    ROUND(AVG(Close) OVER (ORDER BY Date ROWS BETWEEN 199 PRECEDING AND CURRENT ROW), 2) AS ma_200
FROM apple_stock
ORDER BY Date;
# waq 14.When MA50 > MA200 → bullish (Golden Cross). When MA50 < MA200 → bearish (Death Cross).
## Best & Worst Months
WITH monthly_returns AS (
    SELECT 
        YEAR(Date) AS year,
        MONTH(Date) AS month,
        ROUND(((MAX(Close) - MIN(Close)) / MIN(Close)) * 100, 2) AS monthly_return_pct
    FROM apple_stock
    GROUP BY YEAR(Date), MONTH(Date)
)
SELECT * 
FROM monthly_returns
ORDER BY monthly_return_pct DESC;
#waq 15.Detecting High-Volume Breakouts
SELECT 
    Date, Close, Volume
FROM apple_stock
WHERE Volume > 2 * (SELECT AVG(Volume) FROM apple_stock)
ORDER BY Volume DESC;




