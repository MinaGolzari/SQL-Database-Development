-- Running Total of Monthly Revenue
-- Shows cumulative revenue over time (month by month) to track business growth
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

    SUM(Revenue) OVER
    (
        ORDER BY SalesYear, SalesMonth
    ) AS RunningRevenue
FROM MonthlyRevenue;
