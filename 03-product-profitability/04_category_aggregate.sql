-- =============================================================
-- Category aggregate query
-- Profit and markup aggregated by category.
-- Database : AdventureWorks2017
-- Source   : Assignment A04
-- =============================================================

SELECT pc.Name AS ProductCategoryName,
    COUNT(ProductID) AS ProductCount,
    SUM(StandardCost) AS StandardCost,
    SUM(ListPrice) AS ListPrice,
    Profit = SUM(ListPrice) - SUM(StandardCost),
    MarkupPercentage = ((SUM(ListPrice - StandardCost)) / SUM(StandardCost)) * 100
FROM Production.Product AS p
    LEFT JOIN Production.ProductSubcategory AS ps
        ON p.ProductSubcategoryID = ps.ProductSubcategoryID
    LEFT JOIN Production.ProductCategory AS pc
        ON ps.ProductCategoryID = pc.ProductCategoryID
WHERE ListPrice > 0
    AND StandardCost > 0
GROUP BY pc.Name
ORDER BY pc.Name;
