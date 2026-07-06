-- =============================================================
-- Products with subcategory (join)
-- Products joined to their subcategory name (295 rows).
-- Database : AdventureWorks2017
-- Source   : Assignment A03
-- =============================================================

SELECT PS.Name AS ProdSubcategory, ProductID, ProductNumber, P.Name
FROM Production.Product AS P
    LEFT JOIN Production.ProductSubcategory AS PS
        ON PS.ProductSubcategoryID = P.ProductSubcategoryID
WHERE P.ProductSubcategoryID IS NOT NULL
ORDER BY P.Name ASC, PS.Name ASC;
