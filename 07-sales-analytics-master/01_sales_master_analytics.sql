-- =============================================================
-- Sales analytics master query
-- Comprehensive line-item sales model: sale type, customer name,
-- product hierarchy, revenue/cost/profit, discounts, sales reasons.
-- Database : AdventureWorks2017
-- Source   : Assignment A11 / A12
-- =============================================================

SELECT
   CASE 
       WHEN soh.OnlineOrderFlag = 1 THEN 'Retail'
		WHEN soh.OnlineOrderFlag = 0 THEN 'Wholesale'
      END AS SaleType, 
		CASE 
		 WHEN c.PersonID IS NULL AND c.StoreID IS NOT NULL THEN 'Wholesale'
                WHEN c.PersonID IS NOT NULL AND c.StoreID IS NULL THEN 'Retail'
                   WHEN c.PersonID IS NOT NULL AND c.StoreID IS NOT NULL THEN 'Wholesale with Contact'
                  ELSE 'Error'
		END AS CustType,
	Case when PersonID is null
					and Storeid is not NULL then s.name
					when PersonID is not null
					and Storeid is NULL then concat(pe.lastname, ',',pe.firstname, ' ',case when pe.middlename is null then ''
		     else concat(left(pe.middlename,1),'.')
			 end) when PersonID is not null
					and Storeid is not NULL then concat(s.name,' - ',concat(lastname, ',',firstname, ' ')) END AS CustName,

					
	cr.Name as Country,
	soh.orderdate,
	soh.OnlineOrderFlag,
	soh.SalesOrderNumber,
    pc.Name as CategoryName,
    psc.Name AS SubCategoryName,
    pm.Name AS ProductModelName,
    p.ProductNumber,
    p.Name AS ProductName,
	p.StandardCost,
	p.ListPrice,
    sod.OrderQty AS OrderQuantity,
	sod.UnitPrice,
	sod.UnitPriceDiscount,
	st.Name as SalesTerritoryName,
		sod.LineTotal AS TotalRevenue,
	p.StandardCost * sod.OrderQty AS TotalCost,
	(sod.LineTotal - (p.StandardCost * sod.OrderQty)) AS TotalProfit,
	 so.Discountpct as Discountpct, so.type as SpecialOfferType,so.Description as SpecOfferDesc,
	 sp.salesquota as SalesQuota, sp.bonus as Bonus,sp.CommissionPct as CommissionPct,
	CASE
        WHEN p.ListPrice = 0 THEN 0
        ELSE (p.ListPrice - sod.UnitPrice) / p.ListPrice
    END AS PriceDiscount,
    CASE
        WHEN so.DiscountPct = 0 AND sod.UnitPriceDiscount = 0 THEN 0
        WHEN so.DiscountPct = 0 AND sod.UnitPriceDiscount <> 0 THEN 1000
        WHEN so.DiscountPct <> 0 AND sod.UnitPriceDiscount = 0 THEN -1
        ELSE (so.DiscountPct - sod.UnitPriceDiscount) / so.DiscountPct
    END AS DiscountDiscount,
  
	(SELECT sr.Name
     FROM Sales.SalesOrderHeader soh
     JOIN Sales.SalesOrderHeaderSalesReason sohsr ON soh.SalesOrderID = sohsr.SalesOrderID
     JOIN Sales.SalesReason sr ON sohsr.SalesReasonID = sr.SalesReasonID
     WHERE sod.SalesOrderID = soh.SalesOrderID AND sr.SalesReasonID = 1) AS [Price SR],
    (SELECT sr.Name
     FROM Sales.SalesOrderHeader soh
     JOIN Sales.SalesOrderHeaderSalesReason sohsr ON soh.SalesOrderID = sohsr.SalesOrderID
     JOIN Sales.SalesReason sr ON sohsr.SalesReasonID = sr.SalesReasonID
     WHERE sod.SalesOrderID = soh.SalesOrderID AND sr.SalesReasonID = 2) AS [On Promotion SR],
    (SELECT sr.Name
     FROM Sales.SalesOrderHeader soh
     JOIN Sales.SalesOrderHeaderSalesReason sohsr ON soh.SalesOrderID = sohsr.SalesOrderID
     JOIN Sales.SalesReason sr ON sohsr.SalesReasonID = sr.SalesReasonID
     WHERE sod.SalesOrderID = soh.SalesOrderID AND sr.SalesReasonID = 3) AS [Magazine Advertisement SR],
    (SELECT sr.Name
     FROM Sales.SalesOrderHeader soh
     JOIN Sales.SalesOrderHeaderSalesReason sohsr ON soh.SalesOrderID = sohsr.SalesOrderID
     JOIN Sales.SalesReason sr ON sohsr.SalesReasonID = sr.SalesReasonID
     WHERE sod.SalesOrderID = soh.SalesOrderID AND sr.SalesReasonID = 4) AS [Television Advertisement SR],
    (SELECT sr.Name
     FROM Sales.SalesOrderHeader soh
     JOIN Sales.SalesOrderHeaderSalesReason sohsr ON soh.SalesOrderID = sohsr.SalesOrderID
     JOIN Sales.SalesReason sr ON sohsr.SalesReasonID = sr.SalesReasonID
     WHERE sod.SalesOrderID = soh.SalesOrderID AND sr.SalesReasonID = 5) AS [Manufacturer SR],
    (SELECT sr.Name
     FROM Sales.SalesOrderHeader soh
     JOIN Sales.SalesOrderHeaderSalesReason sohsr ON soh.SalesOrderID = sohsr.SalesOrderID
     JOIN Sales.SalesReason sr ON sohsr.SalesReasonID = sr.SalesReasonID
     WHERE sod.SalesOrderID = soh.SalesOrderID AND sr.SalesReasonID = 6) AS [Review SR],
    (SELECT sr.Name
     FROM Sales.SalesOrderHeader soh
     JOIN Sales.SalesOrderHeaderSalesReason sohsr ON soh.SalesOrderID = sohsr.SalesOrderID
     JOIN Sales.SalesReason sr ON sohsr.SalesReasonID = sr.SalesReasonID
     WHERE sod.SalesOrderID = soh.SalesOrderID AND sr.SalesReasonID = 7) AS [Demo Event SR],
    (SELECT sr.Name
     FROM Sales.SalesOrderHeader soh
     JOIN Sales.SalesOrderHeaderSalesReason sohsr ON soh.SalesOrderID = sohsr.SalesOrderID
     JOIN Sales.SalesReason sr ON sohsr.SalesReasonID = sr.SalesReasonID
     WHERE sod.SalesOrderID = soh.SalesOrderID AND sr.SalesReasonID = 8) AS [Sponsorship SR],
    (SELECT sr.Name
     FROM Sales.SalesOrderHeader soh
     JOIN Sales.SalesOrderHeaderSalesReason sohsr ON soh.SalesOrderID = sohsr.SalesOrderID
     JOIN Sales.SalesReason sr ON sohsr.SalesReasonID = sr.SalesReasonID
     WHERE sod.SalesOrderID = soh.SalesOrderID AND sr.SalesReasonID = 9) AS [Quality SR],
    (SELECT sr.Name
     FROM Sales.SalesOrderHeader soh
     JOIN Sales.SalesOrderHeaderSalesReason sohsr ON soh.SalesOrderID = sohsr.SalesOrderID
     JOIN Sales.SalesReason sr ON sohsr.SalesReasonID = sr.SalesReasonID
     WHERE sod.SalesOrderID = soh.SalesOrderID AND sr.SalesReasonID = 10) AS [Other SR]

    ,((sod.LineTotal - (sod.OrderQty * p.StandardCost)) / NULLIF((sod.OrderQty * p.StandardCost), 0))   AS MarkupPercentage
FROM 
      sales.SalesOrderDetail sod
LEFT JOIN 
     sales.SalesOrderHeader soh ON sod.SalesOrderID = soh.SalesOrderID
LEFT JOIN 
     production.Product p ON sod.ProductID = p.ProductID

LEFT JOIN 
    production.ProductModel pm ON p.ProductModelID = pm.ProductModelID
LEFT JOIN 
    production.ProductSubcategory psc ON p.ProductSubcategoryID = psc.ProductSubcategoryID
LEFT JOIN 
    production.ProductCategory pc ON psc.ProductCategoryID = pc.ProductCategoryID

LEFT JOIN
    sales.Customer c ON soh.CustomerID = c.CustomerID

left join person.person as pe
on c.personid=pe.BusinessEntityID
left join sales.store as s
on c.storeid=s.BusinessEntityID

LEFT Join 
	Sales.SalesTerritory as st on st.TerritoryID=soh.TerritoryID
LEFT Join
	sales.SpecialOffer as so on so.SpecialOfferID=sod.SpecialOfferID
LEFT JOIN
	Person.CountryRegion as cr on cr.CountryRegionCode=st.CountryRegionCode
LEFT JOIN
	sales.SalesPerson as sp on sp.BusinessEntityID=soh.SalesPersonID
