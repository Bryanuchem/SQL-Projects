# Sakila Rental Operations

A video rental chain wants to compare store activity, understand which film categories drive rentals, and identify returning and high-value customers.

[Business questions](questions.txt) · [SQL solution](solution.sql)

## Findings

| Inventory store | Rentals | Linked payments |
| --- | ---: | ---: |
| Store 2 | 8,121 | 33,726.77 |
| Store 1 | 7,923 | 33,679.79 |

**Sports** was the most rented category at 1,179 rentals. All 599 customers with a rental had at least two rentals in this sample.

## Data and reproducibility

[Oracle Sakila sample database](https://dev.mysql.com/doc/sakila/en/), version 1.5. The included schema and seed data are licensed by Oracle as described in their headers. Store attribution uses the rental inventory store. Payment totals use the actual payment records.

From this project folder, load the included schema and data into a local MySQL 8 instance. The included scripts and solutions were verified on MariaDB 11.8. The schema script recreates the `sakila` database, so use a dedicated instance or one where that database can safely be replaced.

```sh
mysql -u root -p < sakila-schema.sql
mysql -u root -p < sakila-data.sql
mysql -u root -p --table < solution.sql
```
