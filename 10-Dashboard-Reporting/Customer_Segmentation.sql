-- Customer Segmentation (Dashboard)
-- Tier counts and revenue by segment for pie/bar charts
-- Database: WideWorldImporters


WITH CustomerRevenue AS
(
    SELECT
        c.CustomerID,
        SUM(il.Quantity * il.UnitPrice) AS Revenue
    FROM Sales.Customers c
    JOIN Sales.Invoices i
        ON c.CustomerID = i.CustomerID
    JOIN Sales.InvoiceLines il
        ON i.InvoiceID = il.InvoiceID
    GROUP BY c.CustomerID
),
Segmented AS
(
    SELECT
        CASE
            WHEN Revenue >= 300000 THEN N'VIP'
            WHEN Revenue >= 150000 THEN N'Premium'
            ELSE N'Standard'
        END AS CustomerSegment,
        Revenue
    FROM CustomerRevenue
)
SELECT
    CustomerSegment,
    COUNT(*) AS CustomerCount,
    SUM(Revenue) AS SegmentRevenue,
    AVG(Revenue) AS AvgRevenuePerCustomer
FROM Segmented
GROUP BY CustomerSegment
ORDER BY SegmentRevenue DESC;
