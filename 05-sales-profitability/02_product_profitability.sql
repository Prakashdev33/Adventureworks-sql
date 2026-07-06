-- =============================================================
-- Product profitability
-- Aggregated profitability per product.
-- Database : AdventureWorks2017
-- Source   : Assignment A08
-- =============================================================

SELECT
    p.ProductNumber,
    p.Name AS ProductName,
    SUM(sod.OrderQty) AS TotalQuantity,
    SUM(sod.OrderQty * p.StandardCost) AS TotalCost,
    SUM(sod.LineTotal) AS TotalRevenue,
    SUM(sod.LineTotal) - SUM(sod.OrderQty * p.StandardCost) AS TotalProfit,
    (SUM(sod.LineTotal) - SUM(sod.OrderQty * p.StandardCost)) / NULLIF(SUM(sod.OrderQty * p.StandardCost), 0) * 100 AS MarkupPercentage
FROM Sales.SalesOrderDetail sod
    JOIN Production.Product p ON sod.ProductID = p.ProductID
GROUP BY p.ProductNumber, p.Name
HAVING SUM(sod.OrderQty) > 0
ORDER BY TotalProfit ASC;
