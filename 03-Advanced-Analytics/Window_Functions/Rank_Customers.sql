-- Customer Revenue Ranking
-- Ranks all customers by total invoice revenue (ties share the same rank)
-- Database: WideWorldImporters


SELECT
    CustomerName,
    TotalRevenue,
    RANK() OVER
    (
        ORDER BY TotalRevenue DESC
    ) AS RevenueRank
FROM
(
    SELECT
        c.CustomerName,
        SUM(il.Quantity * il.UnitPrice) AS TotalRevenue
    FROM Sales.Customers c
    JOIN Sales.Invoices i
        ON c.CustomerID = i.CustomerID
    JOIN Sales.InvoiceLines il
        ON i.InvoiceID = il.InvoiceID
    GROUP BY c.CustomerName
) AS RevenueData
ORDER BY RevenueRank, CustomerName;
