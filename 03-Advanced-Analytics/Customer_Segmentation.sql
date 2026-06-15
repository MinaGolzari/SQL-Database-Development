-- =============================================
-- Advanced Customer Segmentation by Lifetime Value (RFM + Percentiles)
-- Database: WideWorldImporters
-- =============================================

WITH CustomerMetrics AS (
    -- Core RFM Metrics
    SELECT
        c.CustomerName,
        COUNT(DISTINCT i.InvoiceID) AS OrderCount,                    -- Frequency
        SUM(il.Quantity * il.UnitPrice) AS TotalRevenue,              -- Monetary
        MAX(i.InvoiceDate) AS LastPurchaseDate,                       -- Recency
        DATEDIFF(DAY, MAX(i.InvoiceDate), GETDATE()) AS DaysSinceLastPurchase
    FROM Sales.Customers c
    JOIN Sales.Invoices i ON c.CustomerID = i.CustomerID
    JOIN Sales.InvoiceLines il ON i.InvoiceID = il.InvoiceID
    WHERE i.InvoiceDate IS NOT NULL
    GROUP BY c.CustomerName
),
CustomerPercentiles AS (
    -- Dynamic Percentile Scoring
    SELECT
        *,
        NTILE(100) OVER (ORDER BY TotalRevenue DESC) AS RevenuePercentile,
        NTILE(100) OVER (ORDER BY OrderCount DESC) AS FrequencyPercentile,
        NTILE(100) OVER (ORDER BY DaysSinceLastPurchase ASC) AS RecencyScore   -- Lower days = higher score
    FROM CustomerMetrics
),
SegmentedCustomers AS (
    SELECT
        CustomerName,
        TotalRevenue,
        OrderCount,
        DaysSinceLastPurchase,
        LastPurchaseDate,
        ROUND(TotalRevenue * 1.0 / NULLIF(OrderCount, 0), 2) AS AvgOrderValue,

        -- Customer Segment Logic (Percentile + Frequency hybrid)
        CASE
            WHEN RevenuePercentile <= 10 OR (RevenuePercentile <= 20 AND OrderCount >= 5) 
                THEN 'VIP'
            WHEN RevenuePercentile <= 35 OR (RevenuePercentile <= 50 AND OrderCount >= 3)
                THEN 'Premium'
            ELSE 'Standard'
        END AS CustomerSegment,

        RevenuePercentile,
        FrequencyPercentile,
        RecencyScore,

        -- Weighted Customer Score (0-100 scale)
        ROUND(
            (RevenuePercentile * 0.50) +
            (FrequencyPercentile * 0.30) +
            ((101 - RecencyScore) * 0.20)
        , 2) AS CustomerScore,

        ROW_NUMBER() OVER (PARTITION BY 
            CASE 
                WHEN RevenuePercentile <= 10 OR (RevenuePercentile <= 20 AND OrderCount >= 5) THEN 'VIP'
                WHEN RevenuePercentile <= 35 OR (RevenuePercentile <= 50 AND OrderCount >= 3) THEN 'Premium'
                ELSE 'Standard' 
            END 
            ORDER BY TotalRevenue DESC) AS RankInSegment

    FROM CustomerPercentiles
)
SELECT
    CustomerName,
    FORMAT(TotalRevenue, 'N0') AS TotalRevenue,
    OrderCount,
    AvgOrderValue,
    DaysSinceLastPurchase,
    LastPurchaseDate,
    CustomerSegment,
    RevenuePercentile,
    FrequencyPercentile,
    RecencyScore,
    CustomerScore,
    RankInSegment
FROM SegmentedCustomers
ORDER BY 
    CASE CustomerSegment 
        WHEN 'VIP' THEN 1 
        WHEN 'Premium' THEN 2 
        ELSE 3 
    END,
    TotalRevenue DESC;