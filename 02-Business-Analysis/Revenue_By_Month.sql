-- Monthly Revenue by Year (Detailed Sales Trend)
-- Shows revenue breakdown at month level for each year
-- Database: WideWorldImporters


SELECT
    YEAR(i.InvoiceDate) AS SalesYear,
    MONTH(i.InvoiceDate) AS SalesMonth,
    DATENAME(MONTH, i.InvoiceDate) AS MonthName,  -- 'January', 'February', etc.
    SUM(il.Quantity * il.UnitPrice) AS Revenue
FROM Sales.Invoices i
JOIN Sales.InvoiceLines il ON i.InvoiceID = il.InvoiceID
GROUP BY
    YEAR(i.InvoiceDate),
    MONTH(i.InvoiceDate),
    DATENAME(MONTH, i.InvoiceDate)  -- Must include in GROUP BY
ORDER BY
    SalesYear,
    SalesMonth;
