-- Execution Plan & I/O Statistics Demo
-- Runs a representative revenue aggregation with diagnostics enabled
-- Database: WideWorldImporters


SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

SELECT
    c.CustomerName,
    SUM(il.Quantity * il.UnitPrice) AS Revenue
FROM Sales.Customers c
JOIN Sales.Invoices i
    ON c.CustomerID = i.CustomerID
JOIN Sales.InvoiceLines il
    ON i.InvoiceID = il.InvoiceID
GROUP BY c.CustomerName
ORDER BY Revenue DESC;

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
