# Personal Finance Transactions

A finance analyst wants to reconcile inflows and outflows, locate high-spend categories, and understand how recorded balances vary by account type.

[Business questions](questions.txt) · [SQL solution](solution.sql)

## Findings

| June 2025 cash flow | Amount |
| --- | ---: |
| Inflow | 17,690,194.36 |
| Outflow | 19,966,498.59 |
| Net | −2,276,304.23 |

**Education** was the largest outflow category at 3,749,462.76. The file covers one calendar month. Amounts use source units.

## Data and reproducibility

The included synthetic finance CSV stores unsigned Amount values with a separate Direction field. Latest balance uses the last observation per account, with TransactionID breaking same-date ties.

Install the [DuckDB CLI](https://duckdb.org/docs/stable/clients/cli/overview) and run `duckdb < solution.sql` from this project folder.
