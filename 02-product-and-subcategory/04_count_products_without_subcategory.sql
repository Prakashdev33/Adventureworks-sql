-- =============================================================
-- Count products without a subcategory
-- Products that have no subcategory (209).
-- Database : AdventureWorks2017
-- Source   : Assignment A03
-- =============================================================

SELECT COUNT(*) AS ProdWithoutSubCat
FROM Production.Product
WHERE ProductSubcategoryID IS NULL;
