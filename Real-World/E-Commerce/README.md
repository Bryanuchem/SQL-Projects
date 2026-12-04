# Online Retail Customer Analysis

A retailer wants to understand order value, repeat purchasing, and customer segments so it can prioritize retention efforts.

[Business questions](questions.txt) · [SQL solution](solution.sql)

## Findings

| Metric | Result |
| --- | ---: |
| Identified customers | 4,338 |
| Positive-value orders | 18,532 |
| Average order value | £480.87 |
| Repeat customers | 2,845 |

About **66%** of identified customers placed more than one included order. The mean gap between successive orders was **40 calendar days** across observed repeat-purchase intervals.

## Data and reproducibility

[UCI Online Retail](https://archive.ics.uci.edu/dataset/352/online+retail) by Daqing Chen, CC BY 4.0. The recovered queries reference matching fields such as CustomerID, Quantity and UnitPrice. The exact original CSV could not be independently confirmed. This case study uses the documented UCI release and computes fresh results from it. Analysis is for identified customers and completed positive-value sales lines. Return and cancellation rows are excluded, so spend is gross rather than net of returns.

From this project folder, fetch the UCI source workbook and generate the normalized CSV.

```sh
python -m pip install "openpyxl>=3.1,<4"
python prepare_data.py
duckdb < solution.sql
```
