-- =============================================================
-- Sub-Category aggregate query
-- Profit and markup aggregated by subcategory.
-- Database : AdventureWorks2017
-- Source   : Assignment A04
-- =============================================================

SELECT ps.Name AS ProductSubCategoryName,
    COUNT(ProductID) AS ProductCount,
    SUM(StandardCost) AS StandardCost,
    SUM(ListPrice) AS ListPrice,
    Profit = SUM(ListPrice) - SUM(StandardCost),
    MarkupPercentage = ((SUM(ListPrice - StandardCost)) / SUM(StandardCost)) * 100
FROM Production.Product AS p
    LEFT JOIN Production.ProductSubcategory AS ps
        ON p.ProductSubcategoryID = ps.ProductSubcategoryID
WHERE ListPrice > 0
    AND StandardCost > 0
GROUP BY ps.Name
ORDER BY ps.Name;
