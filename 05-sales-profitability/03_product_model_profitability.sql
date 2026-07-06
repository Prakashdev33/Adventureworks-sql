-- =============================================================
-- Product model profitability
-- Aggregated profitability per product model.
-- Database : AdventureWorks2017
-- Source   : Assignment A08
-- =============================================================

SELECT
    pm.Name AS ProductModelName,
    SUM(sod.OrderQty) AS TotalQuantity,
    SUM(sod.OrderQty * p.StandardCost) AS TotalCost,
    SUM(sod.LineTotal) AS TotalRevenue,
    SUM(sod.LineTotal) - SUM(sod.OrderQty * p.StandardCost) AS TotalProfit,
    (SUM(sod.LineTotal) - SUM(sod.OrderQty * p.StandardCost)) / NULLIF(SUM(sod.OrderQty * p.StandardCost), 0) * 100 AS MarkupPercentage
FROM Sales.SalesOrderDetail sod
    JOIN Production.Product p ON sod.ProductID = p.ProductID
    JOIN Production.ProductModel pm ON p.ProductModelID = pm.ProductModelID
GROUP BY pm.Name
HAVING SUM(sod.OrderQty) > 0
ORDER BY TotalProfit ASC;
