-- Personal Finance Transactions

CREATE OR REPLACE VIEW transactions AS
   SELECT *, CASE Direction WHEN 'Inflow' THEN Amount WHEN 'Outflow' THEN -Amount END AS signed_amount
   FROM read_csv_auto('updated_finance_dataset.csv');

-- 1. How many transactions occurred, and what were gross and net flows?
SELECT COUNT(*) AS transactions, COUNT(DISTINCT AccountID) AS accounts,
       ROUND(SUM(Amount), 2) AS gross_movement, ROUND(SUM(signed_amount), 2) AS net_flow
FROM transactions;

-- 2. Which categories account for the largest total outflows?
SELECT Category, COUNT(*) AS transactions, ROUND(SUM(Amount), 2) AS outflow,
       ROUND(AVG(Amount), 2) AS avg_outflow
FROM transactions WHERE Direction = 'Outflow' GROUP BY Category ORDER BY outflow DESC;

-- 3. How much came in and went out per month?
SELECT DATE_TRUNC('month', Date) AS month_start,
       ROUND(SUM(CASE WHEN Direction = 'Inflow' THEN Amount ELSE 0 END), 2) AS inflow,
       ROUND(SUM(CASE WHEN Direction = 'Outflow' THEN Amount ELSE 0 END), 2) AS outflow,
       ROUND(SUM(signed_amount), 2) AS net_flow
FROM transactions GROUP BY month_start ORDER BY month_start;

-- 4. Which accounts retained the most net cash over the observed period?
SELECT AccountID, COUNT(*) AS transactions, ROUND(SUM(signed_amount), 2) AS net_flow
FROM transactions GROUP BY AccountID ORDER BY net_flow DESC, AccountID LIMIT 10;

-- 5. What is the average latest observed balance by account type?
WITH latest AS (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY AccountID ORDER BY Date DESC, TransactionID DESC
    ) AS observation
    FROM transactions
)
SELECT AccountType, COUNT(*) AS accounts, ROUND(AVG(BalanceAfter), 2) AS avg_latest_balance
FROM latest WHERE observation = 1 GROUP BY AccountType ORDER BY avg_latest_balance DESC;
