-- =============================================================
-- Get sales data with sale type
-- Line-item sales tagged Retail/Wholesale with profit and markup.
-- Database : AdventureWorks2017
-- Source   : Assignment A09
-- =============================================================

SELECT
    CASE
        WHEN soh.OnlineOrderFlag = 1 THEN 'Retail'
        WHEN soh.OnlineOrderFlag = 0 THEN 'Wholesale'
        WHEN c.PersonID IS NULL AND c.StoreID IS NOT NULL THEN 'Wholesale'
        WHEN c.PersonID IS NOT NULL AND c.StoreID IS NULL THEN 'Retail'
        WHEN c.PersonID IS NOT NULL AND c.StoreID IS NOT NULL THEN 'Wholesale with Contact'
        ELSE 'Error'
    END AS SaleType,
    pc.Name AS CategoryName,
    psc.Name AS SubCategoryName,
    pm.Name AS ProductModelName,
    p.ProductNumber,
    p.Name AS ProductName,
    sod.OrderQty AS OrderQuantity,
    sod.OrderQty * p.StandardCost AS Cost,
    sod.LineTotal AS Revenue,
    sod.LineTotal - (sod.OrderQty * p.StandardCost) AS Profit,
    ((sod.LineTotal - (sod.OrderQty * p.StandardCost)) / NULLIF((sod.OrderQty * p.StandardCost), 0)) * 100 AS MarkupPercentage
FROM Sales.SalesOrderDetail sod
    JOIN Production.Product p ON sod.ProductID = p.ProductID
    JOIN Production.ProductModel pm ON p.ProductModelID = pm.ProductModelID
    JOIN Production.ProductSubcategory psc ON p.ProductSubcategoryID = psc.ProductSubcategoryID
    JOIN Production.ProductCategory pc ON psc.ProductCategoryID = pc.ProductCategoryID
    JOIN Sales.SalesOrderHeader soh ON sod.SalesOrderID = soh.SalesOrderID
    JOIN Sales.Customer c ON soh.CustomerID = c.CustomerID
ORDER BY Profit ASC;
