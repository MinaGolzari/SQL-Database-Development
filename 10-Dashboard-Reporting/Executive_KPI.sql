-- Executive KPI Dashboard (single-row summary)
-- Top-level metrics for leadership reporting (invoices, customers, revenue, avg sale)
-- Database: WideWorldImporters


SELECT
    COUNT(DISTINCT i.InvoiceID) AS TotalInvoices,
    COUNT(DISTINCT i.CustomerID) AS TotalCustomers,
    SUM(il.Quantity * il.UnitPrice) AS TotalRevenue,
    AVG(il.Quantity * il.UnitPrice) AS AverageSaleValue
FROM Sales.Invoices i
JOIN Sales.InvoiceLines il
    ON i.InvoiceID = il.InvoiceID;
