-- =============================================================
-- Customer count by type
-- Count of customers grouped by Person / Store / Store with contact.
-- Database : AdventureWorks2017
-- Source   : Assignment A07
-- =============================================================

SELECT
    CustomerType = (CASE WHEN personid IS NOT NULL
                            AND storeid IS NULL
                            THEN 'Person'
                         WHEN storeid IS NOT NULL
                            AND personid IS NULL
                            THEN 'Store'
                         WHEN storeid IS NOT NULL
                            AND personid IS NOT NULL
                            THEN 'Store with contact'
                         ELSE 'ERROR'
                    END),
    COUNT(CustomerID) AS CustomerCount
FROM Sales.Customer AS c
    LEFT JOIN Sales.Store AS s
        ON c.StoreID = s.BusinessEntityID
    LEFT JOIN Person.Person AS p
        ON c.PersonID = p.BusinessEntityID
GROUP BY CASE WHEN personid IS NOT NULL
                    AND storeid IS NULL
                    THEN 'Person'
              WHEN storeid IS NOT NULL
                    AND personid IS NULL
                    THEN 'Store'
              WHEN storeid IS NOT NULL
                    AND personid IS NOT NULL
                    THEN 'Store with contact'
              ELSE 'ERROR'
         END
ORDER BY CustomerCount ASC;
