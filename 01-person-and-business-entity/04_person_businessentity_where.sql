-- =============================================================
-- Where clause query
-- Join limited to business entities that are people (19,972 rows).
-- Database : AdventureWorks2017
-- Source   : Assignment A01
-- =============================================================

SELECT *
FROM Person.BusinessEntity
    LEFT JOIN Person.Person
        ON BusinessEntity.BusinessEntityID = Person.BusinessEntityID
WHERE Person.BusinessEntityID IS NOT NULL;
