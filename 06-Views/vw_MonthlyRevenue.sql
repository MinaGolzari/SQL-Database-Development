-- vw_MonthlyRevenue
-- Pre-aggregated monthly revenue for dashboards and window functions
-- Database: WideWorldImporters


CREATE OR ALTER VIEW Sales.vw_MonthlyRevenue
AS
SELECT
    YEAR(i.InvoiceDate) AS SalesYear,
    MONTH(i.InvoiceDate) AS SalesMonth,
    DATENAME(MONTH, i.InvoiceDate) AS MonthName,
    SUM(il.Quantity * il.UnitPrice) AS Revenue
FROM Sales.Invoices i
INNER JOIN Sales.InvoiceLines il
    ON i.InvoiceID = il.InvoiceID
GROUP BY
    YEAR(i.InvoiceDate),
    MONTH(i.InvoiceDate),
    DATENAME(MONTH, i.InvoiceDate);
GO
