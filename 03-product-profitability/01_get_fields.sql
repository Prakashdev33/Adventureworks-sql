-- =============================================================
-- Get Fields query
-- Product fields with model/subcategory/category, priced items only (304 rows).
-- Database : AdventureWorks2017
-- Source   : Assignment A04
-- =============================================================

SELECT ProductID,
    ProductNumber,
    p.Name AS ProductName,
    pm.Name AS ProductModelName,
    MakeFlag,
    FinishedGoodsFlag,
    StandardCost,
    ListPrice,
    ps.Name AS ProductSubCategoryName,
    pc.Name AS ProductCategoryName
FROM Production.Product AS p
    LEFT JOIN Production.ProductModel AS pm
        ON p.ProductModelID = pm.ProductModelID
    LEFT JOIN Production.ProductSubcategory AS ps
        ON p.ProductSubcategoryID = ps.ProductSubcategoryID
    LEFT JOIN Production.ProductCategory AS pc
        ON ps.ProductCategoryID = pc.ProductCategoryID
WHERE ListPrice > 0
    AND StandardCost > 0
ORDER BY ProductID ASC;
