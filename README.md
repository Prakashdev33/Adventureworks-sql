# AdventureWorks SQL Queries

A curated collection of T-SQL queries written against Microsoft's **AdventureWorks2017** sample database (SQL Server). The queries progress from basic single-table selects to multi-join analytical models covering products, customers, and sales profitability.

## Repository structure

| Folder | Focus | Queries |
| --- | --- | --- |
| [`01-person-and-business-entity`](01-person-and-business-entity) | Person and BusinessEntity basics, joins, and filtering | 4 |
| [`02-product-and-subcategory`](02-product-and-subcategory) | Product reporting and subcategory relationships | 5 |
| [`03-product-profitability`](03-product-profitability) | Profit and markup by product, subcategory, and category | 5 |
| [`04-customer-segmentation`](04-customer-segmentation) | Classifying customers (individual / store / store-with-contact) | 4 |
| [`05-sales-profitability`](05-sales-profitability) | Sales profitability at line-item, product, model, subcategory, and category level | 5 |
| [`06-retail-vs-wholesale`](06-retail-vs-wholesale) | Retail vs. wholesale channel analysis | 2 |
| [`07-sales-analytics-master`](07-sales-analytics-master) | Comprehensive line-item sales model (the "master" analytics query) | 1 |
| [`docs`](docs) | Entity-relationship diagram (PDF) | — |

Every `.sql` file opens with a header comment describing its purpose and the row counts it returns, so files are self-documenting.

## Requirements

- Microsoft SQL Server (2016 or later recommended — several queries use `FORMAT`, `CONCAT`, and `STRING` functions).
- The **AdventureWorks2017** OLTP sample database, restored and accessible.
- SQL Server Management Studio (SSMS), Azure Data Studio, or any T-SQL client.

## How to use

1. Restore `AdventureWorks2017` on your SQL Server instance.
2. Open any `.sql` file in your client of choice.
3. Ensure the query window is connected to the `AdventureWorks2017` database, then execute.

The queries are written for the **OLTP** schema (`Person`, `Production`, `Sales`), not the data-warehouse variant.

## Notes

- The queries were developed as a series of course assignments and are organized here by topic rather than by assignment number.
- Object names in AdventureWorks are case-insensitive under the default collation; the SQL preserves the original casing from development.

## License

Released under the [MIT License](LICENSE).
