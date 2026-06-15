-- DENSE_RANK — Product revenue ranking without gaps after ties
-- Compare DENSE_RANK vs RANK when products share the same revenue
-- Database: WideWorldImporters


WITH ProductRevenue AS
(
    SELECT
        si.StockItemName,
        SUM(il.Quantity * il.UnitPrice) AS Revenue
    FROM Warehouse.StockItems si
    JOIN Sales.InvoiceLines il
        ON si.StockItemID = il.StockItemID
    GROUP BY si.StockItemName
)
SELECT
    StockItemName,
    Revenue,
    RANK() OVER (ORDER BY Revenue DESC) AS RevenueRank,
    DENSE_RANK() OVER (ORDER BY Revenue DESC) AS DenseRevenueRank
FROM ProductRevenue
ORDER BY DenseRevenueRank, StockItemName;
