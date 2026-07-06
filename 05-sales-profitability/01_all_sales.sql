-- =============================================================
-- All sales
-- Line-item level sales with cost, revenue, profit and markup.
-- Database : AdventureWorks2017
-- Source   : Assignment A08
-- =============================================================

SELECT
    pc.Name AS CategoryName,
    psc.Name AS SubCategoryName,
    pm.Name AS ProductModelName,
    p.ProductNumber,
    p.Name AS ProductName,
    sod.OrderQty AS OrderQuantity,
    sod.OrderQty * p.StandardCost AS Cost,
    sod.LineTotal AS Revenue,
    sod.LineTotal - (sod.OrderQty * p.StandardCost) AS Profit,
    (sod.LineTotal - (sod.OrderQty * p.StandardCost)) / (sod.OrderQty * p.StandardCost) * 100 AS MarkupPercentage
FROM Sales.SalesOrderDetail sod
    JOIN Production.Product p ON sod.ProductID = p.ProductID
    JOIN Production.ProductModel pm ON p.ProductModelID = pm.ProductModelID
    JOIN Production.ProductSubcategory psc ON p.ProductSubcategoryID = psc.ProductSubcategoryID
    JOIN Production.ProductCategory pc ON psc.ProductCategoryID = pc.ProductCategoryID
ORDER BY Profit ASC;
