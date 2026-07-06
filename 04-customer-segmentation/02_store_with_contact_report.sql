-- =============================================================
-- Store-with-contact customer report
-- Customers that are stores with a named contact person.
-- Database : AdventureWorks2017
-- Source   : Assignment A07
-- =============================================================

SELECT AccountNumber,
    CustomerType = (CASE WHEN storeID IS NOT NULL
                            AND personID IS NOT NULL
                            THEN 'Store With Contact'
                    END),
    CustomerName = (CASE WHEN storeID IS NOT NULL
                            AND personID IS NOT NULL
                            THEN CONCAT(s.Name, '-', CONCAT(LastName, ',', FirstName, ' ', (CASE WHEN MiddleName IS NULL
                                                                                                    THEN ''
                                                                                                 WHEN LEN(MiddleName) = 1
                                                                                                    THEN CONCAT(MiddleName, '.')
                                                                                                 WHEN LEN(MiddleName) = 2
                                                                                                    THEN MiddleName
                                                                                                 WHEN LEN(MiddleName) > 2
                                                                                                    THEN CONCAT(LEFT(MiddleName, 1), '.')
                                                                                            END)))
                    END)
FROM Sales.Customer AS c
    LEFT JOIN Sales.Store AS s
        ON c.StoreID = s.BusinessEntityID
    LEFT JOIN Person.Person AS p
        ON c.PersonID = p.BusinessEntityID
WHERE StoreID IS NOT NULL
    AND personID IS NOT NULL
ORDER BY AccountNumber ASC;
