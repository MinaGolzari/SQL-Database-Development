-- =============================================
-- Best Selling Product per Stock Group (Advanced Analysis)
-- Description: Identifies the top-performing product in each stock group 
--              with rich metrics, contribution %, and trend indicators.
-- Database: WideWorldImporters
-- =============================================

WITH ProductSales AS (
    -- Core sales metrics per product + stock group
    SELECT
        sg.StockGroupName,
        si.StockItemName,
        COUNT(DISTINCT i.InvoiceID) AS OrderCount,
        SUM(il.Quantity) AS TotalQuantitySold,
        SUM(il.Quantity * il.UnitPrice) AS TotalRevenue,
        AVG(il.UnitPrice) AS AvgSellingPrice,
        MAX(i.InvoiceDate) AS LastSoldDate,
        MIN(i.InvoiceDate) AS FirstSoldDate,
        DATEDIFF(DAY, MAX(i.InvoiceDate), GETDATE()) AS DaysSinceLastSale
    FROM Warehouse.StockItems si
    JOIN Warehouse.StockItemStockGroups sisg 
        ON si.StockItemID = sisg.StockItemID
    JOIN Warehouse.StockGroups sg 
        ON sisg.StockGroupID = sg.StockGroupID
    JOIN Sales.InvoiceLines il 
        ON si.StockItemID = il.StockItemID
    JOIN Sales.Invoices i 
        ON il.InvoiceID = i.InvoiceID
    WHERE i.InvoiceDate IS NOT NULL
    GROUP BY 
        sg.StockGroupName,
        si.StockItemName
),
RankedProducts AS (
    -- Ranking within each stock group
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY StockGroupName 
                           ORDER BY TotalRevenue DESC, TotalQuantitySold DESC) AS RevenueRank,
        ROW_NUMBER() OVER (PARTITION BY StockGroupName 
                           ORDER BY TotalQuantitySold DESC) AS QuantityRank,
        RANK() OVER (PARTITION BY StockGroupName 
                     ORDER BY TotalRevenue DESC) AS RevenueDenseRank
    FROM ProductSales
),
GroupTotals AS (
    -- Calculate group-level totals for contribution analysis
    SELECT
        StockGroupName,
        SUM(TotalRevenue) AS GroupTotalRevenue,
        SUM(TotalQuantitySold) AS GroupTotalQuantity
    FROM RankedProducts
    GROUP BY StockGroupName
)
SELECT
    rp.StockGroupName,
    rp.StockItemName,
    rp.TotalQuantitySold,
    FORMAT(rp.TotalRevenue, 'N0') AS TotalRevenue,
    rp.OrderCount,
    FORMAT(rp.AvgSellingPrice, 'N2') AS AvgSellingPrice,
    rp.DaysSinceLastSale,
    rp.LastSoldDate,
    FORMAT(100.0 * rp.TotalRevenue / gt.GroupTotalRevenue, 'N2') + '%' AS RevenueContributionPct,
    FORMAT(100.0 * rp.TotalQuantitySold / gt.GroupTotalQuantity, 'N2') + '%' AS QuantityContributionPct,
    
    rp.RevenueRank,
    rp.QuantityRank,
    CASE 
        WHEN rp.RevenueRank = 1 THEN 'Top Performer'
        WHEN rp.RevenueRank <= 3 THEN 'Strong Performer'
        ELSE 'Standard'
    END AS PerformanceTier,

    -- Growth indicator (simple)
    CASE 
        WHEN rp.DaysSinceLastSale <= 30 THEN 'Hot / Active'
        WHEN rp.DaysSinceLastSale <= 90 THEN 'Recent'
        ELSE 'Cooling Down'
    END AS SalesMomentum

FROM RankedProducts rp
JOIN GroupTotals gt 
    ON rp.StockGroupName = gt.StockGroupName
WHERE rp.RevenueRank = 1
ORDER BY rp.TotalRevenue DESC;