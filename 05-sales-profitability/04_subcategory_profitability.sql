-- =============================================================
-- Subcategory profitability
-- Aggregated profitability per subcategory.
-- Database : AdventureWorks2017
-- Source   : Assignment A08
-- =============================================================

SELECT
    psc.Name AS SubCategoryName,
    SUM(sod.OrderQty) AS TotalQuantity,
    SUM(sod.OrderQty * p.StandardCost) AS TotalCost,
    SUM(sod.LineTotal) AS TotalRevenue,
    SUM(sod.LineTotal - (sod.OrderQty * p.StandardCost)) AS TotalProfit,
    SUM((sod.LineTotal - (sod.OrderQty * p.StandardCost)) / NULLIF((sod.OrderQty * p.StandardCost), 0) * 100) AS MarkupPercentage
FROM Sales.SalesOrderDetail sod
    JOIN Production.Product p ON sod.ProductID = p.ProductID
    JOIN Production.ProductSubcategory psc ON p.ProductSubcategoryID = psc.ProductSubcategoryID
GROUP BY psc.Name
HAVING SUM(sod.OrderQty) > 0
ORDER BY TotalProfit ASC;
