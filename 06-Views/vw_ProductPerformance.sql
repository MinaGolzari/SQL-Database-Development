-- vw_ProductPerformance
-- Product-level units sold and revenue for merchandising reports
-- Database: WideWorldImporters


CREATE OR ALTER VIEW Warehouse.vw_ProductPerformance
AS
SELECT
    si.StockItemID,
    si.StockItemName,
    SUM(il.Quantity) AS UnitsSold,
    SUM(il.Quantity * il.UnitPrice) AS TotalRevenue,
    AVG(il.UnitPrice) AS AvgUnitPrice
FROM Warehouse.StockItems si
INNER JOIN Sales.InvoiceLines il
    ON si.StockItemID = il.StockItemID
GROUP BY
    si.StockItemID,
    si.StockItemName;
GO

-- Example: SELECT TOP 20 * FROM Warehouse.vw_ProductPerformance ORDER BY TotalRevenue DESC;
