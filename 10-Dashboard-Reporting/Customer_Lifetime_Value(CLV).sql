-- Customer Lifetime Value with Order Count (Dashboard)
-- CLV per customer plus distinct invoice count for engagement analysis
-- Database: WideWorldImporters


WITH CustomerMetrics AS
(
    SELECT
        c.CustomerID,
        c.CustomerName,
        COUNT(DISTINCT i.InvoiceID) AS OrdersCount,
        SUM(il.Quantity * il.UnitPrice) AS LifetimeValue
    FROM Sales.Customers c
    JOIN Sales.Invoices i
        ON c.CustomerID = i.CustomerID
    JOIN Sales.InvoiceLines il
        ON i.InvoiceID = il.InvoiceID
    GROUP BY
        c.CustomerID,
        c.CustomerName
)
SELECT
    CustomerID,
    CustomerName,
    OrdersCount,
    LifetimeValue,
    CASE
        WHEN OrdersCount = 0 THEN 0
        ELSE LifetimeValue / OrdersCount
    END AS AvgRevenuePerOrder
FROM CustomerMetrics
ORDER BY LifetimeValue DESC;
