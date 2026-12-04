# Walmart Sales

A retail planning team wants to compare store performance, understand holiday and seasonal demand, and identify changes that merit investigation.

[Business questions](questions.txt) · [SQL solution](solution.sql)

## Findings

![Average sales per store-week for regular and holiday weeks](finding.png)

| Week type | Store-weeks | Average weekly sales |
| --- | ---: | ---: |
| Regular | 5,985 | 1,041,256 |
| Holiday | 450 | 1,122,888 |

Average sales were about **7.8% higher in holiday weeks**. Store 20 led overall at **301.4 million** across 143 observed weeks. The holiday comparison describes association.

## Data and reproducibility

The included CSV provides one weekly sales observation per store and date. Quarter-over-quarter comparisons use quarters with 13 observed weeks in both periods so partial boundary quarters do not drive growth estimates.

Install the [DuckDB CLI](https://duckdb.org/docs/stable/clients/cli/overview) and run `duckdb < solution.sql` from this project folder.
