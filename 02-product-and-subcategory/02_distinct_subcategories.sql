-- =============================================================
-- Distinct subcategories
-- Distinct non-null subcategory IDs present in Product (37 rows).
-- Database : AdventureWorks2017
-- Source   : Assignment A03
-- =============================================================

SELECT DISTINCT ProductSubcategoryID
FROM Production.Product
WHERE ProductSubcategoryID IS NOT NULL;
