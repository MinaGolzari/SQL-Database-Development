-- fn_TotalRevenue (scalar)
-- Returns total revenue for an optional invoice date range
-- Database: WideWorldImporters


CREATE OR ALTER FUNCTION dbo.fn_TotalRevenue
(
    @StartDate DATE = NULL,
    @EndDate DATE = NULL
)
RETURNS DECIMAL(18, 2)
AS
BEGIN
    DECLARE @Total DECIMAL(18, 2);

    SELECT @Total = SUM(il.Quantity * il.UnitPrice)
    FROM Sales.Invoices i
    INNER JOIN Sales.InvoiceLines il
        ON i.InvoiceID = il.InvoiceID
    WHERE (@StartDate IS NULL OR i.InvoiceDate >= @StartDate)
      AND (@EndDate IS NULL OR i.InvoiceDate <= @EndDate);

    RETURN ISNULL(@Total, 0);
END;
GO
