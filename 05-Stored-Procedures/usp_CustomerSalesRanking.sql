/*
=========================================================
Procedure: dbo.usp_CustomerSalesRanking
Database : WideWorldImporters

Purpose:
Returns top customers ranked by total revenue
within a specified date range.

Features:
- CTE
- Aggregation
- Window Functions
- RANK()
- DENSE_RANK()
- Top-N Reporting

Parameters:
    @StartDate - Report start date
    @EndDate   - Report end date
    @TopN      - Number of customers to return

Example:
EXEC dbo.usp_CustomerSalesRanking
     @StartDate = '2016-01-01',
     @EndDate   = '2016-12-31',
     @TopN      = 10;
=========================================================
*/
CREATE OR ALTER PROCEDURE dbo.usp_CustomerSalesRanking
(
    @StartDate DATE,
    @EndDate DATE,
    @TopN INT = 20
)
AS
BEGIN

    SET NOCOUNT ON;

    ;WITH CustomerRevenue AS
    (
        SELECT
            c.CustomerID,
            c.CustomerName,
            SUM(il.ExtendedPrice) AS Revenue
        FROM Sales.Customers c
        JOIN Sales.Invoices i
            ON c.CustomerID = i.CustomerID
        JOIN Sales.InvoiceLines il
            ON i.InvoiceID = il.InvoiceID
        WHERE i.InvoiceDate >= @StartDate
          AND i.InvoiceDate < DATEADD(DAY,1,@EndDate)
        GROUP BY
            c.CustomerID,
            c.CustomerName
    )
    SELECT TOP (@TopN)
        CustomerID,
        CustomerName,
        Revenue,
        RANK() OVER
        (
            ORDER BY Revenue DESC
        ) AS RevenueRank,
        DENSE_RANK() OVER
        (
            ORDER BY Revenue DESC
        ) AS DenseRank
    FROM CustomerRevenue
    ORDER BY Revenue DESC;

END