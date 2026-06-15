-- Top 10 customers by invoice revenue
-- Database: WideWorldImporters

SELECT TOP (10)
    c.CustomerID,
    c.CustomerName,
    SUM(il.Quantity * il.UnitPrice) AS TotalRevenue
FROM Sales.Customers c
JOIN Sales.Invoices i
    ON c.CustomerID = i.CustomerID
JOIN Sales.InvoiceLines il
    ON i.InvoiceID = il.InvoiceID
GROUP BY
    c.CustomerID,
    c.CustomerName
ORDER BY TotalRevenue DESC;
