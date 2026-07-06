-- =============================================================
-- Math query
-- Per-product profit and markup percentage.
-- Database : AdventureWorks2017
-- Source   : Assignment A04
-- =============================================================

SELECT
    ProductNumber,
    p.Name AS ProductName,
    StandardCost,
    ListPrice,
    Profit = ListPrice - StandardCost,
    MarkupPercentage = ((ListPrice - StandardCost) / StandardCost) * 100
FROM Production.Product AS p
WHERE ListPrice > 0
    AND StandardCost > 0
ORDER BY ProductID ASC;
