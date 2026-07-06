-- =============================================================
-- Customer name list
-- Classify each customer and build a display name from Person/Store.
-- Database : AdventureWorks2017
-- Source   : Assignment A07
-- =============================================================

SELECT
    AccountNumber,
    CustomerType = (CASE WHEN personID IS NOT NULL
                            AND storeID IS NULL
                            THEN 'Individual'
                         WHEN personID IS NULL
                            AND storeID IS NOT NULL
                            THEN 'Store'
                         WHEN personID IS NOT NULL
                            AND storeID IS NOT NULL
                            THEN 'Store with contact'
                         ELSE 'Error'
                    END),
    CustomerName = (CASE WHEN personID IS NOT NULL
                            AND storeID IS NULL
                            THEN CONCAT(LastName, ' ', FirstName, ' ', (CASE WHEN MiddleName IS NULL
                                                                                THEN ' '
                                                                             WHEN LEN(MiddleName) = 1
                                                                                THEN CONCAT(MiddleName, ' ')
                                                                             WHEN LEN(MiddleName) = 2
                                                                                THEN MiddleName
                                                                             WHEN LEN(MiddleName) > 2
                                                                                THEN CONCAT(LEFT(MiddleName, 1), ' ')
                                                                        END))
                         WHEN storeID IS NOT NULL
                            AND personID IS NULL
                            THEN s.Name
                         WHEN storeID IS NOT NULL
                            AND personID IS NOT NULL
                            THEN CONCAT(s.Name, '-', CONCAT(LastName, ' ', FirstName, ' ', (CASE WHEN MiddleName IS NULL
                                                                                                    THEN ' '
                                                                                                 WHEN LEN(MiddleName) = 1
                                                                                                    THEN CONCAT(MiddleName, ' ')
                                                                                                 WHEN LEN(MiddleName) = 2
                                                                                                    THEN MiddleName
                                                                                                 WHEN LEN(MiddleName) > 2
                                                                                                    THEN CONCAT(LEFT(MiddleName, 1), ' ')
                                                                                            END)))
                         ELSE 'Error'
                    END)
FROM Sales.Customer AS c
    LEFT JOIN Sales.Store AS s
        ON c.StoreID = s.BusinessEntityID
    LEFT JOIN Person.Person AS p
        ON c.PersonID = p.BusinessEntityID
ORDER BY AccountNumber ASC;
