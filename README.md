# SQL Data Analysis Portfolio

Six case studies covering retail sales, customer behavior, financial transactions, and social engagement. Start with a business question, then follow the numbered SQL answers and reproduce the results with the documented data.

| Case study | Business focus | SQL techniques |
| --- | --- | --- |
| [Walmart Sales](Real-World/WallMart/) | Store performance, holidays, and quarter-over-quarter changes | Time aggregation, ranking, lag comparisons |
| [Banking Cash Flow](Synthetic/Banking/) | Cash movement, spending categories, and account balances | Conditional filters, running totals, latest-row selection |
| [Social Media Engagement](Synthetic/Social-Media/) | Platform, format, and timing comparisons | Grouped metrics, denominators, partitioned ranking |
| [Personal Finance Transactions](Synthetic/Finance/) | Recorded inflows, outflows, and balances | Signed measure construction, conditional aggregation |
| [Sakila Rental Operations](Real-World/Sakila/) | Film demand, store activity, and customer value | Multi-table joins, pre-aggregation, customer ranking |
| [Online Retail Customer Analysis](Real-World/E-Commerce/) | Order value, repeat purchasing, and customer segmentation | Order-grain aggregation, lag, tie-aware RFM scoring |

### Featured finding from Walmart

![Regular versus holiday weekly sales](Real-World/WallMart/finding.png)

> Average weekly sales were 7.8% higher during flagged holiday weeks.

Banking, Finance, and Social Media use synthetic data. Sakila uses Oracle’s sample database. Refer to the project READMEs for sources, assumptions, and database setup.

[2026 e-commerce SQL practice](Practice/E-Commerce-2026/) · [Python portfolio](https://github.com/Bryanuchem/Python-Projects)

[Original numbered SQL exercises](https://github.com/Bryanuchem/SQL-Projects/tree/da0eca6fef03d900316bacdf33aeff223d82b5a2)
