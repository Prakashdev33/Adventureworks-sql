-- =============================================================
-- Category profitability
-- Aggregated profitability per category.
-- Database : AdventureWorks2017
-- Source   : Assignment A08
-- =============================================================

SELECT
    pc.Name AS CategoryName,
    SUM(sod.OrderQty) AS TotalQuantity,
    SUM(sod.OrderQty * p.StandardCost) AS TotalCost,
    SUM(sod.LineTotal) AS TotalRevenue,
    SUM(sod.LineTotal - (sod.OrderQty * p.StandardCost)) AS TotalProfit,
    (SUM(sod.LineTotal - (sod.OrderQty * p.StandardCost)) / NULLIF(SUM(sod.OrderQty * p.StandardCost), 0)) * 100 AS MarkupPercentage
FROM Sales.SalesOrderDetail sod
    JOIN Production.Product p ON sod.ProductID = p.ProductID
    JOIN Production.ProductSubcategory psc ON p.ProductSubcategoryID = psc.ProductSubcategoryID
    JOIN Production.ProductCategory pc ON psc.ProductCategoryID = pc.ProductCategoryID
GROUP BY pc.Name
HAVING SUM(sod.OrderQty) > 0
ORDER BY TotalProfit ASC;
