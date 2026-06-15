/*
=========================================================
Procedure: dbo.usp_CustomerAnalyticsDashboard
Database : WideWorldImporters

Purpose:
Returns a customer analytics dashboard
containing revenue and purchasing metrics.

Features:
- Customer KPIs
- Revenue Analysis
- Purchase Activity Tracking
- Aggregate Functions
- Business Intelligence Reporting

Metrics:
- Total Invoices
- Lifetime Revenue
- Average Line Value
- Last Purchase Date
- Days Since Last Purchase

Parameters:
    @CustomerID - Customer identifier

Example:
EXEC dbo.usp_CustomerAnalyticsDashboard
     @CustomerID = 1;
=========================================================
*/

CREATE OR ALTER PROCEDURE dbo.usp_CustomerAnalyticsDashboard
(
    @CustomerID INT
)
AS
BEGIN

    SET NOCOUNT ON;

    SELECT
        c.CustomerID,
        c.CustomerName,

        COUNT(DISTINCT i.InvoiceID)
            AS TotalInvoices,

        SUM(il.ExtendedPrice)
            AS LifetimeRevenue,

        AVG(il.ExtendedPrice)
            AS AvgLineValue,

        MAX(i.InvoiceDate)
            AS LastPurchaseDate,

        DATEDIFF
        (
            DAY,
            MAX(i.InvoiceDate),
            GETDATE()
        ) AS DaysSinceLastPurchase

    FROM Sales.Customers c
    LEFT JOIN Sales.Invoices i
        ON c.CustomerID = i.CustomerID
    LEFT JOIN Sales.InvoiceLines il
        ON i.InvoiceID = il.InvoiceID
    WHERE c.CustomerID = @CustomerID
    GROUP BY
        c.CustomerID,
        c.CustomerName;

END