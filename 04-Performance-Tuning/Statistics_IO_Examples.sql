-- STATISTICS IO Examples
-- Compare logical reads for two join strategies on the same result
-- Database: WideWorldImporters


SET STATISTICS IO ON;
GO

-- Example 1: Revenue by customer (typical 3-table join)
SELECT
    c.CustomerName,
    SUM(il.Quantity * il.UnitPrice) AS Revenue
FROM Sales.Customers c
JOIN Sales.Invoices i
    ON c.CustomerID = i.CustomerID
JOIN Sales.InvoiceLines il
    ON i.InvoiceID = il.InvoiceID
GROUP BY c.CustomerName;
GO

-- Example 2: Filter invoices first, then join (may change read pattern)
SELECT
    c.CustomerName,
    SUM(il.Quantity * il.UnitPrice) AS Revenue
FROM Sales.Invoices i
JOIN Sales.InvoiceLines il
    ON i.InvoiceID = il.InvoiceID
JOIN Sales.Customers c
    ON c.CustomerID = i.CustomerID
WHERE i.InvoiceDate >= '2015-01-01'
GROUP BY c.CustomerName;
GO

SET STATISTICS IO OFF;
