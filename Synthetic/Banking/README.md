# Banking Cash Flow

A banking analyst needs to explain where recorded cash enters and leaves the accounts, which categories account for the most outflow, and how net flow varies over time.

[Business questions](questions.txt) · [SQL solution](solution.sql)

## Findings

| Metric | Result |
| --- | ---: |
| Recorded transactions | 300 |
| Accounts | 30 |
| Gross movement | 151,886.64 |
| Net cash flow | −60,182.74 |

**Rent** was the largest outflow category at 17,908.13, followed by utilities at 17,640.52. Amounts use source units.

## Data and reproducibility

The included synthetic personal finance CSV is at transaction grain. Direction follows the signed Amount field. A negative net flow in this snapshot is a transaction summary and cannot establish credit risk.

Install the [DuckDB CLI](https://duckdb.org/docs/stable/clients/cli/overview) and run `duckdb < solution.sql` from this project folder.
