-- fn_CustomerLifetimeValue (inline table-valued)
-- Returns lifetime value for one customer or all customers
-- Database: WideWorldImporters


CREATE OR ALTER FUNCTION dbo.fn_CustomerLifetimeValue
(
    @CustomerID INT = NULL
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        c.CustomerID,
        c.CustomerName,
        SUM(il.Quantity * il.UnitPrice) AS LifetimeValue
    FROM Sales.Customers c
    INNER JOIN Sales.Invoices i
        ON c.CustomerID = i.CustomerID
    INNER JOIN Sales.InvoiceLines il
        ON i.InvoiceID = il.InvoiceID
    WHERE @CustomerID IS NULL
       OR c.CustomerID = @CustomerID
    GROUP BY
        c.CustomerID,
        c.CustomerName
);
GO
