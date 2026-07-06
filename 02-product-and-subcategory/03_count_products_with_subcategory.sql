-- =============================================================
-- Count products with a subcategory
-- Products that have a subcategory (295).
-- Database : AdventureWorks2017
-- Source   : Assignment A03
-- =============================================================

SELECT COUNT(ProductSubcategoryID) AS ProdSubCat
FROM Production.Product
WHERE ProductSubcategoryID IS NOT NULL;
