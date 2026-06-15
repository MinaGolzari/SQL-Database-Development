-- Top 10 products by revenue (with units sold)
-- Database: WideWorldImporters

SELECT TOP (10)
    si.StockItemID,
    si.StockItemName,
    SUM(il.Quantity) AS UnitsSold,
    SUM(il.Quantity * il.UnitPrice) AS Revenue
FROM Warehouse.StockItems si
JOIN Sales.InvoiceLines il
    ON si.StockItemID = il.StockItemID
GROUP BY
    si.StockItemID,
    si.StockItemName
ORDER BY Revenue DESC;
