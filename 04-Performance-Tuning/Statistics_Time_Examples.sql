-- STATISTICS TIME Examples
-- Measure parse/compile time and elapsed/CPU time for the same workload
-- Database: WideWorldImporters


SET STATISTICS TIME ON;
GO

SELECT
    YEAR(i.InvoiceDate) AS SalesYear,
    SUM(il.Quantity * il.UnitPrice) AS Revenue
FROM Sales.Invoices i
JOIN Sales.InvoiceLines il
    ON i.InvoiceID = il.InvoiceID
GROUP BY YEAR(i.InvoiceDate)
ORDER BY SalesYear;
GO

SELECT TOP (100)
    c.CustomerName,
    SUM(il.Quantity * il.UnitPrice) AS Revenue
FROM Sales.Customers c
JOIN Sales.Invoices i
    ON c.CustomerID = i.CustomerID
JOIN Sales.InvoiceLines il
    ON i.InvoiceID = il.InvoiceID
GROUP BY c.CustomerName
ORDER BY Revenue DESC;
GO

SET STATISTICS TIME OFF;
