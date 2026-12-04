# Social Media Engagement

A content team wants to compare engagement across platforms and formats and identify posting windows worth testing.

[Business questions](questions.txt) · [SQL solution](solution.sql)

## Findings

| Platform | Posts | Mean engagements per post |
| --- | ---: | ---: |
| Instagram | 151 | 68.32 |
| TikTok | 173 | 67.97 |
| Twitter | 176 | 67.37 |

The platform averages differ by less than one engagement per post. At 13:00, 20 posts averaged 72.4 engagements, the highest hourly average among hours with at least 10 posts.

## Data and reproducibility

The included synthetic CSV contains one row per post. Engagement counts likes, shares and comments. Comparisons are descriptive and use observed posts as denominators.

Install the [DuckDB CLI](https://duckdb.org/docs/stable/clients/cli/overview) and run `duckdb < solution.sql` from this project folder.
