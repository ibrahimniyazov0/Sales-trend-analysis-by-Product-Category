
select pc.Name, d.OrderQty, year(h.OrderDate) as years, month(h.OrderDate)as months, h.TotalDue from Production.ProductCategory as pc
join Production.ProductSubcategory as ps on ps.ProductCategoryID = pc.ProductCategoryID
join Production.Product as p on p.ProductSubcategoryID = ps.ProductSubcategoryID
join Sales.SalesOrderDetail as d on d.ProductID = p.ProductID
join Sales.SalesOrderHeader as h on h.SalesOrderID = d.SalesOrderID

-- Note: I did not use SUM for OrderQty or TotalDue here,
-- because I plan to aggregate these values later in Excel Pivot Tables.
-- (For example, in SQL it could also be written as:
-- select pc.Name, sum(d.OrderQty) as OrderQty, year(h.OrderDate) as years, month(h.OrderDate)as months,
--sum(h.TotalDue) as TotalDue from Production.ProductCategory as pc
--join Production.ProductSubcategory as ps on ps.ProductCategoryID = pc.ProductCategoryID
--join Production.Product as p on p.ProductSubcategoryID = ps.ProductSubcategoryID
--join Sales.SalesOrderDetail as d on d.ProductID = p.ProductID
--join Sales.SalesOrderHeader as h on h.SalesOrderID = d.SalesOrderID
--group by pc.Name, year(h.OrderDate), month(h.OrderDate)
--Order by Name, years, months-- )
-- But I intentionally kept the raw transactional data for flexible analysis in Excel.




































































