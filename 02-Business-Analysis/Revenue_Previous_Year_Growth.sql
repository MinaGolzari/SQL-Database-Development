-- Year-over-year revenue and growth %
-- Database: WideWorldImporters

SELECT
    YEAR(i.InvoiceDate) AS SalesYear,
    SUM(il.Quantity * il.UnitPrice) AS Revenue,
    LAG(SUM(il.Quantity * il.UnitPrice)) OVER (ORDER BY YEAR(i.InvoiceDate)) AS PrevYearRevenue,
    CAST(
        (SUM(il.Quantity * il.UnitPrice)
         - LAG(SUM(il.Quantity * il.UnitPrice)) OVER (ORDER BY YEAR(i.InvoiceDate)))
        / NULLIF(LAG(SUM(il.Quantity * il.UnitPrice)) OVER (ORDER BY YEAR(i.InvoiceDate)), 0)
        * 100
        AS DECIMAL(5, 2)
    ) AS GrowthPercent
FROM Sales.Invoices i
JOIN Sales.InvoiceLines il
    ON i.InvoiceID = il.InvoiceID
GROUP BY YEAR(i.InvoiceDate)
ORDER BY SalesYear;
