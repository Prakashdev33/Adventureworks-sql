-- =============================================================
-- Order channel & customer type
-- Distinct order channel/salesperson with derived customer type.
-- Database : AdventureWorks2017
-- Source   : Assignment A09
-- =============================================================

SELECT DISTINCT onlineorderflag,
    Purchaseordernumber,
    salespersonid,
    CustType = CASE WHEN PersonID IS NULL
                        AND Storeid IS NOT NULL THEN 'Store'
                    WHEN PersonID IS NOT NULL
                        AND Storeid IS NULL THEN 'Person'
                    WHEN PersonID IS NOT NULL
                        AND Storeid IS NOT NULL THEN 'Store with Contact'
                    ELSE 'Error'
               END,
    orderQty
FROM Sales.SalesOrderHeader AS soh
    LEFT JOIN Sales.Customer AS c
        ON soh.customerid = c.customerid
    LEFT JOIN Sales.SalesOrderDetail AS sod
        ON sod.salesorderid = soh.salesorderid
ORDER BY onlineorderflag DESC, salespersonid DESC;
