/*
=========================================================
Procedure: dbo.usp_RevenueTrendAnalysis

Purpose:
Analyze monthly revenue trends.

Features:
- CTE
- LAG
- LEAD
- Running Analysis
- Trend Detection

EXEC dbo.usp_RevenueTrendAnalysis
     @Year=2016;
=========================================================
*/

CREATE OR ALTER PROCEDURE dbo.usp_RevenueTrendAnalysis
(
    @Year INT
)
AS
BEGIN

    SET NOCOUNT ON;

    ;WITH RevenueByMonth AS
    (
        SELECT
            MONTH(i.InvoiceDate) AS MonthNumber,
            SUM(il.ExtendedPrice) AS Revenue
        FROM Sales.Invoices i
        JOIN Sales.InvoiceLines il
            ON i.InvoiceID = il.InvoiceID
        WHERE YEAR(i.InvoiceDate)=@Year
        GROUP BY MONTH(i.InvoiceDate)
    )
    SELECT
        MonthNumber,
        Revenue,

        LAG(Revenue)
        OVER(ORDER BY MonthNumber)
            AS PreviousMonthRevenue,

        LEAD(Revenue)
        OVER(ORDER BY MonthNumber)
            AS NextMonthRevenue,

        Revenue
        -
        LAG(Revenue)
        OVER(ORDER BY MonthNumber)
            AS RevenueChange

    FROM RevenueByMonth
    ORDER BY MonthNumber;

END;
GO