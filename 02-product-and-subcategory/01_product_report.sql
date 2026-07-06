-- =============================================================
-- Write Product query
-- Formatted report of the Production.Product table (504 rows).
-- Database : AdventureWorks2017
-- Source   : Assignment A03
-- =============================================================

SELECT [ProductID] AS Prod
    ,[Name]
    ,[ProductNumber] AS ProdNo
    ,[MakeFlag] AS Flag
    ,[FinishedGoodsFlag] AS FinishFlag
    ,[Color]
    ,FORMAT([SafetyStockLevel], 'N0', 'en-us') AS SafetyStockLevel
    ,FORMAT([ReorderPoint], 'N0', 'en-us') AS ReordPt
    ,FORMAT([StandardCost], 'c', 'en-us') AS StandardCost
    ,FORMAT([ListPrice], 'c', 'en-us') AS ListPrice
    ,[Size]
    ,[SizeUnitMeasureCode]
    ,[WeightUnitMeasureCode]
    ,FORMAT([Weight], 'N2', 'en-us') AS Weight
    ,[DaysToManufacture] AS DaysToMfg
    ,[ProductLine] AS ProdLine
    ,[Class]
    ,[Style]
    ,[ProductSubcategoryID] AS ProdSubCatID
    ,[ProductModelID] AS ProdModelID
    ,FORMAT([SellStartDate], 'MM/dd/yyyy', 'en-us') AS SellStrtDt
    ,FORMAT([SellEndDate], 'MM/dd/yyyy', 'en-us') AS SellEndDt
    ,FORMAT([DiscontinuedDate], 'MM/dd/yyyy', 'en-us') AS DscntDt
FROM Production.Product
ORDER BY ProductID;
