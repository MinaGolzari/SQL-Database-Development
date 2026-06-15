-- Yearly Revenue Trend
-- Shows total sales revenue aggregated by calendar year
-- Database: WideWorldImporters


SELECT
    YEAR(i.InvoiceDate) AS SalesYear,
    SUM(il.Quantity * il.UnitPrice) AS Revenue
FROM Sales.Invoices i
JOIN Sales.InvoiceLines il
    ON i.InvoiceID = il.InvoiceID
GROUP BY YEAR(i.InvoiceDate)
ORDER BY SalesYear;
