-- Banking Cash Flow

CREATE OR REPLACE VIEW transactions AS SELECT * FROM read_csv_auto('PersonalFinanceData.csv');

-- 1. How many transactions and accounts are represented, and how much money moved?
SELECT COUNT(*) AS transactions, COUNT(DISTINCT AccountID) AS accounts,
       ROUND(SUM(ABS(Amount)), 2) AS gross_movement, ROUND(SUM(Amount), 2) AS net_flow
FROM transactions;

-- 2. Which categories account for the greatest cash outflow?
SELECT Category, COUNT(*) AS transactions, ROUND(-SUM(Amount), 2) AS outflow
FROM transactions WHERE Amount < 0 GROUP BY Category ORDER BY outflow DESC;

-- 3. What are the daily net flow and running cumulative flow?
WITH daily AS (
    SELECT Date, SUM(Amount) AS net_flow FROM transactions GROUP BY Date
)
SELECT Date, ROUND(net_flow, 2) AS net_flow,
       ROUND(SUM(net_flow) OVER (ORDER BY Date ROWS UNBOUNDED PRECEDING), 2) AS running_flow
FROM daily ORDER BY Date;

-- 4. Which accounts had the largest negative net flows?
SELECT AccountID, COUNT(*) AS transactions, ROUND(SUM(Amount), 2) AS net_flow
FROM transactions GROUP BY AccountID HAVING SUM(Amount) < 0
ORDER BY net_flow, AccountID LIMIT 10;

-- 5. What are the latest observed balances by account type?
WITH latest AS (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY AccountID ORDER BY Date DESC, TransactionID DESC
    ) AS observation
    FROM transactions
)
SELECT AccountType, COUNT(*) AS accounts, ROUND(AVG(BalanceAfter), 2) AS avg_latest_balance
FROM latest WHERE observation = 1 GROUP BY AccountType ORDER BY avg_latest_balance DESC;
