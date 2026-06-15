/*
=========================================================
Procedure: dbo.usp_MonthlyRevenueReport
Database : WideWorldImporters

Purpose:
Generates monthly revenue analytics report
for a specified year.

Features:
- Monthly Aggregation
- Running Totals
- LAG()
- Revenue Growth Analysis
- Window Functions

Parameters:
    @Year - Reporting year

Example:
EXEC dbo.usp_MonthlyRevenueReport
     @Year = 2016;
=========================================================
*/

CREATE OR ALTER PROCEDURE dbo.usp_MonthlyRevenueReport
(
    @Year INT
)
AS
BEGIN

    SET NOCOUNT ON;

    ;WITH MonthlyRevenue AS
    (
        SELECT
            MONTH(i.InvoiceDate) AS MonthNumber,
            SUM(il.ExtendedPrice) AS Revenue
        FROM Sales.Invoices i
        JOIN Sales.InvoiceLines il
            ON i.InvoiceID = il.InvoiceID
        WHERE YEAR(i.InvoiceDate) = @Year
        GROUP BY MONTH(i.InvoiceDate)
    )
    SELECT
        MonthNumber,
        Revenue,

        LAG(Revenue)
        OVER(ORDER BY MonthNumber)
        AS PreviousMonthRevenue,

        Revenue -
        LAG(Revenue)
        OVER(ORDER BY MonthNumber)
        AS RevenueGrowth,

        SUM(Revenue)
        OVER
        (
            ORDER BY MonthNumber
            ROWS UNBOUNDED PRECEDING
        )
        AS RunningTotal
    FROM MonthlyRevenue
    ORDER BY MonthNumber;

END