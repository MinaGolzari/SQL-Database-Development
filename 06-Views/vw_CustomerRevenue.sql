-- vw_CustomerRevenue — per-customer revenue (use instead of ad-hoc Revenue_By_Customer queries)
-- Database: WideWorldImporters

CREATE OR ALTER VIEW Sales.vw_CustomerRevenue
AS
SELECT
    c.CustomerID,
    c.CustomerName,
    COUNT(DISTINCT i.InvoiceID) AS InvoiceCount,
    SUM(il.Quantity * il.UnitPrice) AS TotalRevenue
FROM Sales.Customers c
INNER JOIN Sales.Invoices i
    ON c.CustomerID = i.CustomerID
INNER JOIN Sales.InvoiceLines il
    ON i.InvoiceID = il.InvoiceID
GROUP BY
    c.CustomerID,
    c.CustomerName;
GO
