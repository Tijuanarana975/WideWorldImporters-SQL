USE WideWorldImporters;
GO

SELECT 
    s.SupplierID,
    s.SupplierName,
    sc.SupplierCategoryName
FROM Purchasing.Suppliers AS s
INNER JOIN Purchasing.SupplierCategories AS sc
    ON s.SupplierCategoryID = sc.SupplierCategoryID;


	USE WideWorldImporters;
GO

SELECT 
    o.OrderID,
    o.OrderDate,
    p.FullName AS Salesperson
FROM Sales.Orders AS o
INNER JOIN Application.People AS p
    ON o.SalespersonPersonID = p.PersonID;


	USE WideWorldImporters;
GO

SELECT 
    si.StockItemID,
    si.StockItemName,
    dm.DeliveryMethodName AS TipoEmpaque
FROM Warehouse.StockItems AS si
INNER JOIN Application.DeliveryMethods AS dm
    ON si.UnitPackageID = dm.DeliveryMethodID;


	USE WideWorldImporters;
GO

SELECT 
    o.OrderID,
    c.CustomerName,
    ci.CityName,
    sp.StateProvinceName
FROM Sales.Orders AS o
INNER JOIN Sales.Customers AS c
    ON o.CustomerID = c.CustomerID
INNER JOIN Application.Cities AS ci
    ON c.DeliveryCityID = ci.CityID
INNER JOIN Application.StateProvinces AS sp
    ON ci.StateProvinceID = sp.StateProvinceID;