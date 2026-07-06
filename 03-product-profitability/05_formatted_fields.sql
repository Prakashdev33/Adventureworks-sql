-- =============================================================
-- Formatted fields query
-- Subcategory aggregate with currency/percent formatting.
-- Database : AdventureWorks2017
-- Source   : Assignment A04
-- =============================================================

SELECT ps.Name AS ProductSubCategoryName,
    COUNT(ProductID) AS ProductCount,
    FORMAT(SUM(StandardCost), 'C', 'en-us') AS StandardCost,
    FORMAT(SUM(ListPrice), 'C', 'en-us') AS ListPrice,
    Profit = FORMAT(SUM(ListPrice) - SUM(StandardCost), 'C', 'en-us'),
    MarkupPercentage = FORMAT(((SUM(ListPrice - StandardCost)) / SUM(StandardCost)), 'P0')
FROM Production.Product AS p
    LEFT JOIN Production.ProductSubcategory AS ps
        ON p.ProductSubcategoryID = ps.ProductSubcategoryID
WHERE ListPrice > 0
    AND StandardCost > 0
GROUP BY ps.Name
ORDER BY ps.Name ASC;
