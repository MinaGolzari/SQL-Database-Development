-- LEAD — Next month revenue
-- LEAD() window to look ahead in the monthly revenue series
-- Database: WideWorldImporters


WITH MonthlyRevenue AS
(
    SELECT
        YEAR(i.InvoiceDate) AS SalesYear,
        MONTH(i.InvoiceDate) AS SalesMonth,
        SUM(il.Quantity * il.UnitPrice) AS Revenue
    FROM Sales.Invoices i
    JOIN Sales.InvoiceLines il
        ON i.InvoiceID = il.InvoiceID
    GROUP BY
        YEAR(i.InvoiceDate),
        MONTH(i.InvoiceDate)
)
SELECT
    SalesYear,
    SalesMonth,
    Revenue,
    LEAD(Revenue, 1) OVER (ORDER BY SalesYear, SalesMonth) AS NextMonthRevenue,
    LEAD(Revenue, 1) OVER (ORDER BY SalesYear, SalesMonth) - Revenue AS ForwardDelta
FROM MonthlyRevenue
ORDER BY SalesYear, SalesMonth;
