-- =============================================================
-- Table join query
-- Left join BusinessEntity to Person on BusinessEntityID.
-- Database : AdventureWorks2017
-- Source   : Assignment A01
-- =============================================================

SELECT *
FROM Person.BusinessEntity
    LEFT JOIN Person.Person
        ON BusinessEntity.BusinessEntityID = Person.BusinessEntityID;
