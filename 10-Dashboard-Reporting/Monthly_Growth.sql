-- Monthly Revenue Growth % (Dashboard)
-- Month-over-month revenue with prior month and growth percentage
-- Database: WideWorldImporters


WITH MonthlyRevenue AS
(
    SELECT
        YEAR(i.InvoiceDate) AS SalesYear,
        MONTH(i.InvoiceDate) AS SalesMonth,
        DATENAME(MONTH, i.InvoiceDate) AS MonthName,
        SUM(il.Quantity * il.UnitPrice) AS Revenue
    FROM Sales.Invoices i
    JOIN Sales.InvoiceLines il
        ON i.InvoiceID = il.InvoiceID
    GROUP BY
        YEAR(i.InvoiceDate),
        MONTH(i.InvoiceDate),
        DATENAME(MONTH, i.InvoiceDate)
),
Growth AS
(
    SELECT
        SalesYear,
        SalesMonth,
        MonthName,
        Revenue,
        LAG(Revenue) OVER (ORDER BY SalesYear, SalesMonth) AS PreviousMonthRevenue
    FROM MonthlyRevenue
)
SELECT
    SalesYear,
    SalesMonth,
    MonthName,
    Revenue,
    PreviousMonthRevenue,
    Revenue - PreviousMonthRevenue AS RevenueDifference,
    CAST(
        CASE
            WHEN PreviousMonthRevenue IS NULL OR PreviousMonthRevenue = 0 THEN NULL
            ELSE (Revenue - PreviousMonthRevenue) / PreviousMonthRevenue * 100
        END
        AS DECIMAL(8, 2)
    ) AS GrowthPercent
FROM Growth
ORDER BY SalesYear, SalesMonth;
